# IA 462 Lab 4 Supply-Chain Rationale

## About this repository

This lab was created on software supply-chain security. The repository demonstrates how dependency pinning, Docker image scanning, and pull request checks help catch vulnerable dependency changes before they reach main. 

## Week 8 controls in practice

| Slide title | How the control works in this lab |
| --- | --- |
| Pinning vs. Floating Dependencies (Slide. 9) | The project pins Flask to 3.1.3 and Werkzeug to 3.1.9. The lock file records exact versions for their dependencies, and the `Dockerfile` pins the Python base image by its SHA-256 digest. |
| GitHub Dependency Security Tools (Slide. 8) | GitHub’s dependency graph tracks the project’s packages. Dependabot runs weekly checks for Python, Docker, and workflow actions. |
| Dependency Confusion & Supply Chain Attacks (Slide. 10) | The Docker build uses `--require-hashes` to install packages from `requirements.lock`. Pip rejects any downloaded file whose hash isn’t listed in the lock. |
| Securing Dependencies in GitHub Actions (Slide. 11) | Full commit SHAs pin action revisions. The build and scan workflow can read repository contents. Dependency Review also has permission to post its findings on the PR. |
| Software Bill of Materials (SBOM) (Slide. 13) | The `sboms/` folder holds Syft’s image inventory as SPDX JSON, CycloneDX JSON, and a text table. GitHub’s dependency graph provides a separate SPDX export. |
| Integrating Dependency Scanning into CI/CD (p. 14) | `pip-audit` checks the Python requirements, while `trivy` scans the image. The image passes the scan after updates to OpenSSL and zstd and the removal of unused setuptools. |
| GitHub's Dependency Review Action (p. 15) | Dependency Review checks what a PR adds or changes in its dependency files. It fails on new high or critical vulnerabilities and blocks dependencies with `GPL-2.0` or `AGPL-3.0` licenses. |

## How to reproduce the vulnerable-PR demo

The demo starts on `test/introduce-vulnerable-dep`, a branch created from `main`. On that branch, Flask and Werkzeug are set to 2.0.0 in `requirements.txt`, and `requirements.lock` is regenerated. Both files are committed and pushed, then a pull request is opened against `main`. Dependency Review flags Flask 2.0.0 as high severity, and `pip-audit` reports 24 findings across both packages. The PR is closed without merging, and the pipeline on `main` stays green.
