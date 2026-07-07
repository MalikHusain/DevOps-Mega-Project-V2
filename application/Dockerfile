FROM node:18-alpine

WORKDIR /app

# Non-root user setup for security
RUN addgroup -S appgroup && adduser -S appuser -G appgroup

COPY src/package*.json ./

RUN npm install --production

COPY src/ ./

RUN chown -R appuser:appgroup /app

USER appuser

EXPOSE 3000

CMD ["npm", "start"]
