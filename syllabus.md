# Syllabus: 10 weeks + kickoff

**Cohort start:** <START-DATE, e.g. Mon 12 Jan 2027>
**Pace:** about 4–6 hours a week (reading + lab)

Weeks follow the official CKNE domains. The two 25% domains get the most time.

| Week | Topic | Domain (weight) | Lab |
|---|---|---|---|
| 0 | Kickoff and prerequisites | — | Set up kind + tools |
| 1 | Pod networking and CNI basics | Core Infra & CNI (15%) | [01](labs/01-cni-pod-connectivity/) |
| 2 | IPAM, pod CIDRs, multi-interface pods | Core Infra & CNI (15%) | 02 *(wanted)* |
| 3 | Services, kube-proxy and kube-proxy replacement | Service Networking & DNS (25%) | 03 *(wanted)* |
| 4 | CoreDNS and Gateway API | Service Networking & DNS (25%) | 04 *(wanted)* |
| 5 | Egress gateways and routing to external networks | Advanced Traffic (20%) | 05 *(wanted)* |
| 6 | Multi-cluster and AI/LLM traffic | Advanced Traffic (20%) | 06 *(wanted)* |
| 7 | NetworkPolicy (Kubernetes + Cilium) | Security & Policy (25%) | 07 *(wanted)* |
| 8 | Encryption, TLS and pod-level authn/authz | Security & Policy (25%) | 08 *(wanted)* |
| 9 | Network observability | Observability (15%) | 09 *(wanted)* |
| 10 | Mock exam and timed troubleshooting | All | Killer.sh + group drills |

*(wanted)* = lab not written yet. Pick one up! See [CONTRIBUTING.md](CONTRIBUTING.md).

---

## Week 0: Kickoff and prerequisites
- Install Docker, `kind`, `kubectl`, `helm`, `cilium` CLI.
- Refresh Linux networking: network namespaces, veth pairs, bridges, routing tables, `iptables` chains, `tcpdump` filters.
- **Not CKA-ready yet?** Spend extra weeks on cluster admin basics first. CKNE assumes them.
- Introduce yourself in Discussions and post your target exam month.

## Week 1: Pod networking and CNI basics
- What a CNI plugin does; where its config lives (`/etc/cni/net.d`, `/opt/cni/bin`)
- Installing and managing CNI plugins (Cilium, Calico)
- How a packet goes from pod A to pod B, on the same node and across nodes
- Troubleshooting with `ip`, `iptables`, `tcpdump`, `crictl`

## Week 2: IPAM, pod CIDRs, multi-interface pods
- Cluster vs. node pod CIDRs; IPAM modes in Cilium and Calico
- What happens when the IP pool runs out
- Multi-interface pods with Multus

## Week 3: Services, kube-proxy and kube-proxy replacement
- ClusterIP, NodePort, LoadBalancer, headless Services
- kube-proxy in iptables vs. IPVS/nftables modes
- eBPF kube-proxy replacement (Cilium)
- Debugging Services with no endpoints, wrong selectors, wrong ports

## Week 4: CoreDNS and Gateway API
- CoreDNS Corefile: stub domains, forwarding, rewrites
- Debugging DNS resolution from inside pods
- Gateway API: `GatewayClass`, `Gateway`, `HTTPRoute`. **Practise writing these from memory.**

## Week 5: Egress gateways and routing to external networks
- Controlling egress traffic and source IPs
- Egress gateways (Cilium)
- Exposing and routing to networks outside the cluster (e.g. BGP basics)

## Week 6: Multi-cluster and AI/LLM traffic
- Cross-cluster service discovery and load balancing (e.g. Cilium Cluster Mesh)
- Routing and optimizing traffic to LLM/inference workloads (e.g. Gateway API Inference Extension)

## Week 7: NetworkPolicy
- Default-deny, namespace and pod selectors, egress rules
- Kubernetes NetworkPolicy vs. CiliumNetworkPolicy (L7, FQDN rules)
- Debugging "why is this traffic blocked?"

## Week 8: Encryption, TLS and pod-level authn/authz
- Node- and pod-level encryption (WireGuard, IPsec)
- TLS certificates for Gateway API listeners
- Pod-level authentication and authorization (e.g. Istio mTLS and `AuthorizationPolicy`)

## Week 9: Network observability
- Network health from metrics (Prometheus, Hubble metrics)
- End-to-end tracing for performance problems
- Auditing traffic with flow logs (Hubble)

## Week 10: Mock exam and timed troubleshooting
- Use your Killer.sh sessions. Note where time ran out, not just what you got wrong.
- Group drill: one member breaks a cluster, others fix it in a fixed time.
- Practise navigating the allowed docs quickly.
- Book your exam!
