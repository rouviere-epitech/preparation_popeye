FROM debian:bookworm-slim

RUN apt-get update && apt-get install -y nodejs npm

COPY appli/ .

RUN npm install

EXPOSE 3000

CMD ["node", "app.js"]