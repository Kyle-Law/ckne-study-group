# Lab 01: CNI and pod connectivity

**Domain:** Core Infrastructure and CNI (15%)
**Time:** about 60–90 minutes

## Goal
- See what a cluster looks like with no CNI
- Install a CNI plugin (Cilium) and confirm pods get IPs and can talk across nodes
- Trace a packet between pods on different nodes with Linux tools
- Troubleshoot a node whose CNI is broken

## Setup

```bash
kind create cluster --config kind-config.yaml
kubectl get nodes
```

---

## Task 1: Look at a cluster with no CNI

1. Why are all nodes `NotReady`? Find the reason in `kubectl describe node`.
2. Look at the CNI directories on a node:
   ```bash
   docker exec -it ckne-lab01-worker ls -la /etc/cni/net.d /opt/cni/bin
   ```
3. Check the CoreDNS pods. What state are they in, and why?

**Check:** you can explain why nodes and CoreDNS aren't ready.

## Task 2: Install Cilium

```bash
cilium install
cilium status --wait
```

1. Are the nodes `Ready` now? Is CoreDNS running?
2. What did Cilium put in `/etc/cni/net.d` on a node?
3. Run `cilium connectivity test` (takes a few minutes) and look at the result.

**Check:** all nodes `Ready`, `cilium status` shows OK.

## Task 3: Trace cross-node pod traffic

```bash
kubectl apply -f pods.yaml
kubectl get pods -o wide
```

1. Note each pod's IP and node. Which pod CIDR does each node use?
   *Hint:* `kubectl get ciliumnodes -o wide` or `kubectl get nodes -o jsonpath='{.items[*].spec.podCIDR}'`
2. Ping pod-b from pod-a:
   ```bash
   kubectl exec pod-a -- ping -c 3 <POD_B_IP>
   ```
3. While pinging, capture the traffic **on the node** running pod-b:
   ```bash
   docker exec -it ckne-lab01-worker2 tcpdump -ni any icmp
   ```
   Which interfaces does the packet show up on?
4. Inside pod-a, run `ip addr` and `ip route`. What's the default gateway?
5. Is the traffic between nodes encapsulated (VXLAN/Geneve) or routed directly? How can you tell from `tcpdump`?

**Check:** you can describe the path pod-a → node 1 → node 2 → pod-b.

## Task 4: Troubleshoot a broken node

```bash
./break.sh
kubectl delete pod pod-b && kubectl apply -f pods.yaml
```

pod-b won't start properly. Find out why and fix it **without** reinstalling Cilium or recreating the cluster.

**Check:** pod-b is `Running` with an IP and pod-a can ping it.

<details>
<summary>Hints</summary>

- What does `kubectl describe pod pod-b` say in Events?
- Check the node's condition with `kubectl describe node ckne-lab01-worker2`.
- Compare `/etc/cni/net.d` on worker2 with a healthy worker.
- Look at the kubelet logs: `docker exec ckne-lab01-worker2 journalctl -u kubelet --no-pager | tail -50`
</details>

<details>
<summary>Solution</summary>

`break.sh` moved the CNI config out of `/etc/cni/net.d` on worker2. Without it, kubelet can't set up pod networking, so new pods on that node get stuck in `ContainerCreating` with a "network plugin not initialized" / "no CNI configuration file" style error, and the node may go `NotReady`.

Fix: restore the config.
```bash
docker exec ckne-lab01-worker2 sh -c 'mv /root/.hidden/* /etc/cni/net.d/'
```
Alternatively, restart the Cilium agent pod on that node so it rewrites its config:
```bash
kubectl -n kube-system delete pod -l k8s-app=cilium --field-selector spec.nodeName=ckne-lab01-worker2
```
Then delete and recreate pod-b.

*Note:* depending on the Cilium version, the agent may notice the missing file and rewrite it by itself after a short while. If the break "heals" on its own, that's why. Run `break.sh` again and investigate quickly.

**Lesson:** when pods on one node are stuck in `ContainerCreating`, check the CNI config directory and the CNI agent pod on that node first.
</details>

---

## Extra challenge
Recreate the cluster and install **Calico** instead of Cilium. What's different in `/etc/cni/net.d`, in the routes on each node (`ip route`), and in `tcpdump` output?

## Cleanup
```bash
kind delete cluster --name ckne-lab01
```
