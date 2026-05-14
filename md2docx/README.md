# md2docx — Markdown to Word Converter

将 Markdown 文件一键转换为带格式排版的 Word 文档（.docx），WPS 和 Microsoft Word 均可打开。

## 效果预览

输入：标准 Markdown 文件（含标题、表格、代码块、图片引用）

输出：格式化 Word 文档，包含：
- ✅ 自动目录（打开后右键目录 → 更新域）
- ✅ 标题自动编号（1 / 1.1 / 1.1.1）
- ✅ 代码语法高亮（tango 配色）
- ✅ 表格完整保留
- ✅ 中文语言适配

## 依赖

[Pandoc](https://pandoc.org/) ≥ 3.0（约 40MB）

首次使用时会自动检测，未安装则引导安装：

| 平台 | 安装命令 |
|------|---------|
| Windows | `winget install --id JohnMacFarlane.Pandoc --silent` |
| macOS | `brew install pandoc` |
| Linux | `sudo apt install pandoc -y` |

## 安装

将 `md2docx/` 目录放入 Claude Code 的 skills 目录：

```
~/.claude/skills/md2docx/
├── SKILL.md
├── scripts/
│   └── find_pandoc.sh
└── README.md
```

## 使用方式

在 Claude Code 对话中直接说出需求即可触发，例如：

> "帮我把 project-doc.md 转成 Word"

> "把这个方案文档导出为 docx，放桌面"

> "把所有 specs 文件夹下的 md 都转成 Word"

Skill 会自动完成：查找 Pandoc → 确认参数 → 转换 → 告知输出位置。

## 转换参数

| 参数 | 作用 | 默认 |
|------|------|------|
| `--toc` | 生成目录 | 开启 |
| `--number-sections` | 标题自动编号 | 开启 |
| `--syntax-highlighting=tango` | 代码语法高亮 | 开启 |
| `-V lang=zh-CN` | 中文适配 | 开启 |
| `--reference-doc=<path>` | 自定义 Word 模板 | 可选 |

### 自定义模板

如需控制输出样式（字体、颜色、页边距），可创建参考模板：

1. 用 WPS/Word 新建文档，调整好标题/正文样式
2. 另存为 `template.docx`
3. 转换时说"用 template.docx 做模板"

## 技术架构

```
用户输入 "转换 xxx.md"
  → Claude Code 匹配 md2docx skill
  → find_pandoc.sh 定位/安装 Pandoc
  → pandoc CLI 执行转换
  → 返回输出文件路径
```

纯命令行转换，无运行时依赖，不修改原始文件。

## 适用场景

- 技术方案文档 → 交付给客户的 Word 文档
- API 文档 / README → 可打印的格式文档
- 会议纪要 / 周报 → 排版规范的正式文件
- 任意 .md 文件 → .docx 格式

## 许可证

MIT
