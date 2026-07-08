#!/bin/bash
mkdir -p /logs/verifier
pytest /tests/test_outputs.py -rA
if [ $? -eq 0 ]; then
  echo 1 > /logs/verifier/reward.txt
  echo '{"results": {"tool": {"name": "pytest"}, "summary": {"tests": 1, "passed": 1, "failed": 0}}}' > /logs/verifier/ctrf.json
else
  echo 0 > /logs/verifier/reward.txt
  echo '{"results": {"tool": {"name": "pytest"}, "summary": {"tests": 1, "passed": 0, "failed": 1}}}' > /logs/verifier/ctrf.json
fi
