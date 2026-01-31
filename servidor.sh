#!/bin/bash

echo "🌐 Iniciando o provisionamento do servidor web..."

# 1. Atualizando o servidor
echo "🔄 Atualizando repositórios e pacotes..."
sudo apt-get update -y
sudo apt-get upgrade -y

# 2. Instalando o Apache e Unzip
echo "📦 Instalando Apache2 e Unzip..."
sudo apt-get install apache2 -y
sudo apt-get install unzip -y

# 3. Baixando a aplicação (Exemplo de repositório da DIO)
echo "📥 Baixando a aplicação do GitHub..."
cd /tmp
wget https://github.com/denilsonbonatti/linux-site-dio/archive/refs/heads/main.zip

# 4. Descompactando e movendo os arquivos
echo "📂 Descompactando arquivos e realizando deploy..."
unzip main.zip
cd linux-site-dio-main
sudo cp -R * /var/www/html/

echo "✅ Servidor provisionado com sucesso!"