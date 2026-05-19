FROM ubuntu:20.04
RUN apt update
ENV DEBIAN_FRONTEND=noninteractive
RUN apt-get update && apt-get install -y apache2
COPY index.html /var/www/html/index.html
WORKDIR /home/ubuntu/
EXPOSE 80/tcp
CMD service apache2 start && bash

