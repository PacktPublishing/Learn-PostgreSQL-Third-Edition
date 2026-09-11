FROM docker.io/postgres:19beta3

RUN apt-get update \
 && apt-get install -y net-tools vim sudo less emacs-nox procps

RUN mkdir -p /data/tablespaces      \
 && mkdir -p /data/tablespaces/ts_a \
 && mkdir -p /data/tablespaces/ts_b \
 && mkdir -p /data/tablespaces/ts_c \
 && mkdir -p /backup/main           \
 && mkdir -p /backup/main/data       \
 && mkdir -p /backup/main/tablespaces \
 && mkdir -p /backup/incremental           \
 && mkdir -p /backup/incremental/data       \
 && mkdir -p /backup/incremental/tablespaces \
 && chown -R postgres:postgres /data         \
 && chown -R postgres:postgres /backup        


RUN echo "Learn PostgreSQL 19" > /etc/motd


RUN echo '[ ! -z "$TERM" -a -r /etc/motd ] && cat /etc/motd' >> /etc/bash.bashrc
RUN echo 'export PATH=$PATH:/usr/lib/postgresql/19/bin/' >> /etc/bash.bashrc
RUN echo 'export EDITOR=emacs' >> /etc/bash.bashrc
COPY ./motd /etc/motd
COPY ./sudoers.conf /etc/sudoers

RUN echo en_US.UTF-8 UTF-8 > /etc/locale.gen
RUN locale-gen en_US.UTF-8
