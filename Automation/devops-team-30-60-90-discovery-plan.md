# 30/60/90-Day Discovery Plan
**New DevOps Team – Application Deployment, IP/DNS & NetApp Share Automation**

---

## Days 1–30: Assess & Align

**Goal:** Build a shared understanding of the current state, stakeholders, and constraints.

### Key Activities
- Conduct structured stakeholder interviews using the questionnaire below
- Inventory existing automation, scripts, pipelines, and manual processes
- Map current request flows for application deployment, IP/DNS, and NetApp shares
- Identify quick-win candidates and major risk areas
- Draft initial RACI and operating model recommendations

### Stakeholder Questionnaire Template

**Current State**
1. What automation already exists for application deployment, IP/DNS allocation, and NetApp share provisioning?
2. Who currently owns and supports these processes?
3. What percentage of requests are still fulfilled manually?
4. Are there any failed or abandoned automation efforts we should know about?

**Priorities & Success**
5. What is the priority order among the three focus areas?
6. What does success look like in the first 90 days?
7. Are there hard deadlines, audit findings, or executive mandates?

**Technical Landscape**
8. What is the current on-premises VMware vs public cloud split?
9. What is the source of truth for IP address management and DNS?
10. How are NetApp shares requested, approved, provisioned, and retired today?
11. Which tools are already standardized (Terraform, Ansible, Argo CD, GitHub Actions, ServiceNow, BlueCat, F5, Palo Alto, etc.)?

**Access & Governance**
12. What access will the team have to critical systems?
13. What change management and approval processes must we follow?
14. Are there existing architecture or security review boards?

**Operating Model**
15. How should this team interact with Network, Storage, Platform, and Application teams?
16. What mentoring or enablement expectations exist?

### Deliverables by Day 30
- Current-state assessment document
- Stakeholder map
- Prioritized risk & opportunity list
- Draft RACI matrix
- Recommended 60-day focus areas

---

## Days 31–60: Design & Validate

**Goal:** Define the target delivery approach and tooling strategy.

### Key Activities
- Design the preferred automation patterns (Terraform + Ansible + GitOps)
- Select and validate core tooling (CI/CD, secrets, module registry, ServiceNow integration)
- Create high-level architecture for the first three automation domains
- Run a small proof-of-concept on the highest-value / lowest-risk area
- Socialize proposed standards and gather feedback
- Finalize RACI and engagement model

### RACI Matrix Starter

| Activity                              | DevOps Team | Network | Storage | Platform / App Teams | Security | Service Desk |
|---------------------------------------|-------------|---------|---------|----------------------|----------|--------------|
| Application deployment automation     | R/A         | C       | I       | C/R                  | C        | I            |
| IP/DNS automation                     | R/A         | R/C     | I       | C                    | C        | I            |
| NetApp share automation               | R/A         | I       | R/C     | C                    | C        | I            |
| Tooling standards & modules           | R/A         | C       | C       | C                    | C        | I            |
| ServiceNow catalog integration        | R           | C       | C       | C                    | I        | R/A          |
| Production change approval            | C           | C       | C       | C                    | A        | I            |
| Mentoring & enablement                | R/A         | I       | I       | C                    | I        | I            |

**R** = Responsible, **A** = Accountable, **C** = Consulted, **I** = Informed

### Deliverables by Day 60
- Target architecture & tooling decision document
- Initial Terraform/Ansible module structure
- Working PoC in at least one domain
- Agreed RACI and engagement model
- 90-day delivery roadmap

---

## Days 61–90: Establish & Embed

**Goal:** Stand up the team’s delivery approach and begin sustainable execution.

### Key Activities
- Implement the chosen CI/CD and GitOps patterns
- Deliver the first production-ready automation (likely NetApp shares or IP/DNS)
- Establish documentation, runbooks, and knowledge-sharing cadence
- Begin mentoring sessions with other engineering teams
- Define metrics (request volume automated, lead time reduction, error rate)
- Present progress and next-quarter plan to stakeholders

### Deliverables by Day 90
- First production automation live
- Team working agreements and delivery playbook
- Metrics dashboard (even if basic)
- Backlog of next automation candidates
- Clear operating rhythm with partner teams

---

*This plan gives the new team a structured way to move from uncertainty to ownership while keeping stakeholders engaged.*
