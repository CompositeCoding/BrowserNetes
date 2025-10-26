FROM --platform=i386 docker.io/i386/debian:bookworm
ARG DEBIAN_FRONTEND=noninteractive

RUN apt-get update && apt-get -y upgrade && apt-get -y install curl

RUN curl -LO https://storage.googleapis.com/kubernetes-release/release/`curl -s https://storage.googleapis.com/kubernetes-release/release/stable.txt`/bin/linux/386/kubectl
RUN chown -x ./kubectl
RUN mv ./kubectl /bin/kubectl

CMD [ "/bin/bash" ]
