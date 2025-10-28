FROM --platform=i386 docker.io/i386/debian:bookworm-slim
ARG DEBIAN_FRONTEND=noninteractive

RUN useradd -m user && echo "user:password" | chpasswd
RUN echo 'root:password' | chpasswd
RUN apt-get update && apt-get -y upgrade

COPY ./386/kubectl /bin/kubectl
COPY ./golib/main /bin/main