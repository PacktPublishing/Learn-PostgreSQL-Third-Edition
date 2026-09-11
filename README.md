# Learn PostgreSQL (third edition)

This is the official repository for the third edition of
the **Learning PostgreSQL** book.

In this repository you can find the code examples, the Docker
containers to run, and other useful material.



## Code

The repository contains all the code shown in the book, along
with a set of Docker containers for a quick and easy to run
environment to follow the book code snippets.


### Code Examples

All the code examples are contained in this repository, into the `code-examples` folder.

### Naming conventions used in this repository

Every chapter with specific code examples has its own folder named after the chapter number, for instance `CHAPTER_04` .

In order to ease the execution of the code examples by readers, every chapter will have a set of source scripts that the reader can immediatly load into her database.

Every file is named after its type, for example `.sql` for an SQL script or a collection of SQL statements.


### Running the Docker Images

The folder `docker-containers` contains subdirectories with the Docker images
for every chapter of the book.

To run a Docker container you can simply use the `run-pg-docker.sh` shell script
specifying the chapter you want to run, for example:

```shell
cd docker-containers
bash run-pg-docker.sh chapter_02
```

The script will download the image (if nedeed), initialize it and then
start connecting the terminal to the container as user `postgres`.


### Pictures

Any picture will be named with the pattern `Chapter<CC>_picture<PP>.<type>` where:
- `CC` is the chapter number;
- `PP` is the picture number as listed within the chapter;
- `type` is a suffix related to the picture file type (e.g., `png` for a Portable Network Graphic image).

*Images could appear differently from the printed book due to graphical needs*.


### Command prompts

In the book code listings and examples, the command prompts are one of the two that follows:
- a `$` stands for an Unix shell prompt (like Bourne, Bash, Zsh);
- a `forumdb=>` stands for the `psql(1)` command prompt when an active connection to the database is opened.

As an example, the following is a command issued on the operating system:

```shell
$ sudo service postgresql restart
```

while the following is a query issued within an active database connection:

```sql
forumdb=> SELECT CURRENT_TIMESTAMP;
```
