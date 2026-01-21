# Claude Code Global Skills

Claude Code 全局 Skills 集合，基于 [snarktank/ralph](https://github.com/snarktank/ralph) 修改优化。

## Skills 列表

| Skill | 描述 | 触发词 |
|-------|------|--------|
| `/prd` | 生成产品需求文档 (PRD) | `create a prd`, `write prd for`, `plan this feature` |
| `/ralph` | 将 PRD 转换为 Ralph JSON 格式 | `convert this prd`, `turn this into ralph format`, `ralph json` |

## 快速安装

```bash
# 克隆仓库
git clone https://github.com/YOUR_USERNAME/claude-code-skills.git
cd claude-code-skills

# 运行安装脚本
./install.sh
```

## 手动安装

```bash
# 创建 skills 目录
mkdir -p ~/.claude/skills

# 复制 skills
cp -r skills/prd ~/.claude/skills/
cp -r skills/ralph ~/.claude/skills/
```

## 使用流程

### 1. 创建 PRD

在 Claude Code 中输入：
```
/prd 我要实现一个用户登录功能
```

Claude 会：
1. 询问 3-5 个澄清问题（带选项）
2. 生成结构化 PRD 文档
3. 保存到 `tasks/prd-[feature-name].md`

### 2. 转换为 Ralph 格式

```
/ralph 把 tasks/prd-user-login.md 转换为 prd.json
```

输出到：`scripts/ralph/prd.json`

### 3. 设置项目 Ralph 脚本（首次）

```bash
# 在项目根目录执行
mkdir -p scripts/ralph

# 从原始 ralph 仓库获取脚本
curl -o scripts/ralph/ralph.sh https://raw.githubusercontent.com/snarktank/ralph/main/ralph.sh
curl -o scripts/ralph/CLAUDE.md https://raw.githubusercontent.com/snarktank/ralph/main/CLAUDE.md

chmod +x scripts/ralph/ralph.sh
```

### 4. 运行自动化循环

```bash
./scripts/ralph/ralph.sh --tool claude 10
```

## 工作原理

```
┌─────────────┐     ┌─────────────┐     ┌─────────────┐
│   /prd      │ ──▶ │   /ralph    │ ──▶ │  ralph.sh   │
│ 生成需求文档 │     │ 转换为 JSON  │     │ 自动执行循环 │
└─────────────┘     └─────────────┘     └─────────────┘
       │                   │                   │
       ▼                   ▼                   ▼
tasks/prd-xxx.md  scripts/ralph/prd.json   自动完成任务
```

## 文件结构

```
~/.claude/skills/
├── prd/
│   └── SKILL.md      # PRD 生成器
└── ralph/
    └── SKILL.md      # PRD 转换器

your-project/
├── tasks/
│   └── prd-xxx.md    # PRD 文档
└── scripts/ralph/
    ├── ralph.sh      # 执行脚本
    ├── CLAUDE.md     # Agent 指令
    ├── prd.json      # 任务定义
    └── progress.txt  # 进度记录
```

## 注意事项

### Ralph 适合的场景
- 代码编写、重构
- UI 组件开发
- API 开发
- 简单的测试运行

### Ralph 不适合的场景
- 长时间模型训练（不会等待）
- 需要人工交互的任务
- 需要外部服务响应的任务

### 任务大小建议
每个 User Story 应该能在一个 Claude Code 上下文窗口内完成：
- 添加一个数据库字段
- 创建一个 UI 组件
- 实现一个 API 端点
- 添加一个过滤功能

**不要**创建太大的任务如"实现整个用户系统"，应该拆分为多个小任务。

## 修改说明

相比原版 ralph skills 的修改：
- `/ralph` skill: 明确指定输出路径为 `scripts/ralph/prd.json`

## 致谢

- 原始 Ralph 项目：[snarktank/ralph](https://github.com/snarktank/ralph)

## License

MIT
