# Ansible Cheat Sheet

Quick reference guide for Ansible commands used in the workshop (Modules 5-8).

## Installation

```bash
# Install via package manager (Ubuntu/Debian)
sudo apt update
sudo apt install ansible

# Install via package manager (RHEL/CentOS)
sudo yum install ansible

# Install via pip (all platforms)
pip install ansible

# Install via Homebrew (macOS)
brew install ansible

# Verify installation
ansible --version
```

## Configuration

```bash
# Default config locations (checked in order):
# 1. ANSIBLE_CONFIG environment variable
# 2. ./ansible.cfg (in current directory)
# 3. ~/.ansible.cfg (in home directory)
# 4. /etc/ansible/ansible.cfg

# View current config
ansible-config view

# List all config settings
ansible-config list

# Dump current settings
ansible-config dump
```

## Inventory

### Inventory File Formats

**INI Format (hosts.ini):**
```ini
# Ungrouped hosts
server1.example.com
192.168.1.10

# Grouped hosts
[webservers]
web1.example.com
web2.example.com

[databases]
db1.example.com
db2.example.com

# Group of groups
[production:children]
webservers
databases

# Variables for a group
[webservers:vars]
http_port=80
ansible_user=ubuntu
```

**YAML Format (hosts.yaml):**
```yaml
all:
  children:
    webservers:
      hosts:
        web1.example.com:
        web2.example.com:
      vars:
        http_port: 80
    databases:
      hosts:
        db1.example.com:
        db2.example.com:
    production:
      children:
        webservers:
        databases:
```

### Inventory Commands

```bash
# List all hosts
ansible all --list-hosts

# List hosts in group
ansible webservers --list-hosts

# List inventory with variables
ansible-inventory --list

# Graph inventory structure
ansible-inventory --graph

# Specify custom inventory file
ansible all -i inventory/hosts.ini --list-hosts
```

## Ad-Hoc Commands

```bash
# Ping all hosts
ansible all -m ping

# Ping specific group
ansible webservers -m ping

# Run shell command
ansible all -m shell -a "uptime"

# Copy file
ansible all -m copy -a "src=/path/to/file dest=/path/on/remote"

# Install package (apt)
ansible all -m apt -a "name=nginx state=present" --become

# Install package (yum)
ansible all -m yum -a "name=httpd state=present" --become

# Start service
ansible all -m service -a "name=nginx state=started" --become

# Gather facts
ansible all -m setup

# Get specific fact
ansible all -m setup -a "filter=ansible_distribution*"

# Create user
ansible all -m user -a "name=john state=present" --become

# Create directory
ansible all -m file -a "path=/tmp/mydir state=directory mode=0755"

# Execute with sudo
ansible all -m shell -a "whoami" --become

# Use specific user
ansible all -m ping -u ubuntu

# Use SSH key
ansible all -m ping --private-key=~/.ssh/id_rsa
```

## Playbooks

### Basic Playbook Structure

```yaml
---
# playbook.yaml
- name: Configure web servers
  hosts: webservers
  become: yes
  vars:
    http_port: 80

  tasks:
    - name: Install nginx
      apt:
        name: nginx
        state: present

    - name: Start nginx
      service:
        name: nginx
        state: started
        enabled: yes
```

### Running Playbooks

```bash
# Run playbook
ansible-playbook playbook.yaml

# Run with custom inventory
ansible-playbook -i inventory/hosts.ini playbook.yaml

# Run with verbose output
ansible-playbook playbook.yaml -v
ansible-playbook playbook.yaml -vv    # More verbose
ansible-playbook playbook.yaml -vvv   # Very verbose

# Dry run (check mode)
ansible-playbook playbook.yaml --check

# Show diff
ansible-playbook playbook.yaml --diff

# Start at specific task
ansible-playbook playbook.yaml --start-at-task="Install nginx"

# Run specific tags
ansible-playbook playbook.yaml --tags "install,config"

# Skip tags
ansible-playbook playbook.yaml --skip-tags "testing"

# Limit to specific hosts
ansible-playbook playbook.yaml --limit webservers

# Prompt for variables
ansible-playbook playbook.yaml --extra-vars "version=1.0"

# Syntax check
ansible-playbook playbook.yaml --syntax-check

# List tasks
ansible-playbook playbook.yaml --list-tasks

# List tags
ansible-playbook playbook.yaml --list-tags

# Step through playbook
ansible-playbook playbook.yaml --step
```

## Common Modules

### File Operations

