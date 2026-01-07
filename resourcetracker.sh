#!/bin/bash

##############################
# date:06/1/2026
# author: Shreesha K V
# this scrit is used to track AWS resources usage
##############################
set -x
# listing all the s3 buckets in aws
aws s3 ls

# listing all the instances created in aws
aws ec2 describe-instances --query 'Reservations[*].Instances[*].InstanceId' --output table

# list aws lambda-functions
aws lambda list-functions

# list aws iam users
aws iam list-users