# Stage 1: Build React App
FROM node:22-alpine AS builder
WORKDIR /app
COPY package*.json ./
RUN npm ci
COPY . .
RUN npm run build

# Stage 2: Serve with Nginx
FROM nginx:alpine
# Copy hasil build dari stage 1 ke folder default Nginx
COPY --from=builder /app/dist /usr/share/nginx/html
# Note: Jika React Anda output-nya folder 'build' bukan 'dist', ubah /app/dist menjadi /app/build

EXPOSE 80
CMD ["nginx", "-g", "daemon off;"]