```yaml
# Copy file
- name: Copy configuration file
  copy:
    src: /path/to/local/file
    dest: /path/to/remote/file
    owner: root
    group: root
    mode: '0644'

# Template file (with variables)
- name: Deploy configuration from template
  template:
    src: nginx.conf.j2
    dest: /etc/nginx/nginx.conf

# Create directory
- name: Create directory
  file:
    path: /opt/myapp
    state: directory
    mode: '0755'

# Create symlink
- name: Create symlink
  file:
    src: /path/to/source
    dest: /path/to/link
    state: link

# Delete file
- name: Remove file
  file:
    path: /path/to/file
    state: absent

# Download file
- name: Download file
  get_url:
    url: https://example.com/file.tar.gz
    dest: /tmp/file.tar.gz

# Unarchive
- name: Extract archive
  unarchive:
    src: /tmp/file.tar.gz
    dest: /opt/
    remote_src: yes
```

### Package Management

```yaml
# Install package (apt - Ubuntu/Debian)
- name: Install nginx
  apt:
    name: nginx
    state: present
    update_cache: yes

# Install package (yum - RHEL/CentOS)
- name: Install httpd
  yum:
    name: httpd
    state: present

# Install multiple packages
- name: Install packages
  apt:
    name:
      - nginx
      - git
      - curl
    state: present

# Remove package
- name: Remove package
  apt:
    name: apache2
    state: absent

# Upgrade all packages
- name: Upgrade all packages
  apt:
    upgrade: dist
    update_cache: yes
```

### Service Management

```yaml
# Start service
- name: Start nginx
  service:
    name: nginx
    state: started

# Stop service
- name: Stop nginx
  service:
    name: nginx
    state: stopped

# Restart service
- name: Restart nginx
  service:
    name: nginx
    state: restarted

# Enable service at boot
- name: Enable nginx
  service:
    name: nginx
    enabled: yes

# Reload service
- name: Reload nginx
  service:
    name: nginx
    state: reloaded
```

### User Management

```yaml
# Create user
- name: Create user
  user:
    name: john
    state: present
    groups: sudo
    shell: /bin/bash
    createhome: yes

# Remove user
- name: Remove user
  user:
    name: john
    state: absent
    remove: yes

# Add SSH key
- name: Add SSH key
  authorized_key:
    user: john
    state: present
    key: "{{ lookup('file', '~/.ssh/id_rsa.pub') }}"
```

### Shell Commands

```yaml
# Run shell command
- name: Run command
  shell: |
    echo "Hello World"
    date > /tmp/date.txt

# Run command (simpler, no shell features)
- name: Run simple command
  command: /usr/bin/uptime

# Execute script
- name: Run script
  script: /path/to/local/script.sh

# Check if command succeeded
- name: Check nginx config
  command: nginx -t
  register: result
  failed_when: result.rc != 0
```

## Variables

### Defining Variables

```yaml
# In playbook
- hosts: webservers
  vars:
    http_port: 80
    server_name: example.com

# From file
- hosts: webservers
  vars_files:
    - vars/main.yml

# Command line
ansible-playbook playbook.yaml -e "version=1.0"
ansible-playbook playbook.yaml -e "@vars.yaml"

# In inventory
[webservers]
web1.example.com http_port=80

# In group_vars/webservers.yml
http_port: 80
server_name: example.com

# In host_vars/web1.example.com.yml
ansible_host: 192.168.1.10
ansible_user: ubuntu
```

### Using Variables

```yaml
# In tasks
- name: Install package
  apt:
    name: "{{ package_name }}"
    state: present

# In templates (Jinja2)
server_name {{ server_name }};
listen {{ http_port }};

# Conditional
- name: Install nginx
  apt:
    name: nginx
  when: ansible_distribution == "Ubuntu"

# Loop
- name: Install packages
  apt:
    name: "{{ item }}"
  loop:
    - nginx
    - git
    - curl
```

## Handlers

```yaml
# Define handler
handlers:
  - name: restart nginx
    service:
      name: nginx
      state: restarted

# Notify handler
tasks:
  - name: Update nginx config
    template:
      src: nginx.conf.j2
      dest: /etc/nginx/nginx.conf
    notify: restart nginx
```

## Roles

### Role Structure

```
roles/
  webserver/
    tasks/
      main.yml
    handlers/
      main.yml
    templates/
      nginx.conf.j2
    files/
      index.html
    vars/
      main.yml
    defaults/
      main.yml
    meta/
      main.yml
```

