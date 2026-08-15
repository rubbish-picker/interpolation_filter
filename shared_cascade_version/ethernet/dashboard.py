# -*- coding: utf-8 -*-
from __future__ import annotations

import argparse
from dataclasses import dataclass, field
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
from urllib.parse import parse_qs, urlparse

import numpy as np


PACKET_HEADER = struct.Struct("!4sBBBBIIIHBBIIQ")
MAGIC = b"IFIR"
PROTOCOL_VERSION = 2
PACKET_OUTPUT = 1
PACKET_INPUT = 2
TIMEBASE_HZ = 50_000_000
FULL_SCALE = float((1 << 23) - 1)
MODE_LABELS = (
    "44.1 kHz x4",
    "44.1 kHz x8",
    "44.1 kHz x128",
    "48 kHz x4",
    "48 kHz x8",
    "48 kHz x128",
)
INTERPOLATION_RATIOS = (4, 8, 128, 4, 8, 128)
INPUT_RATES = (44_100, 44_100, 44_100, 48_000, 48_000, 48_000)
OUTPUT_RATES = (176_400, 352_800, 5_644_800, 192_000, 384_000, 6_144_000)
CONTROL_MAGIC = b"IFCT"
CONTROL_VERSION = 1
CONTROL_PORT = 4001
CONTROL_WAVEFORMS = {"sine": 0, "triangle": 1, "square": 2}
SWEEP_FREQUENCIES = (
    10, 11, 13, 14, 16, 18, 21, 23, 26, 30, 33, 38, 43, 48, 54, 61,
    69, 78, 88, 99, 112, 126, 142, 160, 181, 204, 230, 260, 293, 331,
    373, 421, 475, 536, 605, 682, 770, 868, 980, 1105, 1247, 1407,
    1587, 1791, 2021, 2280, 2572, 2902, 3274, 3694, 4167, 4702,
    5305, 5985, 6752, 7618, 8595, 9697, 10941, 12344, 13926, 15712,
    17727, 20000,
)


