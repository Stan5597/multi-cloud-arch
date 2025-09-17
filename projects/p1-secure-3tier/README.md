# P1: Secure Three-Tier on AWS

**Weeks:** 3–6

## Scope
Build a secure three-tier app: VPC (public/private), ALB, ASG/EC2 app tier, RDS (encrypted), S3 for logs, KMS, IAM least privilege.

## Acceptance
- ALB HTTPS passes health checks
- App can reach RDS from private subnets
- All buckets encrypted; no public access
- CloudWatch alarms for 4xx/5xx and CPU

## Screenshots (add paths)
- VPC subnets/route tables
- Security groups
- KMS keys
- ALB listeners / target groups
- CloudWatch dashboards

## Notes
Document blockers → fixes and link commits.

