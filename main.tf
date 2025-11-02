module "network" {
  source = "./modules/network"
#  providers = { aws = aws }           # root provider padrão
}

module "workload" {
  source = "./modules/workload"
  providers = {
    aws       = aws                   # us-east-1
    aws.usw2  = aws.usw2              # us-west-2 (alias)
  }
}

#https://registry.terraform.io/modules/observeinc/collection/aws/latest

module "observe_collection" {
  source         = "observeinc/collection/aws"
  version        = "2.28.0"
  observe_customer = var.observe_customer
  observe_token    = var.observe_api_token
  subscribed_log_group_matches   = [".*"]
  subscribed_log_group_excludes  = ["/aws/elasticbeanstalk/my-app.*"]
  snapshot_exclude               = ["kms:Describe*"]
  cloudwatch_metrics_exclude_filters = ["AWS/KMS"]
  # to avoid ReservedConcurrentExecutions for function decreases account's UnreservedConcurrentExecution below its minimum value of [10].
  #https://docs.observeinc.com/en/latest/content/integrations/aws/aws-legacy.html#why-do-i-get-an-error-when-installing-an-aws-integration-related-to-reservedconcurrentexecutions
  lambda_reserved_concurrent_executions = -1
  
}

