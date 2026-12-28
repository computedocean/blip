#!/usr/bin/env python3
"""Seed a throwaway SQLite database with plausible v0.12.0 demo runs for README recordings.

This is a *recording helper only*. It exists so the VHS tapes in this folder can render
a populated HISTORY table (including Jitter, Bloat, Loss, p95, Hint, Speed Range,
per-direction stream counts, Dual-Stack IPv4/IPv6, run notes, and blip Score) without
exposing the real user's `~/.blip/history.db`.

Usage:
    python3 assets/seed_demo_db.py assets/demo.db

Never point this at your real history database.
"""

from __future__ import annotations

import sqlite3
import sys
from pathlib import Path

SCHEMA = """
CREATE TABLE IF NOT EXISTS results (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    tested_at TEXT NOT NULL,
    ping_ms REAL NOT NULL,
    download_mbps REAL NOT NULL,
    upload_mbps REAL NOT NULL,
    isp TEXT DEFAULT 'Unknown',
    location TEXT DEFAULT 'Unknown',
    ip TEXT DEFAULT '',
    ip_v6 TEXT DEFAULT '',
    iface TEXT DEFAULT 'Unknown',
    vpn TEXT DEFAULT '',
    down_mb REAL DEFAULT 25.0,
    up_mb REAL DEFAULT 10.0,
    edge TEXT DEFAULT '--',
    server TEXT DEFAULT 'cloudflare',
    jitter_ms REAL,
    packet_loss_pct REAL,
    ping_min_ms REAL,
    ping_max_ms REAL,
    loss_source TEXT,
    down_latency_ms REAL,
    up_latency_ms REAL,
    bufferbloat_grade TEXT,
    down_lat_mean_ms REAL,
    down_lat_p95_ms REAL,
    down_lat_max_ms REAL,
    down_lat_jitter_ms REAL,
    up_lat_mean_ms REAL,
    up_lat_p95_ms REAL,
    up_lat_max_ms REAL,
    up_lat_jitter_ms REAL,
    gw_idle_ms REAL,
    gw_down_ms REAL,
    gw_up_ms REAL,
    diagnosis TEXT,
    note TEXT DEFAULT '',
    down_min_mbps REAL,
    down_max_mbps REAL,
    up_min_mbps REAL,
    up_max_mbps REAL,
    download_stream_count INTEGER,
    upload_stream_count INTEGER
)
"""

ISP = "Sonic Fiber"
LOCATION = "San Jose, US"
IP_V4 = "203.0.113.42"    # RFC 5737 TEST-NET-3 (documentation only)
IP_V6 = "2001:db8::42"    # RFC 3849 (documentation only)
IFACE = "Wi-Fi (en0)"

