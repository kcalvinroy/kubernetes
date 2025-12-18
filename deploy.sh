set -e

NAME="kubernetes-api"
USERNAME="kcalvinroy"
IMAGE="$USERNAME/$NAME:latest"

echo "Building Docker Image ..."
docker build -t $IMAGE .

echo "Pushing image to Docker hub ..."

docker push $IMAGE

echo "Applying kubernetes manifests ..."
kubectl apply -f k8s/service.yaml
kubectl apply -f k8s/deployment.yaml

echo "Getting Pods ..."
kubectl get pods

echo "Getting Services ..."
kubectl get services

echo "Fetching the main service"
kubectl get services $NAME-service
