# Remove all docker images and containers
sudo docker ps -q | xargs -r sudo docker stop
sudo docker ps -aq | xargs -r sudo docker rm
sudo docker images -aq | sort -u | xargs -r sudo docker rmi -f
sudo docker builder prune -a -f
sudo docker system df
sudo docker ps -aq | xargs -r sudo docker rm -f
sudo docker images -aq | sort -u | xargs -r sudo docker rmi -f
sudo docker volume ls -q | xargs -r sudo docker volume rm
sudo docker network prune -f
sudo docker builder prune -a -f
sudo docker system df