# Ordered oldest -> newest so SQLite AUTOINCREMENT IDs (#1 -> #9) align chronologically
# when displayed newest-first (`ID DESC`) alongside a freshly recorded Run #10.
ROWS = [
    # (tested_at, ping, down, up, down_mb, up_mb, vpn, edge, server,
    #  jitter, loss, d_lat, u_lat, grade, d_p95, u_p95, d_jit, u_jit,
    #  gw_idle, gw_d, gw_u, diag, note, d_streams, u_streams)
    (
        "2026-12-25 18:12", 14.2, 612.40, 324.80, 620.0, 330.0, "", "SJC", "cloudflare",
        2.4, 0.0, 34.0, 52.5, "B", 48.0, 72.0, 5.8, 8.6, None, None, None, None,
        "", 8, 6,
    ),
    (
        "2026-12-26 09:44", 19.6, 284.10, 148.50, 290.0, 154.0, "utun4", "LAX", "cloudflare",
        10.8, 1.0, 170.0, 445.0, "F", 242.0, 560.0, 34.5, 68.0, 2.9, 17.5, 22.0,
        "Mixed — both router (+19 ms) and ISP added lag",
        "VPN WireGuard enabled", 6, 4,
    ),
    (
        "2026-12-26 15:26", 11.4, 918.60, 468.20, 924.0, 472.0, "", "SJC", "cloudflare",
        1.1, 0.0, 14.8, 15.9, "A+", 18.2, 20.4, 1.4, 1.7, 1.8, 2.2, 2.5,
        "Clean — neither your router nor ISP added lag under load",
        "Fiber baseline after SQM CAKE", 8, 6,
    ),
    (
        "2026-12-26 21:51", 17.1, 412.30, 220.40, 418.0, 226.0, "", "SJC", "cloudflare",
        6.9, 0.5, 114.0, 285.0, "D", 176.0, 355.0, 22.0, 44.2, 2.7, 4.9, 6.8,
        "Likely upstream — ISP/modem lag; router stayed fast (+4 ms)",
        "", 6, 6,
    ),
    (
        "2026-12-27 11:42", 29.4, 842.50, 418.90, 848.0, 424.0, "", "HEL", "hetzner-hel",
        1.9, 0.0, 41.0, 48.2, "A", 52.0, 61.0, 3.6, 4.9, None, None, None, None,
        "EU 10G node check", 8, 6,
    ),
    (
        "2026-12-27 17:33", 15.8, 348.20, 186.40, 354.0, 192.0, "", "SJC", "cloudflare",
        5.6, 0.0, 74.2, 146.0, "C", 110.0, 206.0, 15.8, 27.4, 2.4, 11.2, 36.0,
        "Likely local — Wi-Fi/router (+34 ms); ISP looks fine, try Ethernet",
        "Upstairs Wi-Fi 5GHz lag test", 6, 4,
    ),
    (
        "2026-12-28 08:05", 13.5, 764.80, 392.10, 770.0, 398.0, "utun4", "SFO", "cloudflare",
        3.1, 0.0, 44.5, 61.0, "B", 59.0, 84.0, 7.9, 11.4, 2.1, 3.9, 4.8,
        "Likely upstream — ISP/modem lag; router stayed fast (+3 ms)",
        "", 8, 6,
    ),
    (
        "2026-12-28 19:07", 12.1, 886.40, 448.60, 892.0, 452.0, "", "SJC", "cloudflare",
        1.6, 0.0, 21.4, 29.0, "A", 29.0, 41.0, 3.2, 4.8, 2.0, 2.9, 3.4,
        "Clean — neither your router nor ISP added lag under load",
        "After router firmware update", 8, 6,
    ),
    (
        "2026-12-28 22:18", 11.2, 924.10, 472.80, 930.0, 478.0, "", "SJC", "cloudflare",
        1.1, 0.0, 14.4, 15.2, "A+", 17.8, 19.6, 1.3, 1.6, 1.9, 2.4, 2.7,
        "Clean — neither your router nor ISP added lag under load",
        "Wired Cat6a gigabit check", 8, 6,
    ),
]


def main() -> int:
    db = Path(sys.argv[1] if len(sys.argv) > 1 else "assets/demo.db")
    if db.exists():
        db.unlink()
    db.parent.mkdir(parents=True, exist_ok=True)

    conn = sqlite3.connect(db)
    conn.execute(SCHEMA)
    conn.executemany(
        """
        INSERT INTO results (
            tested_at, ping_ms, download_mbps, upload_mbps,
            isp, location, ip, ip_v6, iface, vpn, down_mb, up_mb, edge, server,
            jitter_ms, packet_loss_pct, ping_min_ms, ping_max_ms, loss_source,
            down_latency_ms, up_latency_ms, bufferbloat_grade,
            down_lat_mean_ms, down_lat_p95_ms, down_lat_max_ms, down_lat_jitter_ms,
            up_lat_mean_ms, up_lat_p95_ms, up_lat_max_ms, up_lat_jitter_ms,
            gw_idle_ms, gw_down_ms, gw_up_ms, diagnosis, note,
            down_min_mbps, down_max_mbps, up_min_mbps, up_max_mbps,
            download_stream_count, upload_stream_count
        ) VALUES (
            ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?,
            ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?
        )
        """,
        [
            (
                tested_at, ping, down, up,
                ISP, LOCATION, IP_V4, IP_V6, IFACE, vpn, d_mb, u_mb, edge, server,
                jitter, loss, round(ping * 0.85, 1), round(ping * 1.35, 1), "udp",
                d_lat, u_lat, grade,
                round(d_lat * 1.08, 1), d_p95, round(d_p95 * 1.18, 1), d_jit,
                round(u_lat * 1.08, 1), u_p95, round(u_p95 * 1.16, 1), u_jit,
                gw_idle, gw_d, gw_u, diag, note,
                round(down * 0.93, 1), round(down * 1.05, 1),
                round(up * 0.91, 1), round(up * 1.06, 1),
                d_streams, u_streams,
            )
            for (
                tested_at, ping, down, up, d_mb, u_mb, vpn, edge, server,
                jitter, loss, d_lat, u_lat, grade, d_p95, u_p95, d_jit, u_jit,
                gw_idle, gw_d, gw_u, diag, note, d_streams, u_streams,
            ) in ROWS
        ],
    )
    conn.commit()
    conn.close()
    print(f"Seeded {len(ROWS)} v0.12.0 demo runs into {db}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
