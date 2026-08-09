from __future__ import annotations

import argparse
import binascii
import struct
from pathlib import Path


def internet_checksum(header: bytes) -> int:
    total = sum(struct.unpack(f"!{len(header) // 2}H", header))
    while total >> 16:
        total = (total & 0xFFFF) + (total >> 16)
    return (~total) & 0xFFFF


def signed24(raw: bytes) -> int:
    value = int.from_bytes(raw, "big")
    return value - (1 << 24) if value & (1 << 23) else value


def verify_wire_frame(wire_bytes: bytes, expected_packet_sequence: int) -> int:
    assert wire_bytes[:7] == b"\x55" * 7
    assert wire_bytes[7] == 0xD5

    frame = wire_bytes[8:-4]
    fcs = wire_bytes[-4:]
    assert len(frame) == 850, len(frame)
    assert fcs == struct.pack("<I", binascii.crc32(frame) & 0xFFFFFFFF)
    assert frame[:6] == bytes.fromhex("ff ff ff ff ff ff")
    assert frame[6:12] == bytes.fromhex("02 49 46 49 52 02")
    assert frame[12:14] == bytes.fromhex("08 00")

    ip = frame[14:34]
    assert internet_checksum(ip) == 0
    assert struct.unpack("!H", ip[2:4])[0] == 836
    assert ip[9] == 17
    assert ip[12:16] == bytes((169, 254, 100, 2))
    assert ip[16:20] == bytes((255, 255, 255, 255))

    udp = frame[34:42]
    assert struct.unpack("!HHH", udp[:6]) == (4000, 4000, 816)
    payload = frame[42:]
    assert payload[:4] == b"IFIR"
    version, packet_type, mode, flags = payload[4:8]
    assert (version, mode, flags) == (2, 2, 0x19)
    assert packet_type in (1, 2)
    assert struct.unpack("!I", payload[8:12])[0] == expected_packet_sequence
    assert struct.unpack("!I", payload[12:16])[0] == 8000
    expected_rate = 1_411_200 if packet_type == 1 else 44_100
    assert struct.unpack("!I", payload[16:20])[0] == expected_rate
    assert struct.unpack("!H", payload[20:22])[0] == 256
    assert payload[22] == 24
    assert payload[23] == 57
    assert struct.unpack("!I", payload[24:28])[0] == 0
    assert struct.unpack("!I", payload[28:32])[0] == 0
    assert struct.unpack("!Q", payload[32:40])[0] == 1_000_000

    samples = [
        signed24(payload[offset : offset + 3])
        for offset in range(40, len(payload), 3)
    ]
    expected = list(range(1000, 1256)) if packet_type == 1 else list(range(-128, 128))
    assert samples == expected
    return packet_type


def main() -> None:
    parser = argparse.ArgumentParser()
    parser.add_argument("input", type=Path)
    args = parser.parse_args()

    wire_bytes = bytes(
        int(line.strip(), 16)
        for line in args.input.read_text(encoding="utf-8").splitlines()
        if line.strip()
    )
    assert len(wire_bytes) == 2 * 862, len(wire_bytes)
    packet_types = {
        verify_wire_frame(wire_bytes[offset : offset + 862], offset // 862)
        for offset in range(0, len(wire_bytes), 862)
    }
    assert packet_types == {1, 2}
    print("PASS: protocol v2 input/output packets, timestamps, IPv4 checksum, "
          "Ethernet CRC, and 512 samples")


if __name__ == "__main__":
    main()
