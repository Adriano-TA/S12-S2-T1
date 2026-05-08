# Usar una versión ligera de Node.js
FROM node:18-alpine

# Crear y definir el directorio de trabajo dentro del contenedor
WORKDIR /app

# Copiar los archivos de dependencias primero (para optimizar caché)
COPY package*.json ./

# Instalar las dependencias
RUN npm install

# Copiar el resto del código fuente (la carpeta src)
COPY src ./src

# Exponer el puerto que usa tu API
EXPOSE 3000

# Comando para iniciar la aplicación usando el script de tu package.json
CMD ["npm", "start"]