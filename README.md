# 🤖 Claude Agents SDLC - Team Library of Reusable AI Agents

**Transform your entire Software Development Lifecycle with specialized Claude Code agents**

> A comprehensive, production-ready library of AI agents covering every phase of the SDLC - from planning to monitoring. Built for the ATC team to save massive amounts of development time across all projects.

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)
[![Agents: 1](https://img.shields.io/badge/Agents-1-blue.svg)](#available-agents)
[![SDLC Coverage: 17%](https://img.shields.io/badge/SDLC_Coverage-17%25-orange.svg)](docs/SDLC-COVERAGE.md)

---

## 🚀 Quick Start

### Install E2E Tester Agent (30 hrs/month time savings)

```bash
# Clone the repository
git clone https://github.com/ATC/claude-agents-sdlc.git
cd claude-agents-sdlc

# Install E2E testing agent
./scripts/install-agent.sh testing/e2e-tester

# Verify installation
ls ~/.claude/agents/
```

**That's it!** Now in ANY Claude Code session, just say:
```
Run my E2E tests and fix any failures
```

---

## 📊 Time Savings Impact

| Agent | Monthly Time Saved | Use Cases | Status |
|-------|-------------------|-----------|--------|
| **E2E Tester** | 30 hrs/month | Debug Playwright tests, fix assertions, analyze failures | ✅ **Available** |
| Unit Tester | 25 hrs/month | Generate test suites, fix flaky tests | 🔜 Q1 2025 |
| Backend Developer | 35 hrs/month | Build APIs, database schema, integrations | 🔜 Q1 2025 |
| Frontend Developer | 30 hrs/month | Build components, responsive design | 🔜 Q1 2025 |
| CI/CD Specialist | 20 hrs/month | Pipeline setup, deployment automation | 🔜 Q2 2025 |
| Security Auditor | 15 hrs/month | Vulnerability scanning, compliance checks | 🔜 Q2 2025 |

**Projected Total**: **155 hrs/month team-wide time savings** by Q3 2025

---

## 🎯 Available Agents

### Testing Agents

#### 🧪 E2E Tester `testing/e2e-tester`
**Status**: ✅ Production Ready v1.0

Specialized agent for running, debugging, and fixing Playwright E2E tests across all your projects.

**Capabilities**:
- Execute Playwright test suites automatically
- Analyze failures using screenshots and error contexts
- Identify root causes (text mismatches, button selectors, timeouts)
- Apply surgical fixes to achieve 100% pass rate
- Generate comprehensive test reports

**Success Story**: [Enterprise AI Support V4](agents/testing/e2e-tester/examples/e2e-test-session-2025-01.md) - **75% → 100%** pass rate in 1 hour

**Installation**:
```bash
./scripts/install-agent.sh testing/e2e-tester
```

**Usage**:
```
Run my E2E tests and fix any failures to achieve 100% pass rate
```

---

## 📂 Repository Structure

```
claude-agents-sdlc/
├── README.md                    # This file
├── INSTALLATION.md              # Detailed setup guide
├── CONTRIBUTING.md              # How to contribute new agents
├── LICENSE                      # MIT License
├── .gitignore                   # Git ignore patterns
├── agents/
│   ├── testing/
│   │   └── e2e-tester/          # ✅ E2E Testing Agent v1.0
│   ├── development/             # Future: Backend, Frontend agents
│   ├── devops/                  # Future: CI/CD, Docker agents
│   ├── security/                # Future: Security audit agents
│   ├── documentation/           # Future: Doc generation agents
│   └── architecture/            # Future: Design agents
├── scripts/
│   ├── install-agent.sh         # Install specific agent
│   ├── install-all.sh           # Install all agents
│   ├── update-agents.sh         # Update installed agents
│   └── validate-agents.sh       # Validate agent configs
├── templates/
│   ├── agent-template.md        # Template for new agents
│   └── example-template.md      # Template for examples
└── docs/
    ├── SDLC-COVERAGE.md         # SDLC phase coverage map
    ├── BEST-PRACTICES.md        # Agent development guide
    └── TROUBLESHOOTING.md       # Common issues
```

---

## 🛠️ Installation Methods

### Method 1: Install Single Agent
```bash
./scripts/install-agent.sh testing/e2e-tester
```

### Method 2: Install All Testing Agents
```bash
./scripts/install-agent.sh testing/*
```

### Method 3: Install All Agents (All Categories)
```bash
./scripts/install-all.sh
```

### Method 4: Manual Installation
```bash
cp agents/testing/e2e-tester/agent.md ~/.claude/agents/e2e-tester.md
```

See [INSTALLATION.md](INSTALLATION.md) for detailed setup instructions.

---

## 💡 How Team Members Use Agents

Once installed, agents are available in **ANY** Claude Code session across all projects:

### E2E Testing
```
"Run my E2E tests and fix any failures"
```
→ Agent executes tests, analyzes failures, applies fixes, achieves 100% pass rate

### Unit Testing (Coming Q1 2025)
```
"Generate unit tests for this component"
```
→ Agent analyzes code, creates comprehensive test suite with edge cases

### Backend Development (Coming Q1 2025)
```
"Create a REST API for user management with authentication"
```
→ Agent builds routes, database schema, middleware, tests

### Security Audit (Coming Q2 2025)
```
"Scan this codebase for security vulnerabilities"
```
→ Agent performs OWASP Top 10 checks, generates compliance report

---

## 🏆 Success Stories

### Enterprise AI Support V4 - January 2025
**Agent**: E2E Tester
**Challenge**: 28 E2E tests, 7 failing (75% pass rate)
**Time Invested**: 1 hour
**Result**: 28/28 passing (100% pass rate)
**Fixes Applied**: 5 surgical line edits
**Time Saved**: 4 hours of manual debugging

[Read Full Case Study →](agents/testing/e2e-tester/examples/e2e-test-session-2025-01.md)

---

## 🎓 SDLC Coverage Roadmap

```
📋 Planning & Design
   └── (Q3 2025) Requirements Analyzer
   └── (Q3 2025) Story Writer

🛠️  Development
   └── (Q1 2025) Backend Developer
   └── (Q1 2025) Frontend Developer
   └── (Q2 2025) API Generator

📦 Testing
   └── ✅ E2E Tester (v1.0) - AVAILABLE NOW
   └── (Q1 2025) Unit Tester
   └── (Q2 2025) Integration Tester

🚀 Deployment
   └── (Q2 2025) Docker Specialist
   └── (Q2 2025) K8s Specialist
   └── (Q2 2025) CI/CD Manager

📊 Monitoring
   └── (Q3 2025) Log Analyzer
   └── (Q3 2025) Performance Profiler
```

See [SDLC-COVERAGE.md](docs/SDLC-COVERAGE.md) for detailed coverage map.

---

## 🤝 Contributing

We welcome contributions from all ATC team members!

### Adding a New Agent

1. Use the agent template: `templates/agent-template.md`
2. Create your agent in appropriate category: `agents/<category>/<agent-name>/`
3. Add success story using `templates/example-template.md`
4. Update this README with agent details
5. Submit PR with comprehensive documentation

See [CONTRIBUTING.md](CONTRIBUTING.md) for detailed guidelines.

---

## 📖 Documentation

- **[Installation Guide](INSTALLATION.md)** - Detailed setup instructions
- **[Contributing Guide](CONTRIBUTING.md)** - How to add new agents
- **[SDLC Coverage](docs/SDLC-COVERAGE.md)** - Phase-by-phase coverage map
- **[Best Practices](docs/BEST-PRACTICES.md)** - Agent development guide
- **[Troubleshooting](docs/TROUBLESHOOTING.md)** - Common issues and solutions

---

## 🔄 Updating Agents

Keep your installed agents up to date:

```bash
cd claude-agents-sdlc
./scripts/update-agents.sh
```

This pulls the latest version from the repository and updates all installed agents.

---

## ✅ Benefits for ATC Team

- **⏱️ Massive Time Savings**: 30+ hrs/month per agent (155+ hrs/month projected)
- **📚 Centralized Library**: One repo for all SDLC agents
- **🔍 Easy Discovery**: Browse agents by category and use case
- **🚀 Simple Installation**: One-line install scripts
- **📈 Version Control**: Track improvements via Git
- **🤝 Team Collaboration**: Share and improve together
- **📊 Comprehensive Docs**: Each agent fully documented with success stories
- **🎯 Proven Success**: Real-world examples with measurable results
- **🔧 Framework Agnostic**: Works across any tech stack

---

## 📞 Support

### Getting Help
1. Check [TROUBLESHOOTING.md](docs/TROUBLESHOOTING.md)
2. Review agent-specific README in `agents/<category>/<agent-name>/README.md`
3. Ask in ATC team Slack channel `#claude-agents`

### Reporting Issues
1. Check if issue already exists in GitHub Issues
2. Provide agent name, version, and error details
3. Include steps to reproduce

---

## 📄 License

This project is licensed under the MIT License - see [LICENSE](LICENSE) file for details.

---

## 🙏 Acknowledgments

- **ATC Development Team** - For contributing agents and feedback
- **Claude Code** - For the agent framework and capabilities
- **Enterprise AI Support V4 Project** - For the first success story

---

**Made with 💡 by the ATC Team**

*Transform your SDLC workflow with AI-powered specialized agents - save time, increase quality, ship faster.*

---

## 🚦 Getting Started Checklist

- [ ] Clone repository: `git clone https://github.com/ATC/claude-agents-sdlc.git`
- [ ] Install your first agent: `./scripts/install-agent.sh testing/e2e-tester`
- [ ] Verify installation: `ls ~/.claude/agents/`
- [ ] Try it out in a project: `"Run my E2E tests and fix any failures"`
- [ ] Read success story: [E2E Test Session Example](agents/testing/e2e-tester/examples/e2e-test-session-2025-01.md)
- [ ] Join `#claude-agents` Slack channel
- [ ] Star this repository ⭐

**Welcome to the future of SDLC automation!** 🚀
