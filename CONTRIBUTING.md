# Contributing | 贡献指南

Thank you for considering contributing to GitHub Copilot CLI Agent Studios!
感谢你考虑为本项目贡献！

## How to Contribute | 如何贡献

### Reporting Issues | 报告问题

- Use GitHub Issues for bugs and feature requests
- Include clear reproduction steps for bugs
- Tag issues appropriately (bug, enhancement, documentation)

### Pull Requests | 提交 PR

1. Fork the repository
2. Create a feature branch: `git checkout -b feat/your-feature`
3. Make your changes
4. Commit with conventional commits: `feat:`, `fix:`, `docs:`
5. Push and create a PR against `main`

### Adding New Roles | 添加新角色

Place role files in the appropriate tier directory:
- `studio/roles/tier1-directors/` — strategic decision makers
- `studio/roles/tier2-leads/` — domain owners
- `studio/roles/tier3-specialists/` — execution specialists

### Adding New Skills | 添加新技能

Create a markdown file in `studio/workflows/skills/` with:
- YAML frontmatter (name, description, category, priority, phase)
- 目的 (Purpose)
- 执行步骤 (Steps)
- 输入/输出 (Input/Output)

### Adding New Rules | 添加新规则

Create a markdown file in `studio/rules/` with:
- YAML frontmatter specifying `paths:` glob patterns
- Clear standards with examples (correct and incorrect)

## Code of Conduct | 行为准则

Be respectful, inclusive, and constructive in all interactions.
在所有互动中保持尊重、包容和建设性。
