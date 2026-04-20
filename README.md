# [GUARD] Cloudflare Edge Sentinel: Edge Infrastructure Audit

## Project Overview
This PoC demonstrates a **Low-Level Linux Security & Performance Audit Utility** designed for the high-scale, high-performance requirements of the Cloudflare edge network.

The utility provides deep visibility into the edge node's system internals, ensuring that workload isolation (Network Namespaces), traffic filtering (eBPF), and resource sandboxing (Cgroups) are optimized for mission-critical global delivery.

## [FEATURE] The Edge: Why This Matters for Cloudflare
*   **Zero-Trust Isolation:** Audits the presence of isolated network namespaces, ensuring multi-tenant workloads are properly sandboxed.
*   **High-Speed Packet Processing:** Verifies kernel eBPF JIT readiness, critical for the high-throughput packet filtering required at the edge.
*   **Resource Integrity:** Audits the unified Cgroups v2 hierarchy for robust resource management and process sandboxing.
*   **Global Latency Tuning:** Verifies TCP stack parameters (like TCP Fast Open) to ensure the lowest possible global latency for end-users.

## [STACK] Technical Stack
*   **Language:** Bash (Native System Automation)
*   **Tooling:** iproute2, sysctl, procfs, cgroups v2
*   **Domain:** Systems Engineering / Edge Infrastructure / Network Security
*   **Management:** Makefile

## [START] How It Works
1.  **Audit:** The script performs a 4-point sweep of namespace isolation, kernel eBPF capabilities, cgroup hierarchy, and TCP tuning.
2.  **Verify:** It uses native Linux utilities to gather real-time data from the OS and Network stack.
3.  **Report:** A detailed technical audit log is generated, providing a performance and security baseline for Infrastructure and SRE teams.

## [SETUP] Local Verification
You can run the audit locally on any Linux-based system:
```bash
# Verify the script syntax
make test

# Run the edge performance audit
make audit
```

---
**Built for the Cloudflare Systems & Infrastructure Engineering Teams.**
