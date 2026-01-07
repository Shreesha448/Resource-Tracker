#!/bin/bash

##############################
# date:06/1/2026
# author: Shreesha K V
# this script is used to track AWS resources usage
##############################

set -x

LOG_FILE=/home/ubuntu/aws_resource_tracker.log

{
  echo "===== AWS RESOURCE REPORT: $(date) ====="

  aws s3 ls

  aws ec2 describe-instances \
    --query 'Reservations[*].Instances[*].InstanceId' \
    --output table

  aws lambda list-functions

  aws iam list-users

  echo "===== END REPORT ====="
  echo
} >> "$LOG_FILE" 2>&1