HTML = r"""<!doctype html>
<html lang="zh-CN">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width,initial-scale=1">
<title>IFIR 高精度观测台</title>
<style>
:root{color-scheme:light;--bg:#eef1f3;--panel:#fff;--ink:#15202b;--muted:#61707c;--line:#d6dde2;--header:#18242d;--input:#087f5b;--output:#006d88;--gain:#9b5c00;--phase:#7b4ba1;--bad:#b63b36}
*{box-sizing:border-box}body{margin:0;background:var(--bg);color:var(--ink);font:14px/1.45 "Segoe UI","Microsoft YaHei",sans-serif;letter-spacing:0}
header{min-height:58px;background:var(--header);color:#fff;border-bottom:4px solid var(--output);display:flex;align-items:center;justify-content:space-between;padding:10px 22px;gap:16px}
h1{font-size:20px;font-weight:600;margin:0;letter-spacing:0}.live{display:flex;align-items:center;gap:9px;font-variant-numeric:tabular-nums}.dot{width:9px;height:9px;border-radius:50%;background:var(--bad)}.dot.on{background:#33be83;box-shadow:0 0 0 4px #33be8328}
main{max-width:1540px;margin:0 auto;padding:14px 18px 24px}.toolbar{display:flex;align-items:center;justify-content:space-between;gap:12px;flex-wrap:wrap;margin-bottom:10px}.mode-tabs{display:grid;grid-template-columns:repeat(6,minmax(128px,1fr));gap:6px;flex:1}
.mode{min-height:42px;border:1px solid var(--line);background:var(--panel);color:var(--muted);border-radius:4px;padding:5px 9px;text-align:left;cursor:pointer}.mode strong,.mode span{display:block}.mode strong{font-size:12px;font-weight:600;color:var(--ink)}.mode span{font-size:11px;margin-top:1px}.mode.active{border-color:var(--output);box-shadow:inset 0 -3px 0 var(--output)}.mode.live-mode span{color:var(--input)}
.controls{display:flex;align-items:center;gap:8px;flex-wrap:wrap}.segment{display:flex;border:1px solid #aeb9c1;border-radius:4px;overflow:hidden}.segment button{border:0;border-right:1px solid #aeb9c1;border-radius:0}.segment button:last-child{border-right:0}
button{height:32px;border:1px solid #aeb9c1;background:#fff;color:var(--ink);border-radius:4px;padding:0 11px;cursor:pointer;font:inherit}button:hover{border-color:var(--output);color:var(--output)}button.selected{background:var(--header);color:#fff}.control-open-button{border-color:var(--input);background:var(--input);color:#fff;font-weight:600}.control-open-button:hover{background:#066d4e;color:#fff}
.control-panel{display:none;align-items:end;gap:12px;flex-wrap:wrap;background:var(--panel);border:1px solid var(--line);border-radius:6px;padding:10px 12px;margin:-2px 0 12px}.control-panel.open{display:flex}.control-field{display:grid;gap:3px}.control-field label{font-size:11px;color:var(--muted)}.control-field select,.control-field input{height:32px;border:1px solid #aeb9c1;border-radius:4px;background:#fff;color:var(--ink);padding:0 9px;font:inherit}.control-field input{width:118px}.control-actions{display:flex;gap:7px}.control-status{font-size:12px;color:var(--muted);margin-left:auto;align-self:center}.control-status.active{color:var(--input);font-weight:600}
.metrics{display:grid;grid-template-columns:repeat(7,minmax(105px,1fr));background:var(--panel);border:1px solid var(--line);border-radius:6px;margin-bottom:12px}.metric{min-height:67px;padding:10px 12px;border-right:1px solid var(--line)}.metric:last-child{border-right:0}.label{font-size:11px;color:var(--muted);margin-bottom:4px}.value{font-size:17px;font-weight:600;font-variant-numeric:tabular-nums;white-space:nowrap}.sub{font-size:11px;color:var(--muted);margin-top:1px;white-space:nowrap;overflow:hidden;text-overflow:ellipsis}
.grid{display:grid;grid-template-columns:1fr 1fr;gap:12px}.panel{position:relative;background:var(--panel);border:1px solid var(--line);border-radius:6px;min-width:0}.panel.wide{grid-column:1/-1}.panel-head{min-height:43px;display:flex;align-items:center;justify-content:space-between;padding:5px 10px 5px 12px;border-bottom:1px solid var(--line);gap:10px}.panel-heading{display:flex;align-items:baseline;gap:10px;min-width:0}h2{font-size:13px;font-weight:600;margin:0;white-space:nowrap}.panel-meta{font-size:11px;color:var(--muted);font-variant-numeric:tabular-nums;white-space:nowrap;overflow:hidden;text-overflow:ellipsis}.wave-scale{display:flex;align-items:center;border:1px solid #c2cbd1;border-radius:4px;overflow:hidden;flex:0 0 auto}.wave-scale button{width:31px;height:27px;border:0;border-right:1px solid #c2cbd1;border-radius:0;padding:0;font-size:15px}.wave-scale button:last-child{border-right:0}.wave-scale .auto-scale{width:43px;font-size:11px}
canvas{display:block;width:100%;height:250px}.wide canvas{height:286px}.tooltip{position:absolute;display:none;z-index:2;pointer-events:none;background:#18242df2;color:#fff;border-radius:3px;padding:6px 8px;font-size:11px;font-variant-numeric:tabular-nums;white-space:nowrap}
.input-title{color:var(--input)}.output-title{color:var(--output)}.gain-title{color:var(--gain)}.phase-title{color:var(--phase)}.bad{color:var(--bad)}
@media(max-width:1050px){.mode-tabs{grid-template-columns:repeat(3,1fr)}.metrics{grid-template-columns:repeat(4,1fr)}.metric{border-bottom:1px solid var(--line)}}
@media(max-width:760px){header{padding:9px 13px}.toolbar{align-items:stretch}.mode-tabs{grid-template-columns:repeat(2,1fr);flex:1 0 100%;width:100%}.controls{flex:1 0 100%;justify-content:space-between}.metrics{grid-template-columns:repeat(2,1fr)}.grid{grid-template-columns:1fr}.panel.wide{grid-column:auto}canvas,.wide canvas{height:235px}.metric:nth-child(even){border-right:0}}
</style>
</head>
<body>
<header><h1>IFIR 高精度观测台</h1><div class="live"><span id="liveText">等待数据</span><span id="liveDot" class="dot"></span></div></header>
<main>
  <div class="toolbar">
    <div class="mode-tabs" id="modeTabs"></div>
    <div class="controls">
      <div class="segment" aria-label="FFT 频域范围"><button id="fftBase" class="selected">基带</button><button id="fftFull">全带</button></div>
      <div class="segment" aria-label="波形时间窗口"><button id="waveShort" class="selected">短窗</button><button id="waveMedium">中窗</button><button id="waveFull">全窗</button></div>
      <button id="computerInput" class="control-open-button">电脑输入设置</button>
      <button id="clearSweep">清空扫频</button>
    </div>
  </div>
  <section class="control-panel" id="computerControlPanel">
    <div class="control-field"><label for="controlWaveform">波形</label><select id="controlWaveform"><option value="sine">正弦波</option><option value="triangle">三角波</option><option value="square">方波</option></select></div>
    <div class="control-field"><label for="controlFrequency">频率 / Hz</label><input id="controlFrequency" type="number" min="1" max="20000" step="1" value="1000"></div>
    <div class="control-field"><label for="controlAmplitude">幅度 / %</label><input id="controlAmplitude" type="number" min="0" max="100" step="1" value="80"></div>
    <div class="control-actions"><button id="applyComputerInput">应用</button><button id="releaseComputerInput">恢复板载输入</button></div>
    <span class="control-status" id="computerControlStatus">板载输入</span>
  </section>
  <section class="metrics">
    <div class="metric"><div class="label">当前频点</div><div class="value" id="tone">--</div><div class="sub" id="point">--</div></div>
    <div class="metric"><div class="label">输入采样率</div><div class="value" id="inputRate">--</div><div class="sub">24 bit</div></div>
    <div class="metric"><div class="label">输出遥测率</div><div class="value" id="outputRate">--</div><div class="sub" id="outputPhysical">--</div></div>
    <div class="metric"><div class="label">输入幅值</div><div class="value" id="inputLevel">--</div><div class="sub">dBFS</div></div>
    <div class="metric"><div class="label">输出幅值</div><div class="value" id="outputLevel">--</div><div class="sub">dBFS</div></div>
    <div class="metric"><div class="label">扫频进度</div><div class="value" id="progress">0 / 64</div><div class="sub" id="sweepState">--</div></div>
    <div class="metric"><div class="label">链路</div><div class="value" id="loss">--</div><div class="sub" id="packets">--</div></div>
  </section>
  <section class="grid">
    <article class="panel"><div class="panel-head"><div class="panel-heading"><h2 class="input-title">输入波形</h2><span class="panel-meta" id="inputWaveMeta"></span></div><div class="wave-scale"><button id="inputZoomOut" title="缩小输入波形">−</button><button id="inputZoomAuto" class="auto-scale selected" title="输入波形自动量程">自动</button><button id="inputZoomIn" title="放大输入波形">+</button></div></div><canvas id="inputWave"></canvas><div class="tooltip"></div></article>
    <article class="panel"><div class="panel-head"><div class="panel-heading"><h2 class="output-title">输出波形</h2><span class="panel-meta" id="outputWaveMeta"></span></div><div class="wave-scale"><button id="outputZoomOut" title="缩小输出波形">−</button><button id="outputZoomAuto" class="auto-scale selected" title="输出波形自动量程">自动</button><button id="outputZoomIn" title="放大输出波形">+</button></div></div><canvas id="outputWave"></canvas><div class="tooltip"></div></article>
    <article class="panel"><div class="panel-head"><div class="panel-heading"><h2 class="input-title">输入 FFT</h2><span class="panel-meta" id="inputFftMeta"></span></div></div><canvas id="inputFft"></canvas><div class="tooltip"></div></article>
    <article class="panel"><div class="panel-head"><div class="panel-heading"><h2 class="output-title">输出 FFT</h2><span class="panel-meta" id="outputFftMeta"></span></div></div><canvas id="outputFft"></canvas><div class="tooltip"></div></article>
    <article class="panel wide"><div class="panel-head"><div class="panel-heading"><h2 class="gain-title">幅频响应</h2><span class="panel-meta" id="gainMeta"></span></div></div><canvas id="gainChart"></canvas><div class="tooltip"></div></article>
    <article class="panel wide"><div class="panel-head"><div class="panel-heading"><h2 class="phase-title">相频响应</h2><span class="panel-meta" id="phaseMeta"></span></div></div><canvas id="phaseChart"></canvas><div class="tooltip"></div></article>
  </section>
</main>
<script>
const modeLabels=["44.1 kHz x4","44.1 kHz x8","44.1 kHz x128","48 kHz x4","48 kHz x8","48 kHz x128"];
const waveformLabels=["正弦波","三角波","方波"];
let selectedMode=0,fftView="baseband",waveWindow="short",lastState=null;
const waveZoom={input:1,output:1};
const colors={input:"#087f5b",output:"#006d88",gain:"#9b5c00",phase:"#7b4ba1"};
const fmtHz=v=>v>=1e6?(v/1e6).toFixed(4)+" MHz":v>=1e3?(v/1e3).toFixed(v<1e4?3:1)+" kHz":Math.round(v)+" Hz";
const fmtNum=v=>new Intl.NumberFormat("zh-CN").format(v||0);
const fmtFs=v=>v>=.1?v.toFixed(2):v>=.01?v.toFixed(3):v.toExponential(1);
class Plot{
  constructor(id,color){this.canvas=document.getElementById(id);this.ctx=this.canvas.getContext("2d");this.color=color;this.data=[];this.opts={};this.tooltip=this.canvas.parentElement.querySelector(".tooltip");this.canvas.addEventListener("mousemove",e=>this.hover(e));this.canvas.addEventListener("mouseleave",()=>this.tooltip.style.display="none")}
  set(data,opts){this.data=data||[];this.opts=opts||{};this.draw()}
  scales(w,h,p){const xs=this.data.map(d=>d.x),ys=this.data.map(d=>d.y);let xmin=this.opts.xmin??Math.min(...xs),xmax=this.opts.xmax??Math.max(...xs),ymin=this.opts.ymin??Math.min(...ys),ymax=this.opts.ymax??Math.max(...ys);if(!isFinite(xmin)||xmin===xmax){xmin=0;xmax=1}if(!isFinite(ymin)||ymin===ymax){ymin-=1;ymax+=1}const pad=(ymax-ymin)*.08;ymin=this.opts.ymin??(ymin-pad);ymax=this.opts.ymax??(ymax+pad);const tx=x=>p.l+(this.opts.logx?(Math.log10(x)-Math.log10(xmin))/(Math.log10(xmax)-Math.log10(xmin)):(x-xmin)/(xmax-xmin))*(w-p.l-p.r);const ty=y=>p.t+(ymax-y)/(ymax-ymin)*(h-p.t-p.b);return{xmin,xmax,ymin,ymax,tx,ty}}
  draw(){const c=this.canvas,rect=c.getBoundingClientRect(),dpr=devicePixelRatio||1;c.width=Math.max(1,Math.round(rect.width*dpr));c.height=Math.max(1,Math.round(rect.height*dpr));const x=this.ctx;x.setTransform(dpr,0,0,dpr,0,0);const w=rect.width,h=rect.height,p=this.opts.padding||{l:64,r:20,t:16,b:48};x.clearRect(0,0,w,h);const s=this.scales(w,h,p);x.font="11px Segoe UI";x.lineWidth=1;x.strokeStyle="#dce2e6";x.fillStyle="#61707c";for(let i=0;i<=4;i++){const py=p.t+(h-p.t-p.b)*i/4;x.beginPath();x.moveTo(p.l,py);x.lineTo(w-p.r,py);x.stroke();const v=s.ymax-(s.ymax-s.ymin)*i/4;x.textAlign="right";x.fillText((this.opts.yfmt||((q)=>q.toFixed(1)))(v),p.l-8,py+4)}for(let i=0;i<=4;i++){const f=i/4,px=p.l+(w-p.l-p.r)*f;let v;if(this.opts.logx){v=Math.pow(10,Math.log10(s.xmin)+(Math.log10(s.xmax)-Math.log10(s.xmin))*f)}else v=s.xmin+(s.xmax-s.xmin)*f;x.beginPath();x.moveTo(px,p.t);x.lineTo(px,h-p.b);x.stroke();x.textAlign=i===0?"left":i===4?"right":"center";x.fillText((this.opts.xfmt||((q)=>q.toFixed(1)))(v),px,h-p.b+18)}x.fillStyle="#61707c";x.textAlign="center";x.fillText(this.opts.xlabel||"",p.l+(w-p.l-p.r)/2,h-9);x.save();x.translate(14,p.t+(h-p.t-p.b)/2);x.rotate(-Math.PI/2);x.fillText(this.opts.ylabel||"",0,0);x.restore();this.points=[];if(this.data.length){x.save();x.beginPath();x.rect(p.l,p.t,w-p.l-p.r,h-p.t-p.b);x.clip();x.strokeStyle=this.color;x.lineWidth=1.6;x.beginPath();this.data.forEach((d,i)=>{const px=s.tx(d.x),py=s.ty(d.y);this.points.push({px,py,d});if(i)x.lineTo(px,py);else x.moveTo(px,py)});x.stroke();if(this.opts.marks){x.fillStyle=this.color;this.points.forEach(q=>{x.beginPath();x.arc(q.px,q.py,2.3,0,Math.PI*2);x.fill()})}x.restore()}x.strokeStyle="#6f7d87";x.lineWidth=1;x.strokeRect(p.l,p.t,w-p.l-p.r,h-p.t-p.b)}
  hover(e){if(!this.points?.length)return;const r=this.canvas.getBoundingClientRect(),mx=e.clientX-r.left;let q=this.points.reduce((a,b)=>Math.abs(b.px-mx)<Math.abs(a.px-mx)?b:a);this.tooltip.textContent=(this.opts.tip||((d)=>d.x+", "+d.y))(q.d);this.tooltip.style.display="block";this.tooltip.style.left=Math.min(r.width-150,Math.max(5,q.px+9))+"px";this.tooltip.style.top=Math.max(48,q.py-8)+"px"}
}
const plots={inputWave:new Plot("inputWave",colors.input),outputWave:new Plot("outputWave",colors.output),inputFft:new Plot("inputFft",colors.input),outputFft:new Plot("outputFft",colors.output),gain:new Plot("gainChart",colors.gain),phase:new Plot("phaseChart",colors.phase)};
function buildModes(statuses){const root=document.getElementById("modeTabs");root.innerHTML="";statuses.forEach((s,i)=>{const b=document.createElement("button");b.className="mode"+(i===selectedMode?" active":"")+(s.live?" live-mode":"");b.innerHTML=`<strong>${modeLabels[i]}</strong><span>${s.response_points}/64 点 · ${s.live?"采集中":"已缓存"}</span>`;b.onclick=()=>{selectedMode=i;refresh()};root.appendChild(b)})}
function series(rows,x="x",y="y"){return (rows||[]).map(d=>({x:d[x],y:d[y]}))}
function niceLimit(data){const peak=Math.max(0,...data.map(d=>Math.abs(d.y)));if(!isFinite(peak)||peak===0)return 1;const raw=Math.min(1,peak*1.12),power=Math.pow(10,Math.floor(Math.log10(raw))),scaled=raw/power,nice=scaled<=1?1:scaled<=2?2:scaled<=5?5:10;return Math.min(1,nice*power)}
function scaledLimit(data,channel){return Math.max(1e-6,Math.min(1,niceLimit(data)/waveZoom[channel]))}
function render(s){lastState=s;document.getElementById("liveDot").classList.toggle("on",s.live);document.getElementById("liveText").textContent=s.live?"UDP 实时":"等待 UDP";buildModes(s.modes);document.getElementById("tone").textContent=s.tone_hz?fmtHz(s.tone_hz):"--";document.getElementById("point").textContent=s.sweep_point<64?`F${String(s.sweep_point).padStart(2,"0")}`:"固定频率";document.getElementById("inputRate").textContent=fmtHz(s.input.rate_hz);document.getElementById("outputRate").textContent=fmtHz(s.output.rate_hz);document.getElementById("outputPhysical").textContent=`物理 ${fmtHz(s.output.physical_rate_hz)}`;document.getElementById("inputLevel").textContent=s.input.level_dbfs==null?"--":s.input.level_dbfs.toFixed(2);document.getElementById("outputLevel").textContent=s.output.level_dbfs==null?"--":s.output.level_dbfs.toFixed(2);document.getElementById("progress").textContent=`${s.response.length} / 64`;document.getElementById("sweepState").textContent=s.sweep?"自动扫频":"实时观测";const totalLoss=s.lost_packets+s.input.lost_samples+s.output.lost_samples+s.input.hardware_dropped+s.output.hardware_dropped;document.getElementById("loss").textContent=totalLoss?fmtNum(totalLoss):"无丢失";document.getElementById("loss").classList.toggle("bad",!!totalLoss);document.getElementById("packets").textContent=`${fmtNum(s.packets)} 包`;const controlStatus=document.getElementById("computerControlStatus");document.getElementById("computerInput").classList.toggle("selected",s.computer_control);controlStatus.classList.toggle("active",s.computer_control);controlStatus.textContent=s.computer_control?`电脑输入 · ${waveformLabels[s.computer_waveform]||"波形"} · ${fmtHz(s.tone_hz)}`:"板载输入";
  const inputRows=s.input.waveform||[],outputRows=s.output.waveform||[],inputWave=series(inputRows,"time_ms","value_fs"),outputWave=series(outputRows,"time_ms","value_fs"),inputLimit=scaledLimit(inputWave,"input"),outputLimit=scaledLimit(outputWave,"output"),inputDuration=inputRows.length>1?inputRows[inputRows.length-1].time_ms-inputRows[0].time_ms:0,outputDuration=outputRows.length>1?outputRows[outputRows.length-1].time_ms-outputRows[0].time_ms:0;
  document.getElementById("inputWaveMeta").textContent=`${inputRows.length} 点 · ${inputDuration.toFixed(2)} ms · ${s.input.waveform_kind} · ±${fmtFs(inputLimit)} FS`;document.getElementById("outputWaveMeta").textContent=`${outputRows.length} 点 · ${outputDuration.toFixed(2)} ms · ${s.output.waveform_kind} · ±${fmtFs(outputLimit)} FS`;document.getElementById("inputFftMeta").textContent=s.input.fft_resolution_hz?`${s.input.fft_resolution_hz.toFixed(2)} Hz/格 · 峰值 ${fmtHz(s.input.peak_hz)}`:"";document.getElementById("outputFftMeta").textContent=s.output.fft_resolution_hz?`${s.output.fft_resolution_hz.toFixed(2)} Hz/格 · 峰值 ${fmtHz(s.output.peak_hz)}`:"";document.getElementById("gainMeta").textContent=`${s.response.length} 个有效点 · 已补偿 ×${s.interpolation_ratio} 固定增益`;document.getElementById("phaseMeta").textContent=`共同 50 MHz 时间基准`;
  const waveBase={xlabel:"时间 / ms",ylabel:"幅值 / FS",xfmt:v=>v.toFixed(v<10?2:1),yfmt:v=>Math.abs(v)<.01?v.toExponential(1):v.toFixed(2),tip:d=>`${d.x.toFixed(3)} ms · ${d.y.toFixed(5)} FS`,marks:true};plots.inputWave.set(inputWave,{...waveBase,ymin:-inputLimit,ymax:inputLimit});plots.outputWave.set(outputWave,{...waveBase,ymin:-outputLimit,ymax:outputLimit});
  const fftOpts={xmin:0,ymin:-140,ymax:0,xlabel:"频率 / Hz",ylabel:"幅度 / dBFS",xfmt:fmtHz,yfmt:v=>v.toFixed(0),tip:d=>`${fmtHz(d.x)} · ${d.y.toFixed(2)} dBFS`,padding:{l:66,r:22,t:16,b:58}};plots.inputFft.set(series(s.input.spectrum,"frequency_hz","dbfs"),fftOpts);plots.outputFft.set(series(s.output.spectrum,"frequency_hz","dbfs"),fftOpts);
  const gain=series(s.response,"frequency_hz","gain_db"),phase=series(s.response,"frequency_hz","phase_deg");const bodeBase={logx:true,marks:true,xlabel:"频率 / Hz",xfmt:fmtHz};plots.gain.set(gain,{...bodeBase,ylabel:"增益 / dB",yfmt:v=>v.toFixed(2),tip:d=>`${fmtHz(d.x)} · ${d.y.toFixed(4)} dB`});plots.phase.set(phase,{...bodeBase,ylabel:"相位 / °",yfmt:v=>v.toFixed(0),tip:d=>`${fmtHz(d.x)} · ${d.y.toFixed(2)}°`});
}
async function refresh(){try{const r=await fetch(`/api/state?mode=${selectedMode}&fft=${fftView}&wave=${waveWindow}`,{cache:"no-store"});if(r.ok)render(await r.json())}catch(e){}}
async function poll(){await refresh();setTimeout(poll,500)}
document.getElementById("fftBase").onclick=()=>{fftView="baseband";document.getElementById("fftBase").classList.add("selected");document.getElementById("fftFull").classList.remove("selected");refresh()};document.getElementById("fftFull").onclick=()=>{fftView="full";document.getElementById("fftFull").classList.add("selected");document.getElementById("fftBase").classList.remove("selected");refresh()};document.getElementById("clearSweep").onclick=async()=>{await fetch("/api/reset",{method:"POST"});refresh()};addEventListener("resize",()=>{if(lastState)render(lastState)});poll();
function setWaveWindow(value){waveWindow=value;["short","medium","full"].forEach(name=>document.getElementById("wave"+name[0].toUpperCase()+name.slice(1)).classList.toggle("selected",name===value));refresh()}
function setWaveZoom(channel,value){waveZoom[channel]=Math.max(.25,Math.min(16,value));document.getElementById(channel+"ZoomAuto").classList.toggle("selected",waveZoom[channel]===1);if(lastState)render(lastState)}
document.getElementById("waveShort").onclick=()=>setWaveWindow("short");document.getElementById("waveMedium").onclick=()=>setWaveWindow("medium");document.getElementById("waveFull").onclick=()=>setWaveWindow("full");
["input","output"].forEach(channel=>{document.getElementById(channel+"ZoomOut").onclick=()=>setWaveZoom(channel,waveZoom[channel]/2);document.getElementById(channel+"ZoomAuto").onclick=()=>setWaveZoom(channel,1);document.getElementById(channel+"ZoomIn").onclick=()=>setWaveZoom(channel,waveZoom[channel]*2)});
document.getElementById("computerInput").onclick=()=>document.getElementById("computerControlPanel").classList.toggle("open");
async function sendComputerControl(enable){const waveform=document.getElementById("controlWaveform").value,frequency_hz=Number(document.getElementById("controlFrequency").value),amplitude_percent=Number(document.getElementById("controlAmplitude").value),status=document.getElementById("computerControlStatus");try{const r=await fetch("/api/control",{method:"POST",headers:{"Content-Type":"application/json"},body:JSON.stringify({enable,waveform,frequency_hz,amplitude_percent})}),body=await r.json();if(!r.ok)throw new Error(body.error||"控制命令发送失败");status.textContent=enable?"等待板端生效":"等待恢复板载输入";setTimeout(refresh,300)}catch(e){status.textContent=e.message}}
document.getElementById("applyComputerInput").onclick=()=>sendComputerControl(true);document.getElementById("releaseComputerInput").onclick=()=>sendComputerControl(false);
</script>
</body></html>"""


