# syntax=docker/dockerfile:1.4
FROM directus/directus:11.12.0

USER root
# Optional, only if you build extensions at runtime
RUN corepack enable \
  && corepack prepare pnpm@9.12.3 --activate \
  && chown -R node:node /directus

EXPOSE 8055
USER node

# First deploy: bootstrap then start. After first success, switch to only "start".
CMD ["sh", "-lc", "node /directus/cli.js bootstrap && node /directus/cli.js start"]
