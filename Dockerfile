# image ubuntu 24
FROM ubuntu:24.04

RUN echo "deb [arch=amd64 trusted=yes] https://nfd-nightly-apt.ndn.today/ubuntu noble main" \
 | tee /etc/apt/sources.list.d/nfd-nightly.list

RUN  apt-get update && apt install software-properties-common -y curl wget git nginx

RUN apt-get update && apt install nfd-all ndn6-tools ndn-tools -y

RUN mkdir -p /var/lib/ndn && \
    chown -R ndn:ndn /var/lib/ndn && \
    chmod 755 /var/lib/ndn

ENV HOME=/var/lib/ndn

COPY nginx/default.conf /etc/nginx/sites-available/default

WORKDIR /app


EXPOSE 80