class RingBuffer:
    def __init__(self, size: int) -> None:
        self.values = np.zeros(size, dtype=np.int32)
        self.write_index = 0
        self.count = 0

    def clear(self) -> None:
        self.write_index = 0
        self.count = 0

    def write(self, values: np.ndarray) -> None:
        if len(values) >= len(self.values):
            values = values[-len(self.values):]
        first = min(len(values), len(self.values) - self.write_index)
        self.values[self.write_index:self.write_index + first] = values[:first]
        remaining = len(values) - first
        if remaining:
            self.values[:remaining] = values[first:]
        self.write_index = (self.write_index + len(values)) % len(self.values)
        self.count = min(len(self.values), self.count + len(values))

    def last(self, count: int) -> np.ndarray:
        count = min(count, self.count)
        if count <= 0:
            return np.empty(0, dtype=np.int32)
        start = (self.write_index - count) % len(self.values)
        if start + count <= len(self.values):
            return self.values[start:start + count].copy()
        return np.concatenate((self.values[start:], self.values[:count - (len(self.values) - start)]))


@dataclass
class StreamState:
    ring: RingBuffer
    rate_hz: int = 0
    packets: int = 0
    samples: int = 0
    lost_samples: int = 0
    hardware_dropped: int = 0
    hardware_drop_baseline: int | None = None
    expected_sequence: int | None = None
    expected_timestamp: float | None = None
    display_expected_timestamp: float | None = None
    telemetry_configuration: tuple[int, int, int, int] | None = None
    last_timestamp: int = 0


