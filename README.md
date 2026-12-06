# CKNE Study Group 2027

A **free, community-run** study group for the **Certified Kubernetes Network Engineer (CKNE)** exam from CNCF and Linux Foundation Education.

We study asynchronously from this repo, talk in [GitHub Discussions](../../discussions), get a regular email, and meet live once a month.

> 📝 **Join:** introduce yourself in [Discussions](../../discussions). A sign-up form for the mailing list and live-session invites is coming soon.

---

## How it works

| What | Where | How often |
|---|---|---|
| Syllabus, labs, notes | This repo | Weekly topic |
| Questions, lab help, wins | [Discussions](../../discussions) | Whenever you like |
| Weekly topic + lab email | Mailing list | Weekly |
| Live session (recorded) | Google Meet / Zoom | Monthly |

1. **Follow the [syllabus](syllabus.md)**, one topic per week.
2. **Do the lab** in [`labs/`](labs/). Each one builds a local cluster, breaks something, and asks you to fix it.
3. **Stuck?** Post in Discussions → *Q&A*. Include what you ran and what you saw.
4. **Booked your exam?** Add your target month in Discussions → *Exam dates*. It keeps you accountable.
5. **Passed?** Post in *Wins* 🎉

## About the exam (as of Dec 2026)

| | |
|---|---|
| Format | Performance-based, in a remote Linux desktop |
| Duration | 2 hours, ~15–20 tasks |
| Passing score | 67% |
| Retake | 1 free retake |
| Simulator | 2 Killer.sh sessions included |
| Prerequisite | None formally, but **CKA-level Kubernetes admin skills are assumed** |
| Allowed docs | kubernetes.io docs and blog, docs.cilium.io, istio.io docs, task Quick Reference links |

**Domains**

| Domain | Weight |
|---|---|
| Core Infrastructure and CNI | 15% |
| Service Networking and DNS | **25%** |
| Advanced Traffic Management | 20% |
| Network Security and Policy | **25%** |
| Observability | 15% |

⚠️ Helm and Gateway API docs are **not** on the allowed list, so practise writing those configs from memory.

Always check the [official exam page](https://training.linuxfoundation.org/certification/certified-kubernetes-network-engineer-ckne/) for current details. Exam versions and rules change.

## What you need

- A laptop with **Docker** and at least 8 GB RAM (16 GB recommended for multi-cluster labs)
- [`kind`](https://kind.sigs.k8s.io/), `kubectl`, `helm`, the [`cilium` CLI](https://docs.cilium.io/en/stable/gettingstarted/k8s-install-default/)
- Comfort with Linux networking: `ip`, `iptables`/`nftables`, `tcpdump`, `dig`
- CKA-level Kubernetes knowledge. If you're not there yet, start with the *Week 0* prerequisites in the syllabus.

## Ground rules

- **Respect the exam NDA.** Never share or ask for real exam questions. Talk about topics, study methods and time management, not exam content. Posts that break this get removed.
- Be kind. Everyone starts somewhere.
- Contributions welcome: see [CONTRIBUTING.md](CONTRIBUTING.md).

## Organizers

- Kyle Law ([@Kyle-Law](https://github.com/Kyle-Law), [LinkedIn](https://www.linkedin.com/in/kyle-lawzhunkhing/))
- *Want to help? Open a Discussion or reach out.*

---

*This is an independent community project and is not affiliated with or endorsed by CNCF or the Linux Foundation.*
