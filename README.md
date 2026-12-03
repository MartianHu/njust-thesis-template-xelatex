# njust-thesis-template-xelatex —— 南京理工大学博士学位论文 XeLaTeX 模板

按学校《博士、硕士学位论文撰写格式》样张逐项复刻 Word 版式的现代 XeLaTeX 模板，
克隆下来 `latexmk -xelatex` 一条命令就能编出一份 27 页的完整样张。

<p align="center">
  <img src="docs/img/cover.png" width="30%" alt="封面">
  <img src="docs/img/body.png" width="30%" alt="正文（图与公式）">
  <img src="docs/img/refs.png" width="30%" alt="参考文献">
</p>

![License: LPPL 1.3c](https://img.shields.io/badge/code-LPPL%201.3c-blue)
![Docs: CC BY 4.0](https://img.shields.io/badge/docs-CC%20BY%204.0-lightgrey)
![TeX Live 2025+](https://img.shields.io/badge/TeX%20Live-2025%2B-green)

## 特点

- **版式按 Word 样张逐项复刻，不是「看着差不多」**：正文小四、固定行距 20bp，四级标题的段前段后、
  目录点导线密度、图表题注、页眉页脚均按样张实测值设定；每个数值的来历见 [`docs/design-notes.md`](docs/design-notes.md)。
- **一条命令编译**：`latexmk -xelatex` 得到 27 页完整样张（TeX Live 2025+，XeLaTeX + BibTeX）。
- **参考文献零配置**：随模板分发 gbt7714 **v3.1.2** 与 GB/T 7714—2025 的 `.bst`，
  `latexmkrc` 把 `sty/` 前置到 `TEXINPUTS` / `BSTINPUTS`，系统里装着旧版也不影响；
  条目与正文同为**小四 + 固定 20bp**。
- **附录支持**：`\appendix` 后附录按「附录A：题目」编次，标题、目录行、页眉、公式号 `(A.1)` 同一口径；
  只有一份附录时还有两种写法可选（见[常见问题](#常见问题)）。
- **匿名送审开箱可用**：类选项 `[blind]` 自动把封面作者与导师留白、致谢与成果附录切到 `_blind` 版本，
  **正文文件不用改**。
- **跨平台字体**：默认用 Windows 系统字体，`[fandol]` / `[mac]` / `[ubuntu]` 切换到对应字体集；
  商用字体（方正魏碑）不入库，缺失时自动回退并在日志提示。
- **改动有据可查**：设计说明记录每个数值的来历，以及改 `cls` / `sty` 前需要知道的坑。

## 环境要求

- **TeX Live 2025+**（MacTeX 同版本亦可），编译链 **XeLaTeX + BibTeX**（不是 biber）。
- **中文字体**：Windows 用自带的宋/黑/楷/仿宋，开箱即用；
  其他平台加类选项 `[fandol]`（TeX Live 自带的开源中文字体，Linux / macOS / Overleaf / CI 都能编），
  或 `[mac]` / `[ubuntu]` 用系统字体。
- **西文字体**：Times New Roman（学校要求）。没有这款字体的系统上 fontspec 会自动回退，
  也可自行改 `sty/njust-style.sty` 里的 `\setmainfont`。
- **方正魏碑简体**（可选）：封二"博士学位论文"字样按样张用这款字体。它是商用字体，
  不随仓库分发；缺失时自动回退为楷体伪粗并在日志里提示。见 [`fonts/README.md`](fonts/README.md)。

参考文献宏包 `gbt7714`（v3.1.2）与 GB/T 7714—2025 样式 `.bst` 已随模板放在 `sty/`，**不需要额外安装**。

## 快速开始

```bash
git clone https://github.com/MartianHu/njust-thesis-template-xelatex.git   # 或 Gitee 镜像：
# git clone https://gitee.com/Snanic/njust-thesis-template-xelatex.git
cd njust-thesis-template-xelatex
latexmk -xelatex          # 默认目标就是 Dissertation.tex
```

得到 `Dissertation.pdf`，27 页样张：封面 / 书脊 / 中文封二 / 英文封二 / 声明 /
中英文摘要 / 目录 / 图表目录 / 两章示例正文 / 总结与展望 / 致谢 / 参考文献 / 附录。

也可以手动四步：

```bash
xelatex Dissertation
bibtex  Dissertation
xelatex Dissertation
xelatex Dissertation
```

## 写自己的论文

本仓库的定位是**模板**，不承载任何一篇具体论文。把整个仓库复制到一个新目录，
在新目录里改，本仓库保持干净：

```bash
cp -r njust-thesis-template-xelatex my-thesis
cd my-thesis && rm -rf .git && git init
```

然后：

1. **元数据**：改 `Dissertation.tex` 开头的元数据区——题名、作者、导师、学位与学科、时间。
   `title` 是完整题目（页眉、书签用）；`titletop`/`titlebottom` 是封面分行
   （各占一条下划线，一行排得下就把 `titlebottom` 留空）。
2. **正文**：把 `chap/` 里的示例章替换或增补为自己的 `N_名.tex`（数字前缀定顺序，
   如 `1_introduction.tex`、`2_模型.tex`、`7_conclusion.tex`、`8_thanks.tex`），
   并在 `Dissertation.tex` 里逐个 `\input`。结论作为最后一章。
3. **参考文献**：把 `bib/refs.bib` 换成自己的库，同步主文件末尾的
   `\bibliography{bib/refs}`（BibTeX 写法，不带 `.bib` 后缀，多个库用逗号分隔）。
4. **图**：位图/矢量图放 `figures/chapN/`，章节里写相对 `figures/` 的路径，
   例如 `\includegraphics[width=0.8\textwidth]{chap2/hinge.pdf}`；
   TikZ 源码放 `figures/tikz/chapN-描述.tex`，每个文件是一个裸 `tikzpicture`
   （不带 `figure` 环境、不带 `\caption`），章节里用
   `\begin{figure}\resizebox{\textwidth}{!}{\input{figures/tikz/chap3-xxx}}\caption{…}\end{figure}` 引入。
5. **宏包与自定义命令**：只改 `sty/custom.sty`，**不要动 `sty/njustthesis.cls` 与
   `sty/njust-style.sty`**（那里是通用版式）。随模板附的示例 `custom.sty` 已含
   tikz、listings（JSON 高亮）、算法浮动体、enumitem、placeins 与 `\code` 命令，按需增删。
   需要 UML 类图请自行下载 `tikz-uml.sty` 放进 `sty/`，再取消 `custom.sty` 里那行注释。

目录结构：

```
Dissertation.tex      主控：前置/主体/结尾骨架 + 论文元数据 + 载入 sty/custom.sty
latexmkrc             latexmk 配置（xelatex + bibtex；默认目标 Dissertation.tex）
sty/
  njustthesis.cls     文档类：封面/封二/声明/摘要机制、元数据接口、类选项
  njust-style.sty     版式核心：边距/行距/四级标题/caption/目录/页眉/参考文献/超链接
  custom.sty          论文专属宏包与自定义命令的示例，按自己论文增删
  gbt7714.sty              [第三方] 参考文献宏包（zepinglee/gbt7714 v3.1.2）
  gbt7714-2025-numeric.bst [第三方] GB/T 7714—2025 顺序编码制样式（由 .ins 以 xetex 生成）
chap/                 文件名数字前缀即章节顺序
  0_abstract.tex      中文摘要 + 关键词 / 英文摘要 + keywords
  1_introduction.tex  示例正文：多级标题、段落式列表、文献引用
  2_photocatalysis-membrane.tex   示例正文：四级标题、图、表、公式、交叉引用
  7_conclusion.tex    总结与展望（工作总结 / 主要创新点 / 展望）
  8_thanks.tex        致谢（8_thanks_blind.tex 为匿名版）
  9_appendix.tex      附录：攻读学位期间成果（9_appendix_blind.tex 为匿名版）
bib/refs.bib          示例文献库
figures/
  logo/               校徽（njust.pdf / njust.eps）
  chap2/              第 2 章示例图
fonts/                方正魏碑简体放这里（可选，不入库）
docs/design-notes.md  设计说明：版式实现原理与改动注意事项
```

## 类选项

写法 `\documentclass[选项1,选项2]{sty/njustthesis}`，可组合。

| 选项 | 作用 |
|---|---|
| `blind` | 匿名送审 |
| `lineno` | 正文起逐行标行号，供审阅批注用；定稿去掉 |
| `fandol` | 中文字体集改用 TeX Live 自带的开源 Fandol 字体 |
| `mac` | 中文字体集改用 macOS 系统中文字体（Songti/Heiti/Kaiti SC） |
| `ubuntu` | 中文字体集改用 Ubuntu 系统中文字体（Noto CJK / AR PL UKai） |

不写字体集选项时默认 `windows`。

**关于 `blind`**：封面、封二、英文封二的作者与导师姓名留白，导师职称隐去；
致谢与附录在主文件里用 `\blindinput{chap/8_thanks}`、`\blindinput{chap/9_appendix}` 引入，
`[blind]` 下自动改读同名加 `_blind` 后缀的文件。模板已附两份：
`8_thanks_blind.tex` 只留标题、正文空；`9_appendix_blind.tex` 按学校匿名要求，
论文只写"第一作者，期刊名，年份. (SCI 几区)"，专利只写项数，科研只写项目类别。
去掉 `[blind]` 即恢复正常版本，**正文文件无需改动**。

## 常见问题

**编译日志里出现 `fonts/FZWBJW.TTF (FZWeiBei) not found`**
方正魏碑简体缺失，封二标题已自动回退为楷体伪粗，排版位置与行距不变，只是字形不同。
要与学校样张完全一致就把 `FZWBJW.TTF` 放进 `fonts/`，见 [`fonts/README.md`](fonts/README.md)。

**gbt7714 版本冲突**
系统 TeX 树里若装有旧版 gbt7714（v2.x），著录格式会不对。
`latexmkrc` 已把 `./sty//` 前置到 `TEXINPUTS` 与 `BSTINPUTS`，保证优先用模板自带的 v3.1.2。
**用 `latexmk` 编译**即可（直接跑 `xelatex`/`bibtex` 时这两个环境变量不生效）。

**参考文献按 2025 版国标著录**
模板随附的 `.bst` 已按 GB/T 7714—2025：预印本用 `@preprint`，输出 `[PP/OL]`，
需 `date`（创建日期）、`url`、`urldate`（引用日期）；软件/手册类用 `@book` 得 `[M]`，
不要用 `@manual`（会输出成 `[R]` 报告）；`@standard` 得 `[S]`；
网页类 `[EB/OL]` 同样必须带 `urldate`，否则 BibTeX 会在 `.blg` 里报 `empty urldate`。

**附录怎么写**
多份附录：`\appendix` 之后照常 `\chapter{题目}`，得「附录A：题目」「附录B：题目」，
目录行、页眉、公式号 `(A.1)` 与之一致。只有一份时有两种写法：

- 要「附录：题目」（带冒号、不带字母）：`\appendix` 之后紧跟 `\ctexset{appendix/number={}}`；
- 要旧模板那种无编号的「附录」：不用 `\appendix`，直接 `\njustchapter{附录}`
  （示例正文的成果附录即此写法）。

两种写法的标题、目录行、页眉、公式号实测结果见 `sty/njust-style.sty` 的附录块注释。

**不要加载 `float` / `bm` / `newtxmath`**
`float` 与模板已加载的 `floatrow` 互斥——要新的浮动体类型请用 floatrow 的
`\DeclareNewFloatType`（`[H]` 也由 floatrow 提供）。
`bm` / `newtxmath` 与 `unicode-math` 冲突——粗体数学符号统一用 `\bm`（模板已映射到 `\symbf`），
**不要用 `\boldsymbol`**，它在 unicode-math 下会静默回退成常规体。

**公式前可以留空行**
源码里 `\begin{equation}` 前留不留空行，排出来是一样的（模板已处理）。
唯一例外：前一行很短时，"有空行"会比"无空行"多 5bp。

**切换 `lineno` 后报一大堆错**
已自动处理。去掉 `[lineno]` 后 `.aux` 里残留的 `\@LN` 记录会被定义成空命令，
不用先 `latexmk -C`。

**章标题想居中**
模板默认**居左**（依学校原文）。要居中就把 `sty/njust-style.sty` 里
`chapter/format` 的 `\raggedright` 改成 `\centering`。

**引用怎么写**
图/表/式用 `\cref{key}`，得"图1.1 / 表2.1 / 式(1.1)"；
参考文献用 `\cite{key}` 或 `\supercite{key}`（后者是前者的别名），
都输出右上角方括号顺序码，同处多篇按序号升序、连续三篇及以上压缩为起讫，如 `[1-4,6,15]`。

**英文文献里的中国作者**
`.bib` 里保持 Zotero 导出的 `Rui, Xiaoting` 即可，著录自动得 `Rui X T`，不需要额外配置。

## 格式依据

南京理工大学《博士、硕士学位论文撰写格式》（2014 版）：
<https://gs.njust.edu.cn/57/08/c13822a87816/page.htm>。
学校原始文件本身不随本仓库分发，请自行从上述页面下载。

版式实现的原理、各处数值的来历、以及改动 cls/sty 前需要知道的坑，见
[`docs/design-notes.md`](docs/design-notes.md)。

## 许可

- **代码**（`sty/njustthesis.cls`、`sty/njust-style.sty`、`sty/custom.sty`、`latexmkrc`）：
  [LaTeX Project Public License v1.3c](LICENSE) 或更新版本。
- **文档与示例**（`README.md`、`CHANGELOG.md`、`docs/`、`chap/`、`bib/refs.bib`）：
  [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/)。
- **第三方文件**（`sty/gbt7714.sty`、`sty/gbt7714-2025-numeric.bst`）：保留其原有许可。

详见 [`LICENSE`](LICENSE)。

## 致谢

- [zepinglee/gbt7714-bibtex-style](https://github.com/zepinglee/gbt7714-bibtex-style)
  —— 参考文献的 GB/T 7714 实现（LPPL），本模板直接分发其 **v3.1.2** 的 `.sty` 与 `.bst`。
- [dongwang881107/njustPhDRoad](https://github.com/dongwang881107/njustPhDRoad)
  —— 南理工旧版论文模板，本模板的前身。图表间距、算法浮动体样式等若干实测数值沿用自它。
- [Qxxx1xx (Zhengquan Liu)](https://github.com/Qxxx1xx)
  —— 曾把旧模板修改得更贴近学校 Word 样张，本模板受益于那一轮改动。
- **校徽** `figures/logo/njust.pdf`、`njust.eps` 版权归**南京理工大学**所有，
  随模板提供仅为方便本校学生排版学位论文，不得用于其他用途。
- **示例正文与示例图**（`chap/` 各章、`figures/chap2/reactor-schematic.png`）取自学校
  《博士、硕士学位论文撰写格式》附件样例（题目《膜分离光催化组合工艺的研究》），
  **人名为虚构**，仅用于演示排版，不代表真实研究工作。

## 更新日志

见 [`CHANGELOG.md`](CHANGELOG.md)。当前版本 **v1.1.0**（2026-12-03）。
