#!/bin/bash

component=$1

dnf install ansible -y

cd /home/ec2-user
rm -rf ansible-roboshop-roles-tf
git clone https://github.com/pavan8106788349-art/ansible-roboshop-roles-tf.git

cd ansible-roboshop-roles-tf
ansible-playbook -i localhost, -c local \
  -e component=$component \
  -e env=dev \
  roboshop.yaml