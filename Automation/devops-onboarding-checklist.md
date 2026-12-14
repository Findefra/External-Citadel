# DevOps Onboarding Checklist
**Tailored for the new DevOps Team**  
Focus areas: Application Deployment • IP/DNS Automation • NetApp Share Automation  
Stack: Terraform, Ansible, Kubernetes/OpenShift, VMware, AWS/Azure/GCP, ServiceNow, Argo CD / GitHub Actions, BlueCat/F5/Palo Alto

---

## Pre-Day 1 (Owner: Manager + IT / Platform)

- [ ] Laptop / workstation provisioned and tested
- [ ] Corporate identity & SSO account created
- [ ] MFA enrolled
- [ ] Access granted (least privilege):
  - [ ] GitHub / GitLab
  - [ ] Cloud consoles (AWS / Azure / GCP)
  - [ ] VMware / vCenter
  - [ ] Kubernetes / OpenShift clusters
  - [ ] Terraform state backends & module registry
  - [ ] Ansible inventory / AWX / Tower (if used)
  - [ ] CI/CD (GitHub Actions / Argo CD)
  - [ ] ServiceNow
  - [ ] Monitoring & logging platforms
  - [ ] Secrets management (Vault or equivalent)
  - [ ] BlueCat / IPAM, F5, Palo Alto (as applicable)
  - [ ] NetApp management tools
- [ ] Team chat channels joined
- [ ] Calendar invites for Week 1 meetings sent
- [ ] Buddy assigned and notified
- [ ] This checklist shared with the new hire

---

## Day 1

- [ ] Manager welcome meeting (role expectations, 30/60/90 success criteria)
- [ ] Buddy introduction + check-in rhythm agreed
- [ ] Verify all critical access works
- [ ] Local development / safe-to-break environment working
- [ ] Read team README / operating manual / architecture overview
- [ ] Push first trivial contribution (docs, comment, or small fix)

---

## Days 2–7 (First Week)

- [ ] Shadow at least one deployment or change
- [ ] Walk through the real (not ideal) CI/CD and infrastructure pipelines
- [ ] Map high-level architecture for application deployment, IP/DNS, and NetApp flows
- [ ] Identify current manual vs automated request volumes
- [ ] Complete a low-risk task or improvement
- [ ] Attend team standups / ceremonies
- [ ] Review existing Terraform modules and Ansible playbooks

---

## Days 8–30 (First Month)

- [ ] Create personal infrastructure map (systems you touch or support)
- [ ] Document “blast radius” items (things that can break production)
- [ ] Deep dive into one priority domain (NetApp shares **or** IP/DNS **or** app deployment)
- [ ] Deliver a small but real automation improvement
- [ ] Participate in code reviews
- [ ] Shadow on-call or incident response (if applicable)
- [ ] 30-day check-in with manager and buddy

---

## Validation Checks (Must Pass)

- [ ] Can explain the current request flow for NetApp shares end-to-end
- [ ] Can explain the current IP/DNS allocation process
- [ ] Can locate and understand the main Terraform and Ansible codebases
- [ ] Can run a non-production Terraform plan successfully
- [ ] Knows the escalation path and change management process
- [ ] Has merged at least one pull request

---

## Notes for Buddy / Manager
- Check-ins: 2× per week in Month 1, then weekly
- Focus on psychological safety and real system understanding over tool checklists
- Celebrate the first meaningful contribution publicly

---

*Last updated: December 2026 | Owner: DevOps Team*
