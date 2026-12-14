# Best Solution to Migrate On-Premise Enterprise Applications to AWS

There is no single “best” path for every application, but the most successful enterprise migrations follow a structured, phased approach based on the **AWS Migration Acceleration Program (MAP)** and the **7 Rs** framework. Below is the recommended, battle-tested strategy.

## 1. Recommended Overall Approach: Phased + Application-Centric

| Phase | Focus | Duration (typical) | Key Outcome |
|-------|------|--------------------|-------------|
| **Assess** | Discovery & prioritization | 4–12 weeks | Application inventory + migration plan |
| **Mobilize** | Landing zone + pilot | 6–12 weeks | Secure foundation + first successful migrations |
| **Migrate & Modernize** | Wave-based migration | Ongoing | Applications moved with optimized architecture |
| **Operate & Optimize** | Run + continuous improvement | Continuous | Cost, performance, and reliability gains |

## 2. The 7 Rs – Choose the Right Strategy per Application

| Strategy | Description | When to Use | Typical Tools |
|----------|-------------|-------------|---------------|
| **Rehost** (Lift-and-Shift) | Move as-is | Quick wins, legacy apps, short timelines | AWS Application Migration Service (MGN), Veeam, CloudEndure |
| **Replatform** (Lift-Tinker-Shift) | Minor cloud optimizations | Want managed services without rewriting | MGN + RDS, Elastic Beanstalk, ECS |
| **Refactor / Re-architect** | Redesign for cloud-native | Strategic apps that need scalability/agility | Containers (EKS/ECS), serverless, microservices |
| **Repurchase** | Move to SaaS | Replace with commercial SaaS | Salesforce, Workday, etc. |
| **Retire** | Decommission | Unused or low-value apps | — |
| **Retain** | Keep on-prem for now | Regulatory, technical, or business reasons | — |
| **Relocate** | Hypervisor-level move (VMware → VMware on AWS) | Large VMware estates | VMware Cloud on AWS |

**Most enterprises use a mix**, with the majority of applications starting as **Rehost** or **Replatform**, then modernizing later.

## 3. Best-Practice Technical Solution Stack (2026)

### Discovery & Assessment
- AWS Application Discovery Service + Migration Hub
- AWS Migration Evaluator (formerly TSO Logic)
- Optional: Cloudamize, Device42, or Flexera for deeper dependency mapping

### Landing Zone (Foundation)
- AWS Control Tower + AWS Organizations
- Landing Zone Accelerator or Customizations for Control Tower
- Strong identity (IAM Identity Center / SSO), networking (Transit Gateway), security baselines, and logging (CloudTrail, Config, GuardDuty)

### Migration Tools (Primary Recommendations)

| Workload Type | Preferred Tool | Why |
|---------------|----------------|-----|
| Servers / VMs (most common) | **AWS Application Migration Service (MGN)** | Agent-based continuous replication, minimal downtime, automated cutover |
| Large VMware estates | VMware Cloud on AWS or MGN | Preserves operational model |
| Databases | AWS Database Migration Service (DMS) + Schema Conversion Tool (SCT) | Homogeneous & heterogeneous migrations |
| File / Object data | AWS DataSync or Storage Gateway | Efficient large data transfer |
| Containers | Existing images → ECR + EKS/ECS | — |
| Complex enterprise apps | Combination of MGN + custom cutover scripts | — |

**Note on Veeam**: Veeam Backup & Replication (with Veeam Backup for AWS) works well for rehosting, especially if you already use it for on-prem backups/replication. It is a strong option when you want to leverage existing investments, but AWS MGN is generally preferred for pure AWS-centric migrations due to tighter integration and lower operational overhead.

## 4. Recommended Migration Sequence

1. **Build a secure Landing Zone** first (non-negotiable).
2. **Migrate low-risk / non-critical applications** first (learning wave).
3. Move **databases and tightly coupled apps** carefully (often with DMS + MGN).
4. Use **wave planning** based on dependency groups.
5. Implement **cutover runbooks**, rollback plans, and hypercare support for each wave.
6. After stabilization, begin **modernization** (move databases to RDS/Aurora, containers, managed services, etc.).

## 5. Critical Success Factors

- **Dependency mapping** is more important than server inventory.
- Treat networking (hybrid connectivity via Direct Connect / Site-to-Site VPN + Transit Gateway) as a first-class citizen.
- Security & compliance (encryption, IAM, logging, GuardDuty, Security Hub) must be built into the landing zone.
- Establish a **Cloud Center of Excellence (CCoE)** or migration factory model.
- Measure success with business metrics (not just “servers moved”).

## Summary Recommendation

For most enterprise environments in 2026, the **best overall solution** is:

> **AWS Application Migration Service (MGN)** for servers + **AWS Database Migration Service (DMS)** for databases, executed on top of a **Control Tower landing zone**, following a wave-based approach guided by the 7 Rs, with selective modernization after the initial move.

---

*Added to External-Citadel monorepo — Infrastructure/aws*