@dataclass
class FitAccumulator:
    tone_hz: int
    start_tick: float | None = None
    n: int = 0
    sum_s: float = 0.0
    sum_c: float = 0.0
    sum_ss: float = 0.0
    sum_cc: float = 0.0
    sum_sc: float = 0.0
    sum_y: float = 0.0
    sum_ys: float = 0.0
    sum_yc: float = 0.0
    first_used_tick: float | None = None
    last_used_tick: float | None = None

    def add(self, values: np.ndarray, first_tick: int, rate_hz: int) -> None:
        if rate_hz <= 0 or self.tone_hz <= 0 or not len(values):
            return
        if self.start_tick is None:
            settle_ticks = max(TIMEBASE_HZ / self.tone_hz, TIMEBASE_HZ / 100)
            self.start_tick = first_tick + settle_ticks
        indices = np.arange(len(values), dtype=np.float64)
        ticks = first_tick + indices * (TIMEBASE_HZ / rate_hz)
        keep = ticks >= self.start_tick
        if not np.any(keep):
            return
        values_f = values[keep].astype(np.float64)
        kept_indices = indices[keep]
        phase0 = 2 * np.pi * ((self.tone_hz * (first_tick % TIMEBASE_HZ)) % TIMEBASE_HZ) / TIMEBASE_HZ
        phase = phase0 + kept_indices * (2 * np.pi * self.tone_hz / rate_hz)
        sine = np.sin(phase)
        cosine = np.cos(phase)
        self.n += len(values_f)
        self.sum_s += float(sine.sum())
        self.sum_c += float(cosine.sum())
        self.sum_ss += float(sine @ sine)
        self.sum_cc += float(cosine @ cosine)
        self.sum_sc += float(sine @ cosine)
        self.sum_y += float(values_f.sum())
        self.sum_ys += float(values_f @ sine)
        self.sum_yc += float(values_f @ cosine)
        first_used = float(ticks[keep][0])
        last_used = float(ticks[keep][-1])
        self.first_used_tick = first_used if self.first_used_tick is None else min(self.first_used_tick, first_used)
        self.last_used_tick = last_used if self.last_used_tick is None else max(self.last_used_tick, last_used)

    def solve(self) -> tuple[float, float] | None:
        if self.n < 128 or self.first_used_tick is None or self.last_used_tick is None:
            return None
        cycles = (self.last_used_tick - self.first_used_tick) * self.tone_hz / TIMEBASE_HZ
        if cycles < 1.5:
            return None
        matrix = np.array((
            (self.n, self.sum_s, self.sum_c),
            (self.sum_s, self.sum_ss, self.sum_sc),
            (self.sum_c, self.sum_sc, self.sum_cc),
        ), dtype=np.float64)
        vector = np.array((self.sum_y, self.sum_ys, self.sum_yc), dtype=np.float64)
        try:
            _, sine_coeff, cosine_coeff = np.linalg.solve(matrix, vector)
        except np.linalg.LinAlgError:
            return None
        amplitude = float(math.hypot(sine_coeff, cosine_coeff))
        phase = float(math.atan2(cosine_coeff, sine_coeff))
        return amplitude, phase


