#!/usr/bin/env python3
"""Buat ikon PNG sederhana tanpa dependensi gambar."""
import struct
import zlib
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
OUT = ROOT / "android" / "res" / "drawable" / "ic_launcher.png"


def chunk(tag: bytes, data: bytes) -> bytes:
    return struct.pack(">I", len(data)) + tag + data + struct.pack(">I", zlib.crc32(tag + data) & 0xFFFFFFFF)


def tulis_png(path: Path, size: int = 192) -> None:
    rows = []
    for y in range(size):
        row = bytearray([0])
        for x in range(size):
            cx, cy = size / 2, size / 2
            dx, dy = x - cx, y - cy
            r = (dx * dx + dy * dy) ** 0.5
            if r > size * 0.46:
                row.extend((7, 11, 18, 0))
            elif abs(dx) < size * 0.08 and dy > -size * 0.18:
                row.extend((56, 189, 248, 255))
            elif dy < -size * 0.02 and abs(dx) < size * 0.22:
                row.extend((34, 197, 94, 255))
            else:
                row.extend((18, 26, 45, 255))
        rows.append(bytes(row))
    raw = b"".join(rows)
    ihdr = struct.pack(">IIBBBBB", size, size, 8, 6, 0, 0, 0)
    png = b"\x89PNG\r\n\x1a\n" + chunk(b"IHDR", ihdr) + chunk(b"IDAT", zlib.compress(raw, 9)) + chunk(b"IEND", b"")
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_bytes(png)


if __name__ == "__main__":
    tulis_png(OUT)
    print(OUT)
