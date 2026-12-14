# internal-developer-platform
This repository is setup to deploy an idp end to end

## working on remote branch


runing the terraform plan with detailed exit codeto confirm the exit code 
terraform plan -detailed-exitcode
# The exit code tells you what happened
echo $?
# 0 = no changes, 1 = error, 2 = changes pending

Combine it with -out to save the plan for later application:

terraform plan -detailed-exitcode -out=tfplan
EXIT_CODE=$?
```
case $EXIT_CODE in
  0)
    echo "No changes needed"
    ;;
  1)
    echo "Plan failed with errors"
    exit 1
    ;;
  2)
    echo "Changes detected - review required"
    ;;
esac
```