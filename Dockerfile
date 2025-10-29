# syntax=docker/dockerfile:1.4
FROM directus/directus:11.12.0

USER root
RUN corepack enable \
  && corepack prepare pnpm@9.12.3 --activate \
  && chown -R node:node /directus

EXPOSE 8055
USER node

# Use the bundled CLI, path safe across versions
CMD ["sh", "-lc", "directus bootstrap && directus start"]
