cat > bootstrap.sh <<'EOF'
#!/bin/bash
set -e

component=$1
environment=$2
app_version=$3

dnf install -y ansible git

cd /home/ec2-user

if [ -d ansible-roboshop-roles-tf/.git ]; then
    cd ansible-roboshop-roles-tf
    git pull --ff-only
else
    git clone https://github.com/pavan8106788349-art/ansible-roboshop-roles-tf.git
    cd ansible-roboshop-roles-tf
fi

ansible-playbook \
    -e component="$component" \
    -e env="$environment" \
    -e app_version="$app_version" \
    roboshop.yaml
EOF
