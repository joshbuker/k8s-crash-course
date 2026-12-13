# k8s-crash-course

Learning Kubernetes, using [roadmap.sh/kubernetes](https://roadmap.sh/kubernetes) as a guide.

## References

- https://roadmap.sh/kubernetes
- https://kubernetes.io/docs/tutorials/kubernetes-basics/deploy-app/deploy-intro/
- https://kubernetes.io/docs/tutorials/hello-minikube/

## Setup

```sh
minikube start
```

## Useful Commands

### Config management

Apply config

> [!tip]
> Apparently you can use the entire folder, not just a specific file

```sh
kubectl apply -f path/filename.yml
```

Unapply / delete config

```sh
kubectl delete -f path/filename.yml
```

## Check status

```sh
minikube status
```
