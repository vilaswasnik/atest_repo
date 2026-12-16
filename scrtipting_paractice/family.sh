---
- name: OS family check and install apache2 or httpd 
  become: true
  hosts: localhost
  gather_facts: true 
 #   os_family: "{{ ansible_facts['os_family'] }}"
  tasks:
    - name: when os_family is debian install apache2
      ansible.builtin.apt:
        name: apache2
        state: present
      when: ansible_facts['os_family'] == "Debian"

    - name: when os-family is redhat install httpd
      ansible.bultin.apt:
        name: httpd
        state: present
      when: ansible_facts['os_family'] == "RedHat"  

