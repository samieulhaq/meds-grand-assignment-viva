
.PHONY: all test report clean setup help

all: test report
	@echo "All tasks completed successfully."
test:
	@echo "Running tests..."
	@./scripts/analyze.sh "pass"
report:
	@echo "Generating report..."
	@./scripts/generate_report.sh
clean:
	@echo "Cleaning up..."
	@rm -f report.txt
setup:
	@echo "Setting up environment..."	

help:
	@echo "Usage: make [target]"
	@echo "Targets:"
	@echo "  all      - Run tests and generate report"
	@echo "  test     - Run tests"
	@echo "  report   - Generate report"
	@echo "  clean    - Clean up generated files"	
	@echo "  setup    - Set up environment"
	@echo "  help     - Show this help message"