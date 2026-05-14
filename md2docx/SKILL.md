---
name: md2docx
description: 将 Markdown 文件转换为带格式排版的 Word 文档（.docx），使用 Pandoc 引擎。当用户提到 markdown 转 word、md 转 docx、转换文档格式、生成 WPS 文档、导出为 Word 时触发。适用于任何 .md 文件的格式转换需求。
---

# md2docx — Markdown 转 Word 文档

使用 Pandoc 将 Markdown 文件转换为格式完整的 Word (.docx) 文档，WPS 和 Microsoft Word 均可打开。

## 工作流程

### 第 1 步：定位 Pandoc

运行 `scripts/find_pandoc.sh` 查找 Pandoc。如果找到，记下路径供后续使用。如果未找到，进入第 2 步。

### 第 2 步：安装 Pandoc（仅当未找到时）

告知用户需要安装 Pandoc（约 40MB，一次安装永久使用），然后按平台执行安装命令：

**Windows：**
```bash
winget install --id JohnMacFarlane.Pandoc --silent
```

**macOS：**
```bash
brew install pandoc
```

**Linux（Debian/Ubuntu）：**
```bash
sudo apt install pandoc -y
```

安装完成后重新运行第 1 步确认。

### 第 3 步：确认转换参数

向用户确认：
- **输入文件**：Markdown 文件的完整路径（必填）
- **输出路径**：.docx 文件的输出路径，默认与输入同目录、同文件名、.docx 后缀
- **附加选项**（可多选）：
  - `--toc` 自动生成目录（默认开启）
  - `--number-sections` 标题自动编号（默认开启）
  - `--syntax-highlighting=tango` 代码语法高亮（默认开启）
  - `--reference-doc=<path>` 使用自定义 Word 模板

### 第 4 步：执行转换

```bash
<pandoc路径> \
  "输入文件.md" \
  -o "输出文件.docx" \
  --toc \
  --number-sections \
  --syntax-highlighting=tango \
  -f markdown \
  -t docx \
  -V lang=zh-CN
```

如果用户指定了参考模板，追加 `--reference-doc="模板路径.docx"`。

### 第 5 步：验证并告知

用 `ls -lh` 确认输出文件已生成，告知用户：
- 文件完整路径
- 文件大小
- 建议：用 WPS 打开后，右键目录区域 → 更新域，可刷新页码

## 参考模板

用户可提供自定义 `.docx` 作为参考模板来控制输出样式（字体、字号、颜色、页边距等）。创建方式：

1. 用 WPS/Word 调整好样式，另存为 `template.docx`
2. 转换时加入 `--reference-doc=template.docx`

## 注意事项

- Pandoc 转换是一次性、确定性的操作，不修改原始 Markdown 文件
- 如果 Markdown 中包含图片引用，确保图片路径在转换时可访问
- 代码块语言标注（如 ` ```javascript `）会被正确识别并高亮
