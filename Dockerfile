FROM ubuntu:20.04

CMD ["gradle"]

# Node.js 26 official binaries need glibc >= 2.28. Ubuntu 18.04 ships 2.27.
RUN set -x && \
    export DEBIAN_FRONTEND=noninteractive && \
    apt-get update && \
    apt-get install -y software-properties-common && \
    add-apt-repository -y ppa:cwchien/gradle && \
    apt-get update && \
    apt-get install -y openjdk-8-jdk && \
    apt-get install -y curl ca-certificates libatomic1 gradle && \
    apt-get install -y language-pack-ja && \
    update-locale LANG=ja_JP.UTF-8 LANGUAGE=”ja_JP:ja” && \
    curl -fsSL https://nodejs.org/dist/v26.15.0/node-v26.15.0-linux-x64.tar.gz -o /tmp/node.tar.gz && \
    echo "a531f5c08156828506cb0db029ef0ed4c4411482a2961763bcb1408ff2dbc0c0  /tmp/node.tar.gz" | sha256sum -c - && \
    tar -xzf /tmp/node.tar.gz -C /usr/local --strip-components=1 && \
    rm -f /tmp/node.tar.gz && \
    ln -sf /usr/local/bin/node /usr/bin/node && \
    ln -sf /usr/local/bin/npm /usr/bin/npm && \
    node -v && \
    npm -v && \
    npm install webpack -g && \
    ! dpkg -s nodejs >/dev/null 2>&1 && \
    ! dpkg -s npm >/dev/null 2>&1

VOLUME "/usr/gradle/.gradle"
WORKDIR /usr/gradle
