#!/bin/bash
amazon-linux-extras install postgresql11 -y
yum install -y postgresql-server
postgresql-setup initdb
systemctl start postgresql
systemctl enable postgresql
