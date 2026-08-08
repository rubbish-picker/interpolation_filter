from __future__ import annotations

import argparse
import json
import logging
from logging.handlers import RotatingFileHandler
import math
from pathlib import Path
import socket
import struct
import threading
import time
import webbrowser
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer

import numpy as np


PACKET_HEADER = struct.Struct("!4sBBBBIIIHBBII")
MAGIC = b"IFIR"
MODE_LABELS = (
    "44.1 kHz x4",
    "44.1 kHz x8",
    "44.1 kHz x128",
    "48 kHz x4",
    "48 kHz x8",
    "48 kHz x128",
)
DAC_RATES = (176_400, 352_800, 5_644_800, 192_000, 384_000, 6_144_000)
RING_SIZE = 1_048_576


HTML = r"""<!doctype html>
<html lang="zh-CN">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width,initial-scale=1">
<title>插值滤波器实时观测（协议 v1）</title>
<style>
:root{color-scheme:light;--bg:#f4f6f8;--panel:#fff;--ink:#17212b;--muted:#66727d;--line:#d9e0e5;--green:#0f7b5f;--cyan:#007c91;--amber:#c77d00;--red:#b93c38}
*{box-sizing:border-box}body{margin:0;background:var(--bg);color:var(--ink);font:14px/1.45 "Segoe UI","Microsoft YaHei",sans-serif;letter-spacing:0}
header{height:62px;background:#17212b;color:#fff;display:flex;align-items:center;justify-content:space-between;padding:0 24px;border-bottom:4px solid var(--cyan)}
h1{font-size:20px;font-weight:650;margin:0;letter-spacing:0}.live{display:flex;align-items:center;gap:9px;font-variant-numeric:tabular-nums}.dot{width:9px;height:9px;border-radius:50%;background:var(--red)}.dot.on{background:#39c58a;box-shadow:0 0 0 4px #39c58a22}
main{max-width:1500px;margin:0 auto;padding:16px 20px 24px}.metrics{display:grid;grid-template-columns:repeat(6,minmax(130px,1fr));background:var(--panel);border:1px solid var(--line);border-radius:6px;margin-bottom:14px}
.metric{min-height:72px;padding:12px 14px;border-right:1px solid var(--line)}.metric:last-child{border-right:0}.label{color:var(--muted);font-size:12px;margin-bottom:5px}.value{font-size:19px;font-weight:650;font-variant-numeric:tabular-nums;white-space:nowrap}.sub{font-size:11px;color:var(--muted);margin-top:2px}
.modes{display:grid;grid-template-columns:repeat(6,1fr);gap:6px;margin-bottom:14px}.mode{height:34px;border:1px solid var(--line);background:#fff;color:var(--muted);display:flex;align-items:center;justify-content:center;border-radius:4px;font-size:12px}.mode.active{border-color:var(--green);background:#e8f4ef;color:#075b45;font-weight:650}
.grid{display:grid;grid-template-columns:1fr 1fr;gap:14px}.panel{background:var(--panel);border:1px solid var(--line);border-radius:6px;min-width:0}.panel.wide{grid-column:1/-1}.panel-head{height:46px;display:flex;align-items:center;justify-content:space-between;padding:0 14px;border-bottom:1px solid var(--line)}
h2{font-size:14px;margin:0;font-weight:650}.panel-meta{color:var(--muted);font-size:12px;font-variant-numeric:tabular-nums}canvas{display:block;width:100%;height:270px}.wide canvas{height:300px}
.response-foot{display:flex;align-items:center;justify-content:space-between;padding:0 14px 12px;color:var(--muted);font-size:12px}.actions{display:flex;gap:8px}button{height:30px;border:1px solid #aeb9c1;background:#fff;color:var(--ink);border-radius:4px;padding:0 12px;cursor:pointer}button:hover{border-color:var(--cyan);color:var(--cyan)}
.ok{color:var(--green)}.bad{color:var(--red)}
@media(max-width:900px){header{padding:0 14px}.metrics{grid-template-columns:repeat(2,1fr)}.metric{border-bottom:1px solid var(--line)}.modes{grid-template-columns:repeat(2,1fr)}.grid{grid-template-columns:1fr}.panel.wide{grid-column:auto}main{padding:12px}.value{font-size:17px}}
</style>
</head>
<body>
<header><h1>插值滤波器实时观测</h1><div class="live"><span id="linkText">等待网口数据</span><span id="linkDot" class="dot"></span></div></header>
<main>
  <section class="metrics">
    <div class="metric"><div class="label">当前模式</div><div id="modeValue" class="value">--</div><div id="sourceValue" class="sub">--</div></div>
    <div class="metric"><div class="label">测试频率</div><div id="toneValue" class="value">--</div><div id="sweepValue" class="sub">--</div></div>
    <div class="metric"><div class="label">DAC 采样率</div><div id="dacRateValue" class="value">--</div><div id="telemetryRate" class="sub">--</div></div>
    <div class="metric"><div class="label">24 位峰峰值</div><div id="amplitudeValue" class="value">--</div><div id="amplitudeDb" class="sub">--</div></div>
    <div class="metric"><div class="label">接收数据</div><div id="packetValue" class="value">0</div><div id="sampleValue" class="sub">0 samples</div></div>
    <div class="metric"><div class="label">连续性</div><div id="lossValue" class="value">--</div><div id="fifoValue" class="sub">--</div></div>
  </section>
  <section id="modes" class="modes"></section>
  <section class="grid">
    <article class="panel"><div class="panel-head"><h2>24 位输出波形</h2><span id="waveMeta" class="panel-meta">--</span></div><canvas id="wave"></canvas></article>
    <article class="panel"><div class="panel-head"><h2>输出频谱</h2><span id="spectrumMeta" class="panel-meta">--</span></div><canvas id="spectrum"></canvas></article>
    <article class="panel wide"><div class="panel-head"><h2>实时频率响应</h2><span id="responseMeta" class="panel-meta">等待频点</span></div><canvas id="response"></canvas><div class="response-foot"><span>同一模式内以 1 kHz 归一化</span><div class="actions"><button id="clearResponse">清空曲线</button></div></div></article>
  </section>
</main>
<script>
const modeLabels=["44.1 kHz x4","44.1 kHz x8","44.1 kHz x128","48 kHz x4","48 kHz x8","48 kHz x128"];
const modes=document.getElementById('modes');modeLabels.forEach((m,i)=>{const e=document.createElement('div');e.className='mode';e.dataset.mode=i;e.textContent=m;modes.appendChild(e)});
const fmtHz=v=>v>=1e6?(v/1e6).toFixed(4).replace(/0+$/,'').replace(/\.$/,'')+' MHz':v>=1e3?(v/1e3).toFixed(v%1000?1:0)+' kHz':v+' Hz';
const fmtInt=v=>Number(v||0).toLocaleString('zh-CN');
function setup(canvas){const dpr=devicePixelRatio||1,w=canvas.clientWidth,h=canvas.clientHeight;if(canvas.width!==Math.round(w*dpr)||canvas.height!==Math.round(h*dpr)){canvas.width=Math.round(w*dpr);canvas.height=Math.round(h*dpr)}const c=canvas.getContext('2d');c.setTransform(dpr,0,0,dpr,0,0);return{c,w,h}}
function base(canvas,xLabel,yLabel){const {c,w,h}=setup(canvas),p={l:56,r:18,t:18,b:38};c.clearRect(0,0,w,h);c.fillStyle='#fff';c.fillRect(0,0,w,h);c.strokeStyle='#e2e7eb';c.lineWidth=1;c.font='11px Segoe UI';c.fillStyle='#66727d';for(let i=0;i<=4;i++){const y=p.t+(h-p.t-p.b)*i/4;c.beginPath();c.moveTo(p.l,y+.5);c.lineTo(w-p.r,y+.5);c.stroke()}c.fillText(yLabel,8,14);c.textAlign='right';c.fillText(xLabel,w-p.r,h-10);c.textAlign='left';return{c,w,h,p}}
function drawWave(data){const canvas=document.getElementById('wave'),{c,w,h,p}=base(canvas,'时间','幅值');const a=data.waveform||[];c.strokeStyle='#0f7b5f';c.lineWidth=1.6;c.beginPath();a.forEach((v,i)=>{const x=p.l+(w-p.l-p.r)*i/Math.max(1,a.length-1),y=p.t+(h-p.t-p.b)*(0.5-v*.46);i?c.lineTo(x,y):c.moveTo(x,y)});c.stroke();c.strokeStyle='#9aa5ad';c.beginPath();c.moveTo(p.l,(p.t+h-p.b)/2);c.lineTo(w-p.r,(p.t+h-p.b)/2);c.stroke();document.getElementById('waveMeta').textContent=(data.wave_duration_ms||0).toFixed(2)+' ms 窗口'}
function drawSpectrum(data){const canvas=document.getElementById('spectrum'),{c,w,h,p}=base(canvas,'频率','相对幅度 / dB');const a=data.spectrum||[];if(a.length<2)return;c.strokeStyle='#007c91';c.lineWidth=1.5;c.beginPath();a.forEach((v,i)=>{const x=p.l+(w-p.l-p.r)*i/(a.length-1),y=p.t+(h-p.t-p.b)*Math.min(1,Math.max(0,(-v.db)/100));i?c.lineTo(x,y):c.moveTo(x,y)});c.stroke();document.getElementById('spectrumMeta').textContent='0 - '+fmtHz(data.spectrum_max_hz||0)}
function drawResponse(data){const canvas=document.getElementById('response'),{c,w,h,p}=base(canvas,'频率 / Hz','归一化增益 / dB'),a=data.response||[];const x0=Math.log10(10),x1=Math.log10(20000),yMin=-.12,yMax=.12;const xp=f=>p.l+(w-p.l-p.r)*(Math.log10(f)-x0)/(x1-x0),yp=g=>p.t+(h-p.t-p.b)*(yMax-g)/(yMax-yMin);c.strokeStyle='#c77d00';c.setLineDash([5,4]);[.05,-.05].forEach(g=>{c.beginPath();c.moveTo(p.l,yp(g));c.lineTo(w-p.r,yp(g));c.stroke()});c.setLineDash([]);[10,100,1000,10000,20000].forEach(f=>{const x=xp(f);c.strokeStyle='#e2e7eb';c.beginPath();c.moveTo(x,p.t);c.lineTo(x,h-p.b);c.stroke();c.fillStyle='#66727d';c.textAlign='center';c.fillText(f>=1000?(f/1000)+'k':f,x,h-18)});c.textAlign='left';if(a.length){c.strokeStyle='#b93c38';c.lineWidth=1.8;c.beginPath();a.forEach((v,i)=>{const x=xp(v.frequency_hz),y=yp(Math.max(yMin,Math.min(yMax,v.gain_db)));i?c.lineTo(x,y):c.moveTo(x,y)});c.stroke();a.forEach(v=>{c.fillStyle='#b93c38';c.beginPath();c.arc(xp(v.frequency_hz),yp(Math.max(yMin,Math.min(yMax,v.gain_db))),3.5,0,Math.PI*2);c.fill()})}document.getElementById('responseMeta').textContent=a.length?`${a.length} 个频点 · 参考 ${fmtHz(data.response_reference_hz)}`:'等待频点'}
function update(data){const live=data.live;document.getElementById('linkDot').classList.toggle('on',live);document.getElementById('linkText').textContent=live?(data.demo?'演示数据':'网口数据正常'):'等待网口数据';document.querySelectorAll('.mode').forEach((e,i)=>e.classList.toggle('active',i===data.mode));document.getElementById('modeValue').textContent=data.mode_label||'--';document.getElementById('sourceValue').textContent=data.external?'DAC / 示波器输出':'内部 TFT 展示';document.getElementById('toneValue').textContent=data.tone_hz?fmtHz(data.tone_hz):'--';document.getElementById('sweepValue').textContent=data.sweep?'扫频模式':'固定频点';document.getElementById('dacRateValue').textContent=data.dac_rate_hz?fmtHz(data.dac_rate_hz):'--';document.getElementById('telemetryRate').textContent=data.telemetry_rate_hz?'网口 '+fmtHz(data.telemetry_rate_hz):'--';document.getElementById('amplitudeValue').textContent=data.amplitude_pp?fmtInt(Math.round(data.amplitude_pp)):'--';document.getElementById('amplitudeDb').textContent=data.amplitude_dbfs==null?'--':data.amplitude_dbfs.toFixed(2)+' dBFS';document.getElementById('packetValue').textContent=fmtInt(data.packets);document.getElementById('sampleValue').textContent=fmtInt(data.samples)+' samples';const loss=document.getElementById('lossValue');loss.textContent=data.lost_samples?fmtInt(data.lost_samples)+' 丢点':'连续';loss.className='value '+(data.lost_samples?'bad':'ok');document.getElementById('fifoValue').textContent=(data.fifo_overflow||data.fifo_underflow)?'FIR FIFO 异常':'FIR FIFO 正常';drawWave(data);drawSpectrum(data);drawResponse(data)}
async function poll(){try{const r=await fetch('/api/state',{cache:'no-store'});update(await r.json())}catch(e){}setTimeout(poll,350)}
document.getElementById('clearResponse').onclick=async()=>{await fetch('/api/reset',{method:'POST'})};addEventListener('resize',()=>{});poll();
</script>
</body></html>"""


