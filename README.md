
# aws
## listar free-tier
aws ec2 describe-instance-types \
  --filters Name=free-tier-eligible,Values=true \
  --query "InstanceTypes[].InstanceType" \
  --output table

aws ec2 describe-instance-types



# observe
export OBSERVE_CUSTOMER=197562595421
export OBSERVE_USER_EMAIL=fernando.soster@gmail.com
export OBSERVE_USER_PASSWORD=ds1AKIaKadKTaS4KSA5E:vp8SCQhDxy5j7SmOY4b7oQdlrixdZ289



#  observe_customer      = "197562595421"  # ID numérico do seu tenant Observe
#  observe_token_secret  = "ds1AKIaKadKTaS4KSA5E:vp8SCQhDxy5j7SmOY4b7oQdlrixdZ289"