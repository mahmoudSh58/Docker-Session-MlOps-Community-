# 07. Docker Security with Trivy

[Trivy](https://trivy.dev/) is an open-source scanner for container images, filesystems, repositories, and more. This lesson scans the Flask image built in this folder.

## Learning objectives

- Install Trivy and scan an image locally.
- Read OS-package and Python dependency findings.
- Filter output by severity and use scanning as a build gate.

## Prerequisites

- Docker installed and running.
- A shell with internet access.
- Optional: Trivy installed using the platform instructions below.

## Project structure

```text
07-docker-security-trivy/
├── README.md
├── Dockerfile
├── app.py
└── requirements.txt
```

## Install Trivy

Use the current instructions at [aquasecurity.github.io/trivy](https://aquasecurity.github.io/trivy/latest/getting-started/installation/). Common options:

```bash
# macOS or Linux with Homebrew
brew install trivy
```

On Ubuntu, follow Trivy's official repository instructions rather than relying on an Ubuntu package that may be outdated. On Windows, use the Windows binary or run `winget install AquaSecurity.Trivy`, then open a new terminal.

Verify:

```bash
trivy --version
```

## Build and scan

```bash
docker build --tag docker-security-demo:latest .
trivy image docker-security-demo:latest
trivy image --severity HIGH,CRITICAL docker-security-demo:latest
trivy image --scanners vuln docker-security-demo:latest
```

The scan downloads a vulnerability database on first run. Do not treat a scanner's zero-result output as proof of absolute security; keep images patched and use multiple controls.

## Reading results

Rows normally contain a vulnerability ID such as `CVE-...`, the package name, installed version, fixed version (when available), and severity (`UNKNOWN`, `LOW`, `MEDIUM`, `HIGH`, or `CRITICAL`). Review direct and transitive application dependencies as well as OS packages.

For CI-style failure on high or critical findings:

```bash
trivy image --exit-code 1 --severity HIGH,CRITICAL docker-security-demo:latest
```

## Expected result

Trivy prints a table grouped by target and package type. Results vary as the base image and vulnerability database change.

## Common problems

- **Database download fails:** check proxy, DNS, and network access, then retry.
- **`trivy` not found:** install it and reopen the shell so PATH changes apply.
- **Different results on different days:** scanners and upstream base images update; record the date and image digest in CI.

## Cleanup

```bash
docker image rm docker-security-demo:latest
trivy clean --all
```

## Summary

Scan images before publishing, prioritize high and critical findings, rebuild regularly, and avoid shipping secrets in image layers.

## Next topic

You have completed the core roadmap. Revisit the [project README](../README.md) for suggested extensions.
