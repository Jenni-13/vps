# Etapa de construcción para el frontend
FROM node:18 AS build
WORKDIR /app
COPY client ./client
WORKDIR /app/client
RUN npm install && npm run build

# Etapa para el backend
FROM node:18
WORKDIR /app
COPY server ./server
COPY --from=build /app/client/build ./server/public
WORKDIR /app/server
RUN npm install
EXPOSE 3001
CMD ["npm", "start"]
