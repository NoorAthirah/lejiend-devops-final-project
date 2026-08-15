output "instance_id" {
  description = "The ID of the created EC2 instance."
  value       = aws_instance.web.id
}

output "instance_public_ip" {
  description = "The public IP address of the EC2 instance."
  value       = aws_instance.web.public_ip
}

output "instance_public_dns" {
  description = "The public DNS name of the EC2 instance."
  value       = aws_instance.web.public_dns
}

output "instance_url" {
  description = "The browser URL for the instance when the instance is serving HTTP traffic."
  value       = "http://${aws_instance.web.public_ip}"
}

output "ssh_command" {
  description = "The SSH command to connect to the EC2 instance."
  value       = "ssh -i ~/.ssh/${var.key_name}.pem ec2-user@${aws_instance.web.public_ip}"
}

output "instance_details" {
  description = "Summary of the EC2 instance connection details."
  value = {
    instance_id     = aws_instance.web.id
    public_ip       = aws_instance.web.public_ip
    public_dns      = aws_instance.web.public_dns
    browser_url     = "http://${aws_instance.web.public_ip}"
    ssh_connection  = "ssh -i ~/.ssh/${var.key_name}.pem ec2-user@${aws_instance.web.public_ip}"
    instance_type   = aws_instance.web.instance_type
    availability_zone = aws_instance.web.availability_zone
  }
}
