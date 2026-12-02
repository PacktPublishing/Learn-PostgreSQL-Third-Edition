- lavora come un esperto DBA
- cambia in tutti i Dockerfile che trovi l'immagine docker.io/postgres:19beta3 con l'immagine ufficiale docker per la postgresql 19
- cambia tutti i     volumes:
      - ./init:/docker-entrypoint-initdb.d/:Z
      - ~/LearnPostgreSQL/docker-vols/chapter07:/postgres/19/data:U,Z
  in 
       volumes:
      - ./init:/docker-entrypoint-initdb.d
      - ~/LearnPostgreSQL/docker-vols/chapter07:/postgres/19/data
- non fare altro
