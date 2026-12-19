# 1. Parte de uma imagem que já tem o Node 22 instalado.
#    "bookworm-slim" = Debian enxuto. Evitamos "alpine" porque o
#    TensorFlow.js (tfjs-node) usa um binário em C++ que precisa do Debian.
FROM node:22-bookworm-slim

# 2. Cria e entra na pasta /app dentro do container
WORKDIR /app

# 3. Copia só a lista de dependências primeiro
#    (assim o Docker reaproveita o cache se só o código mudar)
COPY package*.json ./

# 4. Instala as dependências DENTRO do container (binário para Linux)
RUN npm install

# 5. Copia o resto do código
COPY . .

# 6. Comando executado quando o container inicia
CMD ["node", "index.js"]
