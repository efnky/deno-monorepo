FROM denoland/deno:2.1.4 AS builder
WORKDIR /app
COPY . .
RUN deno install --entrypoint services/api/main.ts

FROM denoland/deno:2.1.4
ENV DENO_DEPLOYMENT_ID=production
WORKDIR /app
COPY --from=builder /app ./
EXPOSE 8080
USER deno
CMD ["deno", "run", "--allow-net", "--allow-env", "--allow-read", "services/api/main.ts"]