#!/bin/bash

echo "Установка пентeст инструментов..."

# Обновление системы
apt-get update

# Установка необходимых пакетов
apt-get install -y nmap sqlmap hydra nikto dirb wfuzz \
    python3 python3-pip git curl wget

# Установка Python зависимостей
pip3 install flask flask-cors requests beautifulsoup4 scapy paramiko

# Скачивание дополнительных wordlist
wget https://github.com/danielmiessler/SecLists/archive/master.zip
unzip master.zip
mv SecLists-master wordlists

echo "Готово! Запустите: python3 server.py"