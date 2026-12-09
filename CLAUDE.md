# Notes for working on AERANEC

AERANEC is the AERA family's STinG driver for the EtherNEC and the NetUSBee (RTL8019AS), released here
with NECDUPLX and NETTEST as `aeranec-x.y.zip`.

- **The source is AERA-Atari's** (`common/net/enec`, `common/tests/netbench`): change it there and bring it
  here with `tools/sync-common.sh`. Nothing under `common/` is edited in this repository.
- **Versions:** `VERSION` is the driver's own version (`s_version` in `aeranec.S`, "01.07" is 1.07);
  `make check` holds them together. Never reuse a number.
- **Only formal releases leave the build machine:** Actions > Release > Run workflow on `main`, with the
  notes. A fault found in a release is fixed forward by the next number.
- **Before a release:** the rigs on the build machine (`common/net/enec/test/run.py` under real STinG 1.26
  and TOS, `necrig.py`, `common/tests/netbench/webrig.py`), then the hub's go.
- **The name** reads "AERA | Erez Yaary" wherever it is given: copyright lines
  (`Copyright (C) 2026 AERA | Erez Yaary`), the docs, and as the author of every commit:
  `git commit --author="AERA | Erez Yaary <yaary@me.com>"`, with Claude as the signing committer.
- **Never commit:** real addresses from the owner's network (use `192.168.1.x`, `PI_IP`, `ATARI_IP`),
  TOS images, STinG's release files, anything the owner provides (his logs, NETTEST.LOG, his figures
  beyond what the docs already carry), built programs (`binary/`, `dist/`).
- British English.
