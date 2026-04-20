#!/bin/bash

# Nome do arquivo que você quer postar (ex: index.html ou README.md)
FILE="index.html"

# 1. Verifica se o arquivo existe
if [ ! -f "$FILE" ]; then
    echo "❌ Erro: O arquivo $FILE não foi encontrado nesta pasta."
    exit 1
fi

# 2. Adiciona o arquivo ao stage
git add "$FILE"

# 3. Solicita uma mensagem de commit (ou usa uma padrão)
echo "Digite a mensagem do commit (ou aperte Enter para 'Update waydroid guide'):"
read MESSAGE

if [ -z "$MESSAGE" ]; then
    MESSAGE="Update waydroid guide"
fi

# 4. Faz o commit
git commit -m "$MESSAGE"

# 5. Envia para o GitHub (mude 'main' se sua branch for 'master')
echo "🚀 Enviando para o GitHub..."
git push origin main

if [ $? -eq 0 ]; then
    echo "✅ Postado com sucesso!"
else
    echo "❌ Erro ao tentar enviar. Verifique sua conexão ou permissões."
fi