@dataclass
class FitPair:
    tone_hz: int
    input_fit: FitAccumulator = field(init=False)
    output_fit: FitAccumulator = field(init=False)

    def __post_init__(self) -> None:
        self.input_fit = FitAccumulator(self.tone_hz)
        self.output_fit = FitAccumulator(self.tone_hz)

    def result(self) -> dict[str, float | int] | None:
        input_result = self.input_fit.solve()
        output_result = self.output_fit.solve()
        if input_result is None or output_result is None or input_result[0] <= 0:
            return None
        gain_db = 20 * math.log10(output_result[0] / input_result[0])
        phase = math.atan2(
            math.sin(output_result[1] - input_result[1]),
            math.cos(output_result[1] - input_result[1]),
        )
        return {
            "frequency_hz": self.tone_hz,
            "gain_db": gain_db,
            "phase_rad": phase,
            "input_samples": self.input_fit.n,
            "output_samples": self.output_fit.n,
        }


@dataclass
class ModeState:
    input: StreamState = field(default_factory=lambda: StreamState(RingBuffer(262_144)))
    output: StreamState = field(default_factory=lambda: StreamState(RingBuffer(524_288)))
    flags: int = 0
    tone_hz: int = 0
    sweep_point: int = 255
    last_packet_time: float = 0.0
    active_measurement_point: int = 255
    response: dict[int, FitPair] = field(default_factory=dict)
    display_flags: int = 0
    display_tone_hz: int = 0


class ControlSender:
    def __init__(
        self,
        target: str,
        port: int,
        logger: logging.Logger,
        *,
        bind_address: str | None,
        demo: bool,
    ) -> None:
        self.target = target
        self.port = port
        self.bind_address = bind_address
        self.logger = logger
        self.demo = demo
        self.socket = socket.socket(socket.AF_INET, socket.SOCK_DGRAM)
        self.socket.setsockopt(socket.SOL_SOCKET, socket.SO_BROADCAST, 1)
        if bind_address and not demo:
            self.socket.bind((bind_address, 0))

    @staticmethod
    def build_payload(enable: bool, waveform: str, frequency_hz: int, amplitude_percent: float) -> bytes:
        if waveform not in CONTROL_WAVEFORMS:
            raise ValueError("不支持的波形")
        if not 1 <= frequency_hz <= 20_000:
            raise ValueError("频率必须在 1 Hz 到 20 kHz 之间")
        if not 0 <= amplitude_percent <= 100:
            raise ValueError("幅度必须在 0% 到 100% 之间")
        amplitude_q15 = round(amplitude_percent * 32_767 / 100)
        body = struct.pack(
            "!4sBBBBIH",
            CONTROL_MAGIC,
            CONTROL_VERSION,
            int(enable),
            CONTROL_WAVEFORMS[waveform],
            0,
            frequency_hz,
            amplitude_q15,
        )
        checksum = 0
        for word in struct.unpack("!7H", body):
            checksum ^= word
        return body + struct.pack("!H", checksum)

    def send(self, enable: bool, waveform: str, frequency_hz: int, amplitude_percent: float) -> None:
        payload = self.build_payload(enable, waveform, frequency_hz, amplitude_percent)
        if not self.demo:
            for _ in range(3):
                self.socket.sendto(payload, (self.target, self.port))
        self.logger.info(
            "Control sent bind=%s target=%s:%d enable=%s waveform=%s frequency_hz=%d amplitude_percent=%.2f",
            self.bind_address or "auto",
            self.target,
            self.port,
            enable,
            waveform,
            frequency_hz,
            amplitude_percent,
        )


def decode_signed24(sample_bytes: bytes) -> np.ndarray:
    packed = np.frombuffer(sample_bytes, dtype=np.uint8).reshape(-1, 3)
    values = (
        (packed[:, 0].astype(np.int32) << 16)
        | (packed[:, 1].astype(np.int32) << 8)
        | packed[:, 2].astype(np.int32)
    )
    return np.where(values & 0x800000, values - 0x1000000, values).astype(np.int32)


def waveform_window_count(rate_hz: int, tone_hz: int, wave_view: str) -> int:
    period = rate_hz / max(tone_hz, 1)
    if wave_view == "short":
        return max(60, math.ceil(period * 2))
    if wave_view == "medium":
        return max(180, math.ceil(period * 8))
    return max(4096, math.ceil(period * 3))


