# --- OUTPUTS ---

# Output the endpoint you will paste into your DB client
output "rds_endpoint" {
  value       = aws_db_instance.mysql_db.endpoint
  description = "Connect your database client to this address"
}

# Output the SSM parameter path for reference
output "ssm_parameter_path" {
  value       = aws_ssm_parameter.rds_password.name
  description = "The AWS SSM parameter path where the password is stored"
}
