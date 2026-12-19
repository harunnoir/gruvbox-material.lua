STYLUA ?= stylua
NVIM ?= nvim
LUA_PATHS := lua colors scripts tests

.PHONY: format check test compare

format:
	$(STYLUA) $(LUA_PATHS)

check:
	$(STYLUA) --check $(LUA_PATHS)

test:
	NVIM_LOG_FILE=/tmp/gruvbox-material-nvim-smoke.log $(NVIM) --clean --headless -u tests/minimal_init.lua \
		-c "luafile tests/smoke.lua" -c "qa!"

# Fidelity check: dump every highlight group from this port and from the
# original (a clone of sainnhe/gruvbox-material at $ORIG), then diff them.
# The port is dumped with style = "original", which must match exactly.
#   make compare ORIG=/path/to/gruvbox-material
compare:
	WHICH=port OUT=/tmp/gm-port.json GOPTS='{"style":"original"}' $(NVIM) --clean --headless -c "luafile scripts/dump.lua" -c "qa!"
	WHICH=orig OUT=/tmp/gm-orig.json $(NVIM) --clean --headless -c "luafile scripts/dump.lua" -c "qa!"
