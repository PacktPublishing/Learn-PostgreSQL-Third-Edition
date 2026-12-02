# Bash scripts in this directory

## Logical replication: initial setup

```bash
bash run-pg-docker-logical-clear.sh chapter18_logical_clear
```

Builds and starts a Docker Compose environment with two PostgreSQL instances, ready to be configured for logical replication.

## Logical replication: preconfigured environment

```bash
bash run-pg-docker-logical-clear.sh chapter18_logical_ready
```

Builds and starts a Docker Compose environment with two PostgreSQL instances where logical replication is already configured and running.

## Combined physical and logical replication

```bash
bash run-pg-docker-physical-logical.sh chapter18_physical_logical
```

Builds and starts a Docker Compose environment with three PostgreSQL instances, combining physical and logical replication.

## Accessing the replica containers

Once you have built and started the containers as described above, open another terminal window and access one of the replica containers by running the following command:

```bash
docker exec -it container_name bash
```

Replace `container_name` with the actual name of the replica container.

Once inside the container, switch to the `postgres` operating system user by running:

```bash
su - postgres
```

Repeat these steps for each replica container you want to access.
