# Claude Code OpenSource

Claude Code 开源技能与工具集。

## 📦 技能列表

### md2docx — Markdown 转 Word 文档

将 Markdown 文件一键转换为带格式排版的 Word 文档（.docx），WPS 和 Microsoft Word 均可打开。

- 自动生成目录、标题编号、代码语法高亮
- 跨平台（Windows / macOS / Linux）
- 基于 Pandoc，无运行时依赖

详见 [md2docx/README.md](md2docx/README.md)

## 🚀 安装

将需要的技能目录复制到 `~/.claude/skills/`：

```
~/.claude/skills/
└── md2docx/
    ├── SKILL.md
    ├── scripts/
    │   └── find_pandoc.sh
    └── README.md
```

在 Claude Code 对话中直接说出需求即可触发对应技能。

## 📄 许可证

MIT
