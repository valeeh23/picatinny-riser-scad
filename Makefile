OPENSCAD ?= openscad
OUT      ?= build

# name:slots:lift
VARIANTS = riser-12slot-17mm:12:17 riser-8slot-17mm:8:17 riser-12slot-25mm:12:25 riser-6slot-12mm:6:12

.PHONY: all stl test clean

all: stl

stl:
	@mkdir -p $(OUT)
	@for v in $(VARIANTS); do \
	  n=$${v%%:*}; r=$${v#*:}; s=$${r%%:*}; l=$${r#*:}; \
	  echo "Building $$n"; \
	  $(OPENSCAD) -o $(OUT)/$$n.stl -D slots=$$s -D lift=$$l riser.scad 2>/dev/null || exit 1; \
	done

test: stl
	@for v in $(VARIANTS); do \
	  n=$${v%%:*}; r=$${v#*:}; s=$${r%%:*}; l=$${r#*:}; \
	  python3 tests/check_stl.py $(OUT)/$$n.stl $$s $$l || exit 1; \
	done
	@# the model must reject invalid parameters
	@if $(OPENSCAD) -o $(OUT)/bad.stl -D lift=5 riser.scad >/dev/null 2>&1; then \
	  echo "FAIL: lift=5 should be rejected"; exit 1; else echo "OK invalid lift rejected"; fi
	@echo "All tests passed"

clean:
	rm -rf $(OUT)