class TelemetryState:
    def __init__(self, *, demo: bool = False) -> None:
        self.lock = threading.Lock()
        self.ring = np.zeros(RING_SIZE, dtype=np.int32)
        self.write_index = 0
        self.ring_count = 0
        self.packets = 0
        self.samples = 0
        self.lost_packets = 0
        self.lost_samples = 0
        self.last_packet_time = 0.0
        self.last_packet_sequence: int | None = None
        self.expected_sample_sequence: int | None = None
        self.mode = 0
        self.flags = 0
        self.tone_hz = 0
        self.telemetry_rate_hz = 0
        self.hardware_dropped = 0
        self.demo = demo
        self.measurement_key: tuple[int, int] | None = None
        self.measurement_min = 0
        self.measurement_max = 0
        self.measurement_count = 0
        self.settle_remaining = 0
        self.response: dict[tuple[int, int], dict[str, float | int]] = {}

    def _write_ring(self, values: np.ndarray) -> None:
        count = len(values)
        first = min(count, RING_SIZE - self.write_index)
        self.ring[self.write_index : self.write_index + first] = values[:first]
        remaining = count - first
        if remaining:
            self.ring[:remaining] = values[first:]
        self.write_index = (self.write_index + count) % RING_SIZE
        self.ring_count = min(RING_SIZE, self.ring_count + count)

    def _read_last(self, count: int) -> np.ndarray:
        count = min(count, self.ring_count)
        start = (self.write_index - count) % RING_SIZE
        if start + count <= RING_SIZE:
            return self.ring[start : start + count].copy()
        first = self.ring[start:].copy()
        return np.concatenate((first, self.ring[: count - len(first)]))

    def _finalize_measurement(self) -> None:
        if self.measurement_key is None or self.measurement_count == 0:
            return
        amplitude = self.measurement_max - self.measurement_min
        self.response[self.measurement_key] = {
            "amplitude": float(amplitude),
            "samples": self.measurement_count,
        }

    def ingest(self, payload: bytes) -> None:
        if len(payload) < PACKET_HEADER.size:
            raise ValueError("short telemetry datagram")
        (
            magic,
            version,
            packet_type,
            mode,
            flags,
            packet_sequence,
            tone_hz,
            telemetry_rate_hz,
            sample_count,
            sample_width,
            _reserved,
            hardware_dropped,
            first_sample_sequence,
        ) = PACKET_HEADER.unpack_from(payload)
        if magic != MAGIC or version != 1 or packet_type != 1 or sample_width != 24:
            raise ValueError("unsupported telemetry datagram")
        if mode >= len(MODE_LABELS):
            raise ValueError("invalid mode")
        sample_bytes = payload[PACKET_HEADER.size :]
        if len(sample_bytes) != sample_count * 3:
            raise ValueError("sample payload length mismatch")

        packed = np.frombuffer(sample_bytes, dtype=np.uint8).reshape(-1, 3)
        values = (
            (packed[:, 0].astype(np.int32) << 16)
            | (packed[:, 1].astype(np.int32) << 8)
            | packed[:, 2].astype(np.int32)
        )
        values = np.where(values & 0x800000, values - 0x1000000, values).astype(np.int32)
        self.ingest_values(
            values,
            mode=mode,
            flags=flags,
            packet_sequence=packet_sequence,
            tone_hz=tone_hz,
            telemetry_rate_hz=telemetry_rate_hz,
            hardware_dropped=hardware_dropped,
            first_sample_sequence=first_sample_sequence,
        )

    def ingest_values(
        self,
        values: np.ndarray,
        *,
        mode: int,
        flags: int,
        packet_sequence: int,
        tone_hz: int,
        telemetry_rate_hz: int,
        hardware_dropped: int,
        first_sample_sequence: int,
    ) -> None:
        with self.lock:
            if self.last_packet_sequence is not None:
                delta = (packet_sequence - self.last_packet_sequence) & 0xFFFFFFFF
                if delta > 1:
                    self.lost_packets += delta - 1
            if self.expected_sample_sequence is not None:
                gap = (first_sample_sequence - self.expected_sample_sequence) & 0xFFFFFFFF
                if 0 < gap < 0x80000000:
                    self.lost_samples += gap
            self.last_packet_sequence = packet_sequence
            self.expected_sample_sequence = (first_sample_sequence + len(values)) & 0xFFFFFFFF

            key = (mode, tone_hz)
            if key != self.measurement_key:
                self._finalize_measurement()
                self.measurement_key = key
                self.measurement_count = 0
                self.measurement_min = 0
                self.measurement_max = 0
                self.settle_remaining = max(1024, telemetry_rate_hz // 8)
                self.ring_count = 0
                self.write_index = 0

            measured = values
            if self.settle_remaining:
                skipped = min(self.settle_remaining, len(measured))
                self.settle_remaining -= skipped
                measured = measured[skipped:]
            if len(measured):
                local_min = int(measured.min())
                local_max = int(measured.max())
                if self.measurement_count == 0:
                    self.measurement_min = local_min
                    self.measurement_max = local_max
                else:
                    self.measurement_min = min(self.measurement_min, local_min)
                    self.measurement_max = max(self.measurement_max, local_max)
                self.measurement_count += len(measured)
                required = max(2048, telemetry_rate_hz // max(tone_hz, 1))
                if self.measurement_count >= required:
                    self._finalize_measurement()

            self._write_ring(values)
            self.packets += 1
            self.samples += len(values)
            self.mode = mode
            self.flags = flags
            self.tone_hz = tone_hz
            self.telemetry_rate_hz = telemetry_rate_hz
            self.hardware_dropped = hardware_dropped
            self.last_packet_time = time.monotonic()

    def reset_response(self) -> None:
        with self.lock:
            self.response.clear()
            self.measurement_count = 0
            self.settle_remaining = max(1024, self.telemetry_rate_hz // 8)

    def seed_demo_response(self) -> None:
        frequencies = (10, 20, 50, 100, 200, 500, 1000, 2000, 5000, 8000, 10000, 12000, 15000, 18000, 19000, 20000)
        with self.lock:
            for frequency in frequencies:
                gain_db = 0.018 * math.sin(math.log10(frequency) * 3.1) - 0.012 * (frequency / 20000) ** 6
                self.response[(2, frequency)] = {
                    "amplitude": 3_800_000 * 10 ** (gain_db / 20),
                    "samples": 100_000,
                }

    def snapshot(self) -> dict[str, object]:
        with self.lock:
            mode = self.mode
            tone_hz = self.tone_hz
            rate = self.telemetry_rate_hz
            flags = self.flags
            ring_count = self.ring_count
            period_samples = rate // max(tone_hz, 1) if rate else 2048
            waveform_source = self._read_last(min(ring_count, max(2048, period_samples * 2)))
            spectrum_source = self._read_last(min(ring_count, 65536))
            response_rows = [
                (frequency, row)
                for (row_mode, frequency), row in self.response.items()
                if row_mode == mode and row["amplitude"] > 0
            ]
            current_amplitude = (
                self.measurement_max - self.measurement_min
                if self.measurement_count
                else 0
            )
            scalar = {
                "live": (time.monotonic() - self.last_packet_time) < 2.0,
                "demo": self.demo,
                "mode": mode,
                "mode_label": MODE_LABELS[mode],
                "tone_hz": tone_hz,
                "telemetry_rate_hz": rate,
                "dac_rate_hz": DAC_RATES[mode],
                "external": bool(flags & 0x01),
                "fifo_overflow": bool(flags & 0x02),
                "fifo_underflow": bool(flags & 0x04),
                "ratio_pass": bool(flags & 0x08),
                "sweep": bool(flags & 0x10),
                "packets": self.packets,
                "samples": self.samples,
                "lost_packets": self.lost_packets,
                "lost_samples": self.lost_samples,
                "hardware_dropped": self.hardware_dropped,
                "amplitude_pp": current_amplitude,
                "amplitude_dbfs": (
                    20 * math.log10(current_amplitude / 16_777_214)
                    if current_amplitude > 0
                    else None
                ),
            }

        if len(waveform_source):
            step = max(1, math.ceil(len(waveform_source) / 700))
            waveform = waveform_source[::step].astype(np.float64)
            scale = max(float(np.max(np.abs(waveform))), 1.0)
            scalar["waveform"] = np.clip(waveform / scale, -1.0, 1.0).round(5).tolist()
            scalar["wave_duration_ms"] = len(waveform_source) * 1000 / max(rate, 1)
        else:
            scalar["waveform"] = []
            scalar["wave_duration_ms"] = 0

        if len(spectrum_source) >= 1024 and rate:
            length = 1 << int(math.log2(len(spectrum_source)))
            signal = spectrum_source[-length:].astype(np.float64)
            signal -= signal.mean()
            spectrum = np.abs(np.fft.rfft(signal * np.hanning(length)))
            spectrum /= max(float(spectrum.max()), 1.0)
            db = 20 * np.log10(np.maximum(spectrum, 1e-6))
            frequencies = np.fft.rfftfreq(length, 1 / rate)
            max_hz = min(100_000, rate // 2)
            limit = max(2, int(np.searchsorted(frequencies, max_hz)))
            indices = np.linspace(0, limit - 1, min(420, limit), dtype=np.int32)
            scalar["spectrum"] = [
                {"frequency_hz": int(frequencies[index]), "db": round(float(db[index]), 2)}
                for index in indices
            ]
            scalar["spectrum_max_hz"] = int(max_hz)
        else:
            scalar["spectrum"] = []
            scalar["spectrum_max_hz"] = 0

        response_rows.sort(key=lambda item: item[0])
        if response_rows:
            reference_frequency, reference_row = min(response_rows, key=lambda item: abs(item[0] - 1000))
            reference_amplitude = float(reference_row["amplitude"])
            scalar["response"] = [
                {
                    "frequency_hz": frequency,
                    "gain_db": round(20 * math.log10(float(row["amplitude"]) / reference_amplitude), 5),
                    "samples": int(row["samples"]),
                }
                for frequency, row in response_rows
            ]
            scalar["response_reference_hz"] = reference_frequency
        else:
            scalar["response"] = []
            scalar["response_reference_hz"] = 0
        return scalar


class UdpReceiver(threading.Thread):
    def __init__(self, state: TelemetryState, port: int, logger: logging.Logger) -> None:
        super().__init__(daemon=True)
        self.state = state
        self.port = port
        self.logger = logger

    def run(self) -> None:
        sock = socket.socket(socket.AF_INET, socket.SOCK_DGRAM)
        sock.setsockopt(socket.SOL_SOCKET, socket.SO_RCVBUF, 4 * 1024 * 1024)
        sock.bind(("0.0.0.0", self.port))
        self.logger.info("UDP receiver listening on 0.0.0.0:%d", self.port)
        while True:
            payload, address = sock.recvfrom(2048)
            try:
                self.state.ingest(payload)
            except ValueError as exc:
                self.logger.warning("Rejected datagram from %s: %s", address, exc)


class DemoProducer(threading.Thread):
    def __init__(self, state: TelemetryState) -> None:
        super().__init__(daemon=True)
        self.state = state

    def run(self) -> None:
        rate = 1_411_200
        tone = 8_000
        phase = 0.0
        sequence = 0
        packet = 0
        while True:
            indices = np.arange(2048)
            angles = phase + indices * (2 * np.pi * tone / rate)
            values = (1_900_000 * np.sin(angles) + 28_000 * np.sin(angles * 3)).astype(np.int32)
            self.state.ingest_values(
                values,
                mode=2,
                flags=0x19,
                packet_sequence=packet,
                tone_hz=tone,
                telemetry_rate_hz=rate,
                hardware_dropped=0,
                first_sample_sequence=sequence,
            )
            phase = float((angles[-1] + 2 * np.pi * tone / rate) % (2 * np.pi))
            sequence = (sequence + len(values)) & 0xFFFFFFFF
            packet = (packet + 1) & 0xFFFFFFFF
            time.sleep(0.025)


def make_handler(state: TelemetryState, logger: logging.Logger) -> type[BaseHTTPRequestHandler]:
    class DashboardHandler(BaseHTTPRequestHandler):
        def _send(self, status: int, content_type: str, body: bytes) -> None:
            self.send_response(status)
            self.send_header("Content-Type", content_type)
            self.send_header("Content-Length", str(len(body)))
            self.send_header("Cache-Control", "no-store")
            self.end_headers()
            self.wfile.write(body)

        def do_GET(self) -> None:  # noqa: N802
            if self.path == "/":
                self._send(200, "text/html; charset=utf-8", HTML.encode("utf-8"))
            elif self.path == "/api/state":
                body = json.dumps(state.snapshot(), ensure_ascii=False, separators=(",", ":")).encode("utf-8")
                self._send(200, "application/json; charset=utf-8", body)
            else:
                self._send(404, "text/plain; charset=utf-8", b"Not found")

        def do_POST(self) -> None:  # noqa: N802
            if self.path == "/api/reset":
                state.reset_response()
                self._send(204, "text/plain", b"")
            else:
                self._send(404, "text/plain; charset=utf-8", b"Not found")

        def log_message(self, format_string: str, *args: object) -> None:
            logger.info("HTTP %s - %s", self.client_address[0], format_string % args)

    return DashboardHandler


def configure_logger(root: Path) -> logging.Logger:
    log_dir = root / "logs"
    log_dir.mkdir(parents=True, exist_ok=True)
    logger = logging.getLogger("ifir-dashboard")
    logger.setLevel(logging.INFO)
    handler = RotatingFileHandler(
        log_dir / "dashboard.log",
        maxBytes=2 * 1024 * 1024,
        backupCount=3,
        encoding="utf-8",
    )
    handler.setFormatter(logging.Formatter("%(asctime)s %(levelname)s %(message)s"))
    logger.handlers.clear()
    logger.addHandler(handler)
    return logger


def parse_args() -> argparse.Namespace:
    parser = argparse.ArgumentParser(description="IFIR UDP telemetry dashboard")
    parser.add_argument("--udp-port", type=int, default=4000)
    parser.add_argument("--http-host", default="127.0.0.1")
    parser.add_argument("--http-port", type=int, default=8000)
    parser.add_argument("--no-browser", action="store_true")
    parser.add_argument("--demo", action="store_true")
    return parser.parse_args()


def main() -> None:
    args = parse_args()
    root = Path(__file__).resolve().parent
    logger = configure_logger(root)
    state = TelemetryState(demo=args.demo)

    if args.demo:
        state.seed_demo_response()
        DemoProducer(state).start()
    else:
        UdpReceiver(state, args.udp_port, logger).start()

    server = ThreadingHTTPServer((args.http_host, args.http_port), make_handler(state, logger))
    url = f"http://{args.http_host}:{args.http_port}/"
    logger.info("Dashboard started at %s demo=%s", url, args.demo)
    print(f"Dashboard: {url}")
    print(f"Log: {root / 'logs' / 'dashboard.log'}")
    if not args.no_browser:
        threading.Timer(0.6, lambda: webbrowser.open(url)).start()
    try:
        server.serve_forever()
    except KeyboardInterrupt:
        logger.info("Dashboard stopped")
    finally:
        server.server_close()


if __name__ == "__main__":
    main()