def waveform_rows(
    values: np.ndarray,
    rate_hz: int,
    *,
    envelope: bool,
    max_rows: int = 900,
) -> tuple[list[dict[str, float]], float, str]:
    if not len(values) or rate_hz <= 0:
        return [], 0.0, ""
    duration_ms = len(values) * 1000.0 / rate_hz
    if len(values) <= max_rows:
        indices = np.arange(len(values))
        kind = "原始采样"
    elif not envelope:
        indices = np.linspace(0, len(values) - 1, max_rows, dtype=np.int64)
        kind = "等时抽样"
    else:
        edges = np.linspace(0, len(values), max_rows // 2 + 1, dtype=np.int64)
        selected: list[int] = []
        for start, end in zip(edges[:-1], edges[1:]):
            if end <= start:
                continue
            chunk = values[start:end]
            selected.extend((start + int(np.argmin(chunk)), start + int(np.argmax(chunk))))
        indices = np.array(sorted(set(selected)), dtype=np.int64)
        kind = "极值包络"
    rows = [
        {
            "time_ms": round(float(index * 1000.0 / rate_hz), 6),
            "value_fs": round(float(values[index] / FULL_SCALE), 7),
        }
        for index in indices
    ]
    return rows, duration_ms, kind


def spectrum_rows(values: np.ndarray, rate_hz: int, max_hz: float) -> tuple[list[dict[str, float]], float, float, float | None]:
    if len(values) < 1024 or rate_hz <= 0:
        return [], 0.0, 0.0, None
    length = 1 << int(math.floor(math.log2(min(len(values), 262_144))))
    signal = values[-length:].astype(np.float64)
    signal -= signal.mean()
    window = np.hanning(length)
    amplitude = 2.0 * np.abs(np.fft.rfft(signal * window)) / max(float(window.sum()), 1.0)
    amplitude[0] *= 0.5
    dbfs = 20 * np.log10(np.maximum(amplitude / FULL_SCALE, 1e-8))
    frequencies = np.fft.rfftfreq(length, 1.0 / rate_hz)
    limit = max(2, min(len(frequencies), int(np.searchsorted(frequencies, max_hz, side="right"))))
    frequencies = frequencies[:limit]
    dbfs = dbfs[:limit]
    peak_index = int(np.argmax(dbfs[1:]) + 1) if len(dbfs) > 1 else 0
    peak_hz = float(frequencies[peak_index])
    peak_dbfs = float(dbfs[peak_index])
    if len(dbfs) > 700:
        edges = np.linspace(0, len(dbfs), 701, dtype=np.int64)
        selected = []
        for start, end in zip(edges[:-1], edges[1:]):
            if end > start:
                selected.append(start + int(np.argmax(dbfs[start:end])))
        indices = np.array(selected, dtype=np.int64)
    else:
        indices = np.arange(len(dbfs))
    rows = [
        {"frequency_hz": round(float(frequencies[index]), 3), "dbfs": round(float(dbfs[index]), 3)}
        for index in indices
    ]
    return rows, rate_hz / length, peak_hz, peak_dbfs


class TelemetryState:
    def __init__(self, *, demo: bool = False) -> None:
        self.lock = threading.Lock()
        self.modes = [ModeState() for _ in MODE_LABELS]
        self.demo = demo
        self.packets = 0
        self.lost_packets = 0
        self.last_packet_sequence: int | None = None
        self.last_packet_time = 0.0
        self.latest_mode = 0
        self.sweep_active = False
        self.demo_response: list[list[dict[str, float | int]]] = [[] for _ in MODE_LABELS]

    def ingest(self, payload: bytes) -> None:
        if len(payload) < PACKET_HEADER.size:
            raise ValueError("short telemetry datagram")
        (
            magic, version, packet_type, mode, flags, packet_sequence, tone_hz,
            rate_hz, sample_count, sample_width, sweep_point, hardware_dropped,
            first_sample_sequence, first_timestamp,
        ) = PACKET_HEADER.unpack_from(payload)
        if magic != MAGIC or version != PROTOCOL_VERSION:
            raise ValueError("unsupported telemetry protocol")
        if packet_type not in (PACKET_INPUT, PACKET_OUTPUT) or sample_width != 24:
            raise ValueError("unsupported telemetry stream")
        if mode >= len(MODE_LABELS) or (sweep_point != 255 and sweep_point >= 64):
            raise ValueError("invalid mode or sweep point")
        sample_bytes = payload[PACKET_HEADER.size:]
        if len(sample_bytes) != sample_count * 3:
            raise ValueError("sample payload length mismatch")
        self.ingest_values(
            decode_signed24(sample_bytes),
            packet_type=packet_type,
            mode=mode,
            flags=flags,
            packet_sequence=packet_sequence,
            tone_hz=tone_hz,
            rate_hz=rate_hz,
            sweep_point=sweep_point,
            hardware_dropped=hardware_dropped,
            first_sample_sequence=first_sample_sequence,
            first_timestamp=first_timestamp,
        )

    def ingest_values(
        self,
        values: np.ndarray,
        *,
        packet_type: int,
        mode: int,
        flags: int,
        packet_sequence: int,
        tone_hz: int,
        rate_hz: int,
        sweep_point: int,
        hardware_dropped: int,
        first_sample_sequence: int,
        first_timestamp: int,
    ) -> None:
        with self.lock:
            if self.last_packet_sequence is not None:
                packet_gap = (packet_sequence - self.last_packet_sequence) & 0xFFFFFFFF
                if 1 < packet_gap < 0x80000000:
                    self.lost_packets += packet_gap - 1
            self.last_packet_sequence = packet_sequence
            mode_state = self.modes[mode]
            stream = mode_state.input if packet_type == PACKET_INPUT else mode_state.output
            sweep_active = bool(flags & 0x10)
            normal_display_packet = sweep_point == 255 and bool(flags & 0x01)
            # This key mirrors the metadata boundary used by the FPGA packetizer.
            telemetry_configuration = (tone_hz, flags, rate_hz, sweep_point)
            configuration_changed = (
                stream.telemetry_configuration != telemetry_configuration
            )
            if configuration_changed:
                stream.ring.clear()
                stream.lost_samples = 0
                stream.expected_sequence = None
                stream.display_expected_timestamp = None
                stream.hardware_drop_baseline = hardware_dropped
                stream.hardware_dropped = 0
                stream.telemetry_configuration = telemetry_configuration
            if sweep_active and not self.sweep_active:
                for item in self.modes:
                    item.response.clear()
                    item.active_measurement_point = 255
            self.sweep_active = sweep_active
            sample_gap = 0
            if stream.expected_sequence is not None:
                sample_gap = (first_sample_sequence - stream.expected_sequence) & 0xFFFFFFFF
            if 0 < sample_gap < 0x80000000:
                stream.lost_samples += sample_gap
            stream.expected_sequence = (first_sample_sequence + len(values)) & 0xFFFFFFFF
            if normal_display_packet and stream.display_expected_timestamp is not None and rate_hz > 0:
                timestamp_gap = abs(first_timestamp - stream.display_expected_timestamp)
                if timestamp_gap > 4 * TIMEBASE_HZ / rate_hz:
                    stream.ring.clear()
            if normal_display_packet:
                stream.display_expected_timestamp = (
                    first_timestamp + len(values) * TIMEBASE_HZ / max(rate_hz, 1)
                )
            stream.expected_timestamp = first_timestamp + len(values) * TIMEBASE_HZ / max(rate_hz, 1)

            if sweep_point != 255 and sweep_point != mode_state.active_measurement_point:
                mode_state.active_measurement_point = sweep_point
                mode_state.response[sweep_point] = FitPair(tone_hz)
            if sweep_point != 255:
                pair = mode_state.response.setdefault(sweep_point, FitPair(tone_hz))
                target = pair.input_fit if packet_type == PACKET_INPUT else pair.output_fit
                target.add(values, first_timestamp, rate_hz)

            if normal_display_packet:
                stream.ring.write(values)
                mode_state.display_flags = flags
                mode_state.display_tone_hz = tone_hz
            stream.rate_hz = rate_hz
            stream.packets += 1
            stream.samples += len(values)
            if stream.hardware_drop_baseline is None:
                stream.hardware_drop_baseline = hardware_dropped
                hardware_drop_delta = 0
            else:
                hardware_drop_delta = (
                    hardware_dropped - stream.hardware_drop_baseline
                ) & 0xFFFFFFFF
            if hardware_drop_delta >= 0x80000000:
                stream.hardware_drop_baseline = hardware_dropped
                hardware_drop_delta = 0
            stream.hardware_dropped = hardware_drop_delta
            stream.last_timestamp = first_timestamp
            mode_state.flags = flags
            mode_state.tone_hz = tone_hz
            mode_state.sweep_point = sweep_point
            mode_state.last_packet_time = time.monotonic()
            self.packets += 1
            self.last_packet_time = mode_state.last_packet_time
            self.latest_mode = mode

    def reset_response(self) -> None:
        with self.lock:
            for mode in self.modes:
                mode.response.clear()
                mode.active_measurement_point = 255
            self.demo_response = [[] for _ in MODE_LABELS]

    def seed_demo_response(self) -> None:
        for mode in range(6):
            rows = []
            ratio = (4, 8, 128, 4, 8, 128)[mode]
            for frequency in SWEEP_FREQUENCIES:
                normalized = frequency / 20_000
                rows.append({
                    "frequency_hz": frequency,
                    "gain_db": round(-0.012 * normalized ** 8 - 0.002 * math.sin(math.log(frequency) * 2.1), 5),
                    "phase_deg": round(-frequency * (0.018 + 0.0009 * math.log2(ratio)), 3),
                    "input_samples": 8192,
                    "output_samples": 32768,
                })
            self.demo_response[mode] = rows

    def snapshot(self, selected_mode: int, fft_view: str, wave_view: str) -> dict[str, object]:
        selected_mode = max(0, min(5, selected_mode))
        with self.lock:
            now = time.monotonic()
            mode_state = self.modes[selected_mode]
            tone_hz = mode_state.tone_hz
            flags = mode_state.flags
            display_tone_hz = mode_state.display_tone_hz or tone_hz
            display_flags = mode_state.display_flags or flags
            input_rate = mode_state.input.rate_hz or INPUT_RATES[selected_mode]
            output_rate = mode_state.output.rate_hz or (
                OUTPUT_RATES[selected_mode] // 4 if selected_mode in (2, 5) else OUTPUT_RATES[selected_mode]
            )
            input_wave_count = waveform_window_count(input_rate, display_tone_hz, wave_view)
            output_wave_count = waveform_window_count(output_rate, display_tone_hz, wave_view)
            input_values = mode_state.input.ring.last(min(mode_state.input.ring.count, input_wave_count))
            output_values = mode_state.output.ring.last(min(mode_state.output.ring.count, output_wave_count))
            input_fft_values = mode_state.input.ring.last(min(mode_state.input.ring.count, 262_144))
            output_fft_values = mode_state.output.ring.last(min(mode_state.output.ring.count, 262_144))
            response_rows = []
            interpolation_ratio = INTERPOLATION_RATIOS[selected_mode]
            gain_compensation_db = 20 * math.log10(interpolation_ratio)
            for point, pair in sorted(mode_state.response.items()):
                result = pair.result()
                if result is not None:
                    result["gain_db"] = float(result["gain_db"]) + gain_compensation_db
                    result["point"] = point
                    response_rows.append(result)
            if self.demo and self.demo_response[selected_mode]:
                response_rows = [dict(row) for row in self.demo_response[selected_mode]]
            statuses = []
            for index, item in enumerate(self.modes):
                valid_points = sum(1 for pair in item.response.values() if pair.result() is not None)
                if self.demo:
                    valid_points = len(self.demo_response[index])
                statuses.append({
                    "mode": index,
                    "live": (now - item.last_packet_time) < 2.0,
                    "response_points": valid_points,
                    "tone_hz": item.tone_hz,
                })
            scalar = {
                "live": (now - self.last_packet_time) < 2.0,
                "demo": self.demo,
                "selected_mode": selected_mode,
                "latest_mode": self.latest_mode,
                "mode_label": MODE_LABELS[selected_mode],
                "interpolation_ratio": interpolation_ratio,
                "gain_compensation_db": gain_compensation_db,
                "tone_hz": tone_hz if self.sweep_active else display_tone_hz,
                "sweep_point": mode_state.sweep_point if self.sweep_active else 255,
                "sweep": self.sweep_active,
                "external": bool(display_flags & 0x01),
                "computer_control": bool(display_flags & 0x20),
                "computer_waveform": (display_flags >> 6) & 0x03,
                "fifo_overflow": bool(flags & 0x02),
                "fifo_underflow": bool(flags & 0x04),
                "ratio_pass": bool(flags & 0x08),
                "packets": self.packets,
                "lost_packets": self.lost_packets,
                "modes": statuses,
                "input": {
                    "rate_hz": input_rate,
                    "packets": mode_state.input.packets,
                    "samples": mode_state.input.samples,
                    "lost_samples": mode_state.input.lost_samples,
                    "hardware_dropped": mode_state.input.hardware_dropped,
                    "physical_rate_hz": input_rate,
                },
                "output": {
                    "rate_hz": output_rate,
                    "packets": mode_state.output.packets,
                    "samples": mode_state.output.samples,
                    "lost_samples": mode_state.output.lost_samples,
                    "hardware_dropped": mode_state.output.hardware_dropped,
                    "physical_rate_hz": OUTPUT_RATES[selected_mode],
                },
            }

        input_wave, input_duration, input_wave_kind = waveform_rows(
            input_values, input_rate, envelope=wave_view == "full"
        )
        output_wave, output_duration, output_wave_kind = waveform_rows(
            output_values, output_rate, envelope=wave_view == "full"
        )
        max_input_hz = input_rate / 2
        max_output_hz = min(25_000, output_rate / 2) if fft_view == "baseband" else output_rate / 2
        input_spectrum, input_resolution, input_peak_hz, input_peak_dbfs = spectrum_rows(
            input_fft_values, input_rate, max_input_hz
        )
        output_spectrum, output_resolution, output_peak_hz, output_peak_dbfs = spectrum_rows(
            output_fft_values, output_rate, max_output_hz
        )
        scalar["input"].update({
            "waveform": input_wave,
            "wave_duration_ms": input_duration,
            "waveform_kind": input_wave_kind,
            "spectrum": input_spectrum,
            "fft_resolution_hz": input_resolution,
            "peak_hz": input_peak_hz,
            "level_dbfs": input_peak_dbfs,
        })
        scalar["output"].update({
            "waveform": output_wave,
            "wave_duration_ms": output_duration,
            "waveform_kind": output_wave_kind,
            "spectrum": output_spectrum,
            "fft_resolution_hz": output_resolution,
            "peak_hz": output_peak_hz,
            "level_dbfs": output_peak_dbfs,
        })

        if response_rows and "phase_rad" in response_rows[0]:
            phases = np.unwrap(np.array([float(row["phase_rad"]) for row in response_rows]))
            for row, phase in zip(response_rows, phases):
                row["gain_db"] = round(float(row["gain_db"]), 6)
                row["phase_deg"] = round(float(np.degrees(phase)), 4)
                row.pop("phase_rad", None)
        scalar["response"] = response_rows
        return scalar


class UdpReceiver(threading.Thread):
    def __init__(self, state: TelemetryState, port: int, logger: logging.Logger) -> None:
        super().__init__(daemon=True)
        self.state = state
        self.port = port
        self.logger = logger

    def run(self) -> None:
        sock = socket.socket(socket.AF_INET, socket.SOCK_DGRAM)
        sock.setsockopt(socket.SOL_SOCKET, socket.SO_RCVBUF, 16 * 1024 * 1024)
        sock.bind(("0.0.0.0", self.port))
        self.logger.info("UDP protocol v2 receiver listening on 0.0.0.0:%d", self.port)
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
        packet_sequence = 0
        stream_sequences = [[0, 0] for _ in range(6)]
        timestamp = 1_000_000
        while True:
            for mode in range(6):
                tone_hz = 1000
                rates = (INPUT_RATES[mode], OUTPUT_RATES[mode] // 4 if mode in (2, 5) else OUTPUT_RATES[mode])
                for stream_index, (packet_type, rate_hz) in enumerate(((PACKET_INPUT, rates[0]), (PACKET_OUTPUT, rates[1]))):
                    count = 4096 if packet_type == PACKET_OUTPUT else 2048
                    indices = np.arange(count, dtype=np.float64)
                    phase = 2 * np.pi * tone_hz * (timestamp / TIMEBASE_HZ + indices / rate_hz)
                    gain = 0.985 if packet_type == PACKET_OUTPUT else 1.0
                    values = (gain * 2_900_000 * np.sin(phase) + 12_000 * np.sin(phase * 3)).astype(np.int32)
                    self.state.ingest_values(
                        values,
                        packet_type=packet_type,
                        mode=mode,
                        flags=0x09,
                        packet_sequence=packet_sequence,
                        tone_hz=tone_hz,
                        rate_hz=rate_hz,
                        sweep_point=255,
                        hardware_dropped=0,
                        first_sample_sequence=stream_sequences[mode][stream_index],
                        first_timestamp=timestamp,
                    )
                    packet_sequence = (packet_sequence + 1) & 0xFFFFFFFF
                    stream_sequences[mode][stream_index] = (
                        stream_sequences[mode][stream_index] + len(values)
                    ) & 0xFFFFFFFF
            timestamp += 2_500_000
            time.sleep(0.12)


def make_handler(
    state: TelemetryState,
    logger: logging.Logger,
    control_sender: ControlSender,
) -> type[BaseHTTPRequestHandler]:
    class DashboardHandler(BaseHTTPRequestHandler):
        def _send(self, status: int, content_type: str, body: bytes) -> None:
            self.send_response(status)
            self.send_header("Content-Type", content_type)
            self.send_header("Content-Length", str(len(body)))
            self.send_header("Cache-Control", "no-store")
            self.end_headers()
            self.wfile.write(body)

        def do_GET(self) -> None:  # noqa: N802
            parsed = urlparse(self.path)
            if parsed.path == "/":
                self._send(200, "text/html; charset=utf-8", HTML.encode("utf-8"))
            elif parsed.path == "/api/state":
                query = parse_qs(parsed.query)
                try:
                    selected_mode = int(query.get("mode", ["0"])[0])
                except ValueError:
                    selected_mode = 0
                fft_view = query.get("fft", ["baseband"])[0]
                if fft_view not in ("baseband", "full"):
                    fft_view = "baseband"
                wave_view = query.get("wave", ["short"])[0]
                if wave_view not in ("short", "medium", "full"):
                    wave_view = "short"
                body = json.dumps(
                    state.snapshot(selected_mode, fft_view, wave_view),
                    ensure_ascii=False,
                    separators=(",", ":"),
                ).encode("utf-8")
                self._send(200, "application/json; charset=utf-8", body)
            else:
                self._send(404, "text/plain; charset=utf-8", "未找到".encode("utf-8"))

        def do_POST(self) -> None:  # noqa: N802
            if self.path == "/api/reset":
                state.reset_response()
                self._send(204, "text/plain; charset=utf-8", b"")
            elif self.path == "/api/control":
                try:
                    length = int(self.headers.get("Content-Length", "0"))
                    if length <= 0 or length > 4096:
                        raise ValueError("控制参数长度无效")
                    request = json.loads(self.rfile.read(length).decode("utf-8"))
                    enable = bool(request.get("enable", False))
                    waveform = str(request.get("waveform", "sine"))
                    frequency_hz = int(request.get("frequency_hz", 1000))
                    amplitude_percent = float(request.get("amplitude_percent", 80))
                    control_sender.send(enable, waveform, frequency_hz, amplitude_percent)
                    body = json.dumps({"ok": True}, separators=(",", ":")).encode("utf-8")
                    self._send(200, "application/json; charset=utf-8", body)
                except (ValueError, TypeError, OSError, json.JSONDecodeError) as error:
                    logger.warning("Rejected control request: %s", error)
                    body = json.dumps(
                        {"ok": False, "error": str(error)},
                        ensure_ascii=False,
                        separators=(",", ":"),
                    ).encode("utf-8")
                    self._send(400, "application/json; charset=utf-8", body)
            else:
                self._send(404, "text/plain; charset=utf-8", "未找到".encode("utf-8"))

        def log_message(self, format_string: str, *args: object) -> None:
            logger.info("HTTP %s - %s", self.client_address[0], format_string % args)

    return DashboardHandler


def configure_logger(root: Path) -> logging.Logger:
    log_dir = root / "logs"
    log_dir.mkdir(parents=True, exist_ok=True)
    logger = logging.getLogger("ifir-dashboard-v2")
    logger.setLevel(logging.INFO)
    handler = RotatingFileHandler(
        log_dir / "dashboard.log",
        maxBytes=4 * 1024 * 1024,
        backupCount=3,
        encoding="utf-8",
    )
    handler.setFormatter(logging.Formatter("%(asctime)s %(levelname)s %(message)s"))
    logger.handlers.clear()
    logger.addHandler(handler)
    return logger


def parse_args() -> argparse.Namespace:
    parser = argparse.ArgumentParser(description="IFIR protocol v2 telemetry dashboard")
    parser.add_argument("--udp-port", type=int, default=4000)
    parser.add_argument("--http-host", default="127.0.0.1")
    parser.add_argument("--http-port", type=int, default=8000)
    parser.add_argument("--control-target", default="192.168.1.255")
    parser.add_argument("--control-bind")
    parser.add_argument("--control-port", type=int, default=CONTROL_PORT)
    parser.add_argument("--no-browser", action="store_true")
    parser.add_argument("--demo", action="store_true")
    return parser.parse_args()


def main() -> None:
    args = parse_args()
    root = Path(__file__).resolve().parent
    logger = configure_logger(root)
    state = TelemetryState(demo=args.demo)
    control_sender = ControlSender(
        args.control_target,
        args.control_port,
        logger,
        bind_address=args.control_bind,
        demo=args.demo,
    )
    if args.demo:
        state.seed_demo_response()
        DemoProducer(state).start()
    else:
        UdpReceiver(state, args.udp_port, logger).start()
    server = ThreadingHTTPServer(
        (args.http_host, args.http_port),
        make_handler(state, logger, control_sender),
    )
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
