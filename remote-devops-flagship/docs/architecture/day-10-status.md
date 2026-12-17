# Day 10 — DevSecOps Status

## Objective

Add automated code quality and security checks to the flagship project.

## Implementation Checklist

- [ ] SonarQube Cloud project imported.
- [ ] SonarQube token created.
- [ ] `SONAR_TOKEN` configured in GitHub Secrets.
- [ ] `sonar-project.properties` created.
- [ ] Security workflow created at repository-root `.github/workflows/security-scan.yml`.
- [ ] SonarQube analysis executed.
- [ ] Quality Gate result reviewed.
- [ ] Trivy filesystem scan executed.
- [ ] Docker image built successfully.
- [ ] Trivy image scan executed.
- [ ] Findings reviewed and documented.
- [ ] Day 10 documentation committed and pushed.


## Known Issues

* **Issue:** Trivy blocked the DevSecOps pipeline (`exit-code: "1"`) after detecting 11 `HIGH` Debian OS vulnerabilities and 1 `HIGH` Python vulnerability (`CVE-2025-47273` in `setuptools 70.3.0`) inside `python:3.12-slim`.
* **Root Cause:** The upstream base image lacked recent Debian security patches and bundled `setuptools 70.3.0` in its base layers/SBOM metadata.
* **Resolution:**
  * Added `apt-get update && apt-get upgrade -y --no-install-recommends` in the Dockerfile `runtime` stage, eliminating all 11 OS vulnerabilities.
  * Passed `--sbom=false --provenance=false` to `docker build` to prevent stale base-image SBOM attestations.
  * Performed exploitability triage for `CVE-2025-47273` (`setuptools.package_index` is never invoked at runtime by Flask/Gunicorn) and documented a time-bound suppression (`CVE-2025-47273 exp:2027-03-01`) in `.trivyignore`.

## Next Stage

Day 11 — AWS CloudWatch Monitoring, Logs, Metrics and Alarms.