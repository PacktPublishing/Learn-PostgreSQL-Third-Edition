FROM docker.io/postgres:19beta3

RUN apt-get update \
 && apt-get install -y net-tools vim sudo less emacs-nox procps \
 && apt-get install -y "postgresql-contrib-$PG_MAJOR"

RUN mkdir -p /data/tablespaces      \
 && mkdir -p /data/tablespaces/ts_a \
 && mkdir -p /data/tablespaces/ts_b \
 && mkdir -p /data/tablespaces/ts_c \
 && chown -R postgres:postgres /data 


RUN echo '[ ! -z "$TERM" -a -r /etc/motd ] && cat /etc/motd' >> /etc/bash.bashrc
RUN echo 'export PATH=$PATH:/usr/lib/postgresql/19/bin/' >> /etc/bash.bashrc
RUN echo 'export EDITOR=emacs' >> /etc/bash.bashrc
COPY ./motd /etc/motd
COPY ./sudoers.conf /etc/sudoers


RUN echo en_US.UTF-8 UTF-8 > /etc/locale.gen
RUN locale-gen en_US.UTF-8

COPY ./init/ /docker-entrypoint-initdb.d/