### Using Roles

```yaml
# In playbook
- hosts: webservers
  roles:
    - webserver
    - { role: database, db_name: mydb }

# With variables
- hosts: webservers
  roles:
    - role: webserver
      vars:
        http_port: 8080
```

### Creating Roles

```bash
# Initialize role structure
ansible-galaxy init webserver

# Install role from Galaxy
ansible-galaxy install geerlingguy.nginx

# Install from requirements file
ansible-galaxy install -r requirements.yml

# List installed roles
ansible-galaxy list
```

## Conditionals

```yaml
# When condition
- name: Install package
  apt:
    name: nginx
  when: ansible_distribution == "Ubuntu"

# Multiple conditions (AND)
- name: Task
  command: /bin/something
  when:
    - ansible_distribution == "Ubuntu"
    - ansible_distribution_version == "20.04"

# Multiple conditions (OR)
- name: Task
  command: /bin/something
  when: ansible_distribution == "Ubuntu" or ansible_distribution == "Debian"

# Based on variable
- name: Task
  command: /bin/something
  when: my_var is defined

# Based on command result
- name: Check if file exists
  stat:
    path: /etc/myfile
  register: file_stat

- name: Do something if file exists
  command: /bin/something
  when: file_stat.stat.exists
```

## Loops

```yaml
# Simple loop
- name: Install packages
  apt:
    name: "{{ item }}"
  loop:
    - nginx
    - git
    - curl

# Loop with dictionary
- name: Create users
  user:
    name: "{{ item.name }}"
    groups: "{{ item.groups }}"
  loop:
    - { name: 'john', groups: 'sudo' }
    - { name: 'jane', groups: 'users' }

# Loop with range
- name: Create directories
  file:
    path: "/tmp/dir{{ item }}"
    state: directory
  loop: "{{ range(1, 5) | list }}"

# Loop with register
- name: Run commands
  command: "echo {{ item }}"
  loop:
    - one
    - two
  register: result

- debug:
    var: result
```

## Ansible Vault

```bash
# Create encrypted file
ansible-vault create secret.yml

# Edit encrypted file
ansible-vault edit secret.yml

# Encrypt existing file
ansible-vault encrypt file.yml

# Decrypt file
ansible-vault decrypt file.yml

# View encrypted file
ansible-vault view secret.yml

# Change password
ansible-vault rekey secret.yml

# Run playbook with vault
ansible-playbook playbook.yml --ask-vault-pass

# Use vault password file
ansible-playbook playbook.yml --vault-password-file ~/.vault_pass

# Encrypt string
ansible-vault encrypt_string 'secret_password' --name 'db_password'
```

## Tips & Best Practices

1. **Use roles** for reusability and organization
2. **Use ansible-vault** for sensitive data
3. **Use tags** to run specific parts of playbooks
4. **Use --check** to dry-run before applying
5. **Use --diff** to see what will change
6. **Use handlers** instead of always restarting services
7. **Use become** for privilege escalation
8. **Name all tasks** for better readability
9. **Use variables** instead of hardcoding values
10. **Test in development** before running in production

## Useful Environment Variables

```bash
# Disable host key checking (for testing)
export ANSIBLE_HOST_KEY_CHECKING=False

# Set inventory file
export ANSIBLE_INVENTORY=./hosts

# Set config file
export ANSIBLE_CONFIG=./ansible.cfg

# Set vault password file
export ANSIBLE_VAULT_PASSWORD_FILE=~/.vault_pass

# Increase verbosity
export ANSIBLE_VERBOSITY=3
```

## Debugging

```yaml
# Debug variable
- name: Print variable
  debug:
    var: my_variable

# Debug message
- name: Print message
  debug:
    msg: "The value is {{ my_variable }}"

# Debug all variables
- name: Print all variables
  debug:
    var: hostvars[inventory_hostname]

# Pause playbook
- name: Pause
  pause:
    prompt: "Press enter to continue"

# Assert condition
- name: Assert
  assert:
    that:
      - my_variable is defined
      - my_variable > 0
    fail_msg: "Variable must be defined and greater than 0"
```

## Resources

- [Ansible Documentation](https://docs.ansible.com/)
- [Ansible Galaxy](https://galaxy.ansible.com/)
- [Ansible Module Index](https://docs.ansible.com/ansible/latest/collections/index_module.html)
- [Ansible Best Practices](https://docs.ansible.com/ansible/latest/user_guide/playbooks_best_practices.html)
