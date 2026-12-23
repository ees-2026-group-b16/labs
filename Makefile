LAB ?=
LAB_NAME := lab_$(LAB)
REPORT_DIR := $(CURDIR)/$(LAB_NAME)/report
OUT_DIR := $(CURDIR)/out
LATEX_IMAGE ?= texlive/texlive:latest-full

.PHONY: pdf watch dpdf dwatch check-lab

pdf: check-lab
	@mkdir -p '$(OUT_DIR)'
	cd '$(REPORT_DIR)' && ../../build.sh

watch: check-lab
	@mkdir -p '$(OUT_DIR)'
	cd '$(REPORT_DIR)' && ../../watch.sh

dpdf: check-lab
	@mkdir -p '$(OUT_DIR)'
	docker run --rm \
		--name 'ees-labs-$(LAB_NAME)-dpdf' \
		--user "$$(id -u):$$(id -g)" \
		-e HOME=/tmp \
		-v '$(CURDIR)':/repo \
		-w '/repo/$(LAB_NAME)/report' \
		'$(LATEX_IMAGE)' \
		/repo/build.sh

dwatch: check-lab
	@mkdir -p '$(OUT_DIR)'
	docker run --rm --init -i \
		--name 'ees-labs-$(LAB_NAME)-watch' \
		--user "$$(id -u):$$(id -g)" \
		-e HOME=/tmp \
		-v '$(CURDIR)':/repo \
		-w '/repo/$(LAB_NAME)/report' \
		'$(LATEX_IMAGE)' \
		/repo/watch.sh

check-lab:
	@printf '%s' '$(LAB)' | grep -qE '^[0-9]+$$' || { echo 'LAB is required, e.g. `make pdf LAB=03`' >&2; exit 1; }
	@test -f '$(REPORT_DIR)/main.tex' || { echo 'No report found at $(REPORT_DIR)' >&2; exit 1; }
