# AWS CloudWatch Monitoring Architecture — Day 11

## Objective

Implement centralized monitoring and logging for the Enterprise AWS DevOps Platform.

## Architecture

The Flask application runs inside a Docker container on Amazon EC2.

The Amazon CloudWatch Agent collects host-level metrics and application container logs.

CloudWatch Metrics stores CPU, memory, and disk measurements.

CloudWatch Logs stores application and system log events.

CloudWatch Alarms evaluate CPU utilization against a configured threshold.

## Components

| Component | Purpose |
|---|---|
| Amazon EC2 | Hosts the application |
| Docker | Runs the Flask container |
| CloudWatch Agent | Collects metrics and logs |
| CloudWatch Metrics | Stores performance measurements |
| CloudWatch Logs | Centralizes log events |
| CloudWatch Alarm | Detects sustained high CPU utilization |
| IAM | Grants the agent permission to publish telemetry |

## IAM Permissions

The existing EC2 IAM role receives the AWS managed policy:

`CloudWatchAgentServerPolicy`

The existing Systems Manager policy attachment must remain in place.

## Metrics Namespace

`RemoteDevOps/EC2`

Configured measurements:
- CPU usage
- Memory used percentage
- Disk used percentage

Collection interval: 60 seconds.

## Log Groups

- `/remote-devops-flagship/application`
- `/remote-devops-flagship/system`

Retention period: 7 days.

## Alarm Configuration

Alarm name: `remote-devops-flagship-dev-high-cpu`

Metric: `CPUUtilization`

Namespace: `AWS/EC2`

Threshold: Average CPU greater than 80%.

Evaluation: Two consecutive five-minute periods.

The demonstration alarm does not have an SNS notification action.


## Cost Management

- Use a 60-second collection interval.
- Retain logs for seven days.
- Remove temporary alarms after validation if they are not needed.
- Destroy temporary EC2 compute resources when the environment is not in use.
- Preserve the Terraform S3 backend and remote state.

## Known Limitations

- CloudWatch custom metrics and log ingestion/storage may incur charges.
- Application log collection assumes Docker's `json-file` logging driver.
- A CPU alarm without SNS actions does not send external notifications.
- Metrics may take several minutes to appear after the agent starts.

## Completion Criteria

- [ ] IAM policy attached.
- [ ] CloudWatch log groups created.
- [ ] CloudWatch Agent installed and running.
- [ ] CPU, memory, and disk metrics verified.
- [ ] Application logs verified.
- [ ] CPU alarm created and inspected.
- [ ] Cost cleanup performed.
- [ ] Documentation committed and pushed.