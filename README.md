# AERANEC

A faster network driver for the EtherNEC and the NetUSBee on the Atari ST, STE, TT and Falcon. Drop it into
STinG in place of ENEC.STX and your card sends, receives and copes with a busy network better, with a test
that tells you in plain words whether your link is healthy.

**Highlights**

- **Faster:** it sends everything STinG has waiting at each poll, where ENEC.STX sends one packet; on a stock
  Falcon in the emulator TCP comes in at about 185-195 KB/s, and a real Falcon reached 240 KB/s to a
  Raspberry Pi on the same network.
- **Nothing lost while the Atari is busy:** on a TT or Falcon it empties the card 200 times a second into a
  16 KB queue of its own, so the card's small buffer doesn't overflow while a program is drawing or saving.
- **Uses the whole card:** a card with 16 KB of memory gets a receive buffer of nine full frames, not four.
- **A drop-in swap:** the same port, "EtherNet", and the same settings in STinG; going back is a rename.
- **Finds the classic fault:** NECDUPLX shows whether the card runs in full or half duplex and fixes it
  where the chip reads it, the card's own EEPROM, keeping a backup of it first.
- **A network test that needs nothing else:** `nettest.ttp WEB` downloads from the internet five times and
  says what it found: "the link is clean", or what to change.
- **Every Atari:** one 68000 driver for every ST, STE, TT and Falcon, in 8 KB.

## Getting started

Download `aeranec-x.y.zip` from **[Releases](https://github.com/whomper/AERANEC/releases/latest)**:

| File | What it is |
|---|---|
| `aeranec.stx` | the STinG driver for the card's RTL8019AS |
| `necduplx.ttp` | NECDUPLX: shows and sets the card's duplex |
| `nettest.ttp` | NETTEST: measures the network through STinG |
| `readme.txt` | installing, the duplex fix and the test, step by step |
| `aeranec.txt` | the driver in detail: its settings, counts, measurements and history |

1. In the STING folder (usually `C:\STING`), rename `ENEC.STX` to `ENEC.STY`, so STinG no longer loads it.
2. Copy `aeranec.stx` into the STING folder and reboot. Your address and settings stay as they were.
3. Run `nettest.ttp` and type `WEB` when the desktop asks for parameters. If it reports a duplex mismatch,
   `readme.txt` says how NECDUPLX fixes it.

**Which Receive Window** (STinG's setting): NETTEST.LOG says how much your card holds ("the card's receive ring").
A 16 KB card (9 full frames): 5840. An 8 KB card (4 full frames): 4380 on a TT or Falcon, where 5840 loses frames
whenever other network traffic comes with them; 4380 or 2920 on an ST or STE. Where a NETTEST run's line shows
missed frames or overruns, take one step down.

**Needs:** an EtherNEC or a NetUSBee on the cartridge port, and STinG 1.26.

## How it fits in

AERANEC is a STinG port driver: STinG loads it at boot and every network program on the Atari, the AERA
programs among them, talks through it. It speaks only to the card on the cartridge port; nothing else is
installed.

## Building

```sh
sudo apt install gcc-m68k-linux-gnu python3 zip
make            # binary/aeranec.stx, necduplx.ttp, nettest.ttp
make dist       # dist/aeranec-x.y.zip, as on the Releases page
```

A release: raise the version in the driver (in AERA-Atari) and in `VERSION`, sync, push, then
**Actions > Release > Run workflow** on `main` with the notes.

## Source

```
common/net/enec/     the driver (aeranec.S), NECDUPLX (necduplx.c), the rigs and the card's model for Hatari
common/tests/netbench/  NETTEST (stnettest.c) and netbench.py
common/              the rest of the AERA family's shared code, a copy of AERA-Atari's (tools/sync-common.sh)
```

The source is AERA-Atari's: change it there and bring it here with `tools/sync-common.sh`.

## Tests

The rigs run the driver under real STinG 1.26 in Hatari with a model of the card, on an ST and a stock Falcon,
against a real network stack (`common/net/enec/test/run.py`, `necrig.py`, `common/tests/netbench/webrig.py`);
they need real TOS images and root, so they run on the build machine, not in CI.

## Licence

AERANEC is free software under the GNU General Public License, version 2 or (at your option) any later
version, WITHOUT ANY WARRANTY; see [COPYING](COPYING). Copyright (C) 2026 AERA | Erez Yaary.

The AERA name and logos are not covered by the GPL (see
[AERA-Atari](https://github.com/whomper/AERA-Atari#licence)).

---

Part of **AERA** for Atari: [ECal](https://github.com/whomper/ECal) · [EContact](https://github.com/whomper/EContact) · [EMail](https://github.com/whomper/EMail) · [EFTP](https://github.com/whomper/EFTP) · [EHypView](https://github.com/whomper/EHypView) · [ClaudeST](https://github.com/whomper/ClaudeST) · [EWeb](https://github.com/whomper/EWeb) · [EUpdate](https://github.com/whomper/EUpdate) · [EPDF](https://github.com/whomper/EPDF) · [EPlay](https://github.com/whomper/EPlay) · [EVideo](https://github.com/whomper/EVideo) · [EBackup](https://github.com/whomper/EBackup) · [AERANEC](https://github.com/whomper/AERANEC) · 8-bit: [EDOS](https://github.com/whomper/EDOS) · [EFTP_XL](https://github.com/whomper/EFTP_XL) · Gateway: [AERA-Gateway](https://github.com/whomper/AERA-Gateway)
