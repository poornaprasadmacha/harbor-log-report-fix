import json
from pathlib import Path

def test_report_exists():
    assert Path("/app/out.json").exists(), "no out.json found"

def test_report_contents():
    # Load the agent's generated report
    with open("/app/out.json") as f:
        data = json.load(f)
        
    # Calculate the actual truth from the log file
    with open("/app/access.log") as f:
        expected_total = sum(1 for line in f if line.strip())
        
    # Verify the agent's data matches the truth
    assert data.get("total_requests") == expected_total, "total_requests count is incorrect"
    assert "unique_ips" in data, "unique_ips missing"
    assert "top_path" in data, "top_path missing"
