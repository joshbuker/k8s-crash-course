# k8s-crash-course

Learning Kubernetes, using [roadmap.sh/kubernetes](https://roadmap.sh/kubernetes) as a guide.

## References

- https://roadmap.sh/kubernetes
- https://kubernetes.io/docs/tutorials/kubernetes-basics/deploy-app/deploy-intro/
- https://kubernetes.io/docs/tutorials/hello-minikube/
- https://kind.sigs.k8s.io/
- https://kind.sigs.k8s.io/docs/user/ingress/

## Setup

```sh
minikube start
```

If using kind:

```sh
kind create cluster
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

## Known issues

### Kind doesn't spin up properly

I couldn't get kind to actually spin up the ingress example when I tried it. It failed to designate an IP, and the example commands for checking that it was running all failed, even after 10+ minutes. I currently lack the experience to diagnose why minikube worked without any issue, while kind failed. I'm suspecting it might be something about the network/VPN I was using at the time, but unknown.

It looks like kind mostly just uses kubectl for managing the cluster, so hopefully it will be a non-issue, and minikube will suffice for local testing and learning of kubernetes.
