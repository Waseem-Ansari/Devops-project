# DevSecOps Security Architecture — Day 10

## Objective

Integrate static code analysis and vulnerability scanning into the Enterprise AWS DevOps Platform.

## Tools

- SonarQube Cloud — static code analysis and quality gate.
- Trivy — source dependency and container image vulnerability scanning.
- GitHub Actions — automated security pipeline.

## Architecture

Developer pushes code to GitHub.

GitHub Actions starts the security workflow.

The SonarQube job analyzes the Flask application and evaluates the quality gate.

The Trivy job scans source files and dependencies, builds the Docker image, and scans the resulting image.

The pipeline fails when the configured security thresholds are breached.

## Security Controls

- SonarQube token stored in GitHub repository secrets.
- No credentials committed to source control.
- Trivy scans HIGH and CRITICAL vulnerabilities.
- Unfixed vulnerabilities are excluded from the blocking scan, but should still be reviewed.
- Security reports are retained as workflow artifacts for seven days.

## Workflow Location

`.github/workflows/security-scan-flagship.yml`

## Configuration

`remote-devops-flagship/sonar-project.properties`


## Known Limitations

- SonarQube Cloud requires an imported project and valid token.
- Trivy findings depend on the vulnerability database at scan time.
- A clean scan does not prove that an application is completely secure.
- Dependency and image findings should be reviewed and remediated.

## Completion Criteria

- [ ] SonarQube project configured.
- [ ] GitHub secret configured.
- [ ] SonarQube analysis completed.
- [ ] Quality Gate result reviewed.
- [ ] Trivy filesystem scan completed.
- [ ] Docker image built in GitHub Actions.
- [ ] Trivy image scan completed.
- [ ] Security reports reviewed.
- [ ] Documentation committed and pushed.