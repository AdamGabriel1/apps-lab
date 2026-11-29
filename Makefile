.PHONY: check

check:
	bash -n scripts/monitor.sh
	scripts/monitor.sh -d 3 -i 1 -o /tmp/apps-lab-check
	test -s /tmp/apps-lab-check/metricas.csv
	head -1 /tmp/apps-lab-check/metricas.csv | grep -q '^timestamp,cpu_pct'
	rm -rf /tmp/apps-lab-check
	@echo "check ok"
