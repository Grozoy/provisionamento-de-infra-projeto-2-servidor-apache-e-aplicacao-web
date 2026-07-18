#!/bin/bash

echo "Atualizando o Servidor"

apt update -y


echo "Aplicando Atualizações"

apt upgrade -y


echo "Instalando aplicação de Servidor Web"

apt install apache2 -y


echo "Instalando desenpacotador de arquivo Zip"

apt install unzip -y


echo "Configurando diretório tmp"

cd /tmp/
mkdir /tmp/aplicacao\ dio/
cd /tmp/'aplicacao dio'/


echo "Clonando aplicação web"

wget https://github.com/denilsonbonatti/linux-site-dio/archive/refs/heads/main.zip


echo "Desempacotando aplicação web Dio"

unzip main.zip


echo "Copiando arquivos para diretório apache"

# Diretório /var/www/html/
rm -r /var/www/html/*
cp -r /tmp/'aplicacao dio'/linux-site-dio-main/ /var/www/html/



