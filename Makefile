# SPDX-License-Identifier: GPL-2.0-or-later
# Copyright (C) 2026 AERA | Erez Yaary
# AERANEC: the STinG driver for the EtherNEC and the NetUSBee, with NECDUPLX
# and NETTEST. The sources are AERA-Atari's, in common/ (tools/sync-common.sh):
#   make         binary/aeranec.stx, necduplx.ttp, nettest.ttp
#   make check   the driver's version in its source against VERSION
#   make dist    dist/aeranec-x.y.zip, as on the Releases page
# The rigs need real STinG and TOS and Hatari with the card's model, so they
# run on the build machine: see README.md, Tests.
V   := $(shell cat VERSION)
E   := common/net/enec
N   := common/tests/netbench

all: check
	$(MAKE) -C $(E) all necduplx
	$(MAKE) -C $(N) build/NETTEST4.TTP
	mkdir -p binary
	cp $(E)/build/AERANEC.STX binary/aeranec.stx
	cp $(E)/build/NECDUPLX.TTP binary/necduplx.ttp
	cp $(N)/build/NETTEST4.TTP binary/nettest.ttp

# the driver gives STinG its version as "01.07": VERSION says 1.07
check:
	@s=$$(sed -n 's/^s_version:[[:space:]]*\.asciz[[:space:]]*"\(.*\)"/\1/p' $(E)/aeranec.S); \
	 v=$$(echo "$$s" | sed 's/^0//'); \
	 if [ "$$v" != "$(V)" ]; then echo "aeranec.S says $$s, VERSION $(V)"; exit 1; fi

dist: all
	mkdir -p dist/pkg
	cp binary/aeranec.stx binary/necduplx.ttp binary/nettest.ttp dist/pkg/
	cp $(E)/package.txt dist/pkg/readme.txt
	cp $(E)/readme.txt dist/pkg/aeranec.txt
	cd dist/pkg && zip -9 -q ../aeranec-$(V).zip aeranec.stx necduplx.ttp nettest.ttp readme.txt aeranec.txt
	@unzip -l dist/aeranec-$(V).zip

clean:
	rm -rf binary dist common/net/enec/build common/tests/netbench/build

.PHONY: all check dist clean
