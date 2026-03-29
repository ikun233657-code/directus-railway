FROM directus/directus:11.0.0

USER root
RUN mkdir -p /directus/uploads && chown -R node:node /directus/uploads
USER node

EXPOSE 8055

ENV NODE_TLS_REJECT_UNAUTHORIZED=0

CMD npx directus bootstrap && npx directus start