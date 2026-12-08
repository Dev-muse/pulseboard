# --- Stage 1: Build static React bundle ---
FROM node:24-alpine AS builder
WORKDIR /app

COPY package.json package-lock.json* ./
RUN npm ci

COPY . .

ARG VITE_BUILD_SHA=dev
ARG VITE_APP_ENV=production
ENV VITE_BUILD_SHA=$VITE_BUILD_SHA
ENV VITE_APP_ENV=$VITE_APP_ENV

RUN npm run build

# --- Stage 2: Serve with lightweight Nginx ---
FROM nginx:1.27-alpine AS runtime

RUN rm -f /etc/nginx/conf.d/default.conf
COPY nginx.conf /etc/nginx/conf.d/default.conf
COPY --from=builder /app/dist /usr/share/nginx/html

RUN chown -R nginx:nginx /usr/share/nginx/html /var/cache/nginx /var/log/nginx /etc/nginx/conf.d \
    && touch /var/run/nginx.pid \
    && chown -R nginx:nginx /var/run/nginx.pid

USER nginx
EXPOSE 8080

CMD ["nginx", "-g", "daemon off;"]
