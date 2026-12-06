# Contributing

Thanks for helping! The repo grows when members share what they build while studying.

## 🚫 The one hard rule: respect the exam NDA

Every CKNE candidate agrees to the Linux Foundation's exam terms. **Do not share, recreate or ask for real exam questions or tasks**, even paraphrased or "from memory."

✅ OK: "Gateway API felt heavy, practise writing HTTPRoutes without docs."
✅ OK: Labs built from the public curriculum and official docs.
❌ Not OK: "One question asked you to…" or "Expect a task where…"

Pull requests or posts that break this will be closed or removed. Breaking the NDA can also cost you your certification.

## Ways to contribute

- **Write a lab** marked *(wanted)* in the [syllabus](syllabus.md)
- **Fix or improve** an existing lab or note
- **Add a resource** to [resources.md](resources.md), with one line on why it's useful
- **Answer questions** in Discussions

## Lab format

Each lab lives in `labs/NN-short-name/` and has:

```
labs/NN-short-name/
├── README.md        ← goal, setup, tasks, hints, solution (collapsed)
├── kind-config.yaml ← cluster setup, if needed
├── break.sh         ← (optional) script that breaks something to troubleshoot
└── *.yaml           ← manifests
```

The lab README should have:

1. **Goal:** what you'll practise, and which exam domain it maps to
2. **Setup:** copy-paste commands to build the environment
3. **Tasks:** numbered, each with a way to check you got it right
4. **Hints:** in a collapsed `<details>` block
5. **Solution:** in a collapsed `<details>` block
6. **Cleanup:** how to delete the cluster

Labs must run on a laptop with `kind` (or `k3d`) and need no cloud account.

## Pull requests

1. Fork the repo and create a branch: `lab/05-egress-gateway`
2. Test your lab from scratch on a fresh cluster
3. Open a PR describing what it covers
4. An organizer or another member will review it
