#!/bin/bash
set -euo pipefail


LOG_FILE="${1:-}"
TOTAL=$(grep "SUMMARY:" "$LOG_FILE" | cut -d' ' -f2)
PASS=$(grep "TEST PASS:" "$LOG_FILE" | wc -l)
FAIL=$(grep "TEST FAIL:" "$LOG_FILE" | wc -l)
SKIP=$(grep "TEST SKIP:" "$LOG_FILE" | wc -l)


PASS_RATE=$((PASS * 100 / TOTAL))


echo "Total tests: $TOTAL"
echo "Passed: $PASS"
echo "Failed: $FAIL"
echo "Skipped: $SKIP"
echo "Pass rate: $PASS_RATE%"


FAILING_TESTS=$(grep "TEST FAIL:" "$LOG_FILE" | awk '{print $4}')
echo "Failed tests: $FAILING_TESTS"


TIMES=$(grep -E "TEST (PASS|FAIL):" "$LOG_FILE" | awk -F'[()]' '{print $2}' | sed '/^$/d')
echo "Execution times: $TIMES"
