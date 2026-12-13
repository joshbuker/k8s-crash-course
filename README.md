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

### Check status

```sh
minikube status
```

Deployments will probably be the most important status checker, shows replica count, age, availability, and I think how many pods are up-to-date when doing a rolling update.

```sh
kubectl get deployments
```

### Manage/undo rollouts

> [!note]
> Looks like the deployment/ is a prefix for all deployments. To see a list of existing deployments, one method is to use:
>
> ```sh
> kubectl describe deployments
> ```

```sh
kubectl rollout history deployment/nginx-deployment
```

> [!warning]
> It sounds like if you're using config files and kubectl apply, it's better to revert the underlying config (e.g. revert git commit) and rerunning apply instead.

```sh
kubectl rollout undo deployment/nginx-deployment
```
