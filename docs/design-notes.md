# 设计说明

本文记录 njust-thesis-template-xelatex 在版式实现上的取舍与原理：为什么某个数值是这个值、某处为什么要打补丁、
哪些宏包不能加载。使用模板不必读本文，但在**改动 `sty/njustthesis.cls` 或 `sty/njust-style.sty`**
之前建议先读一遍，否则很容易在不知不觉中破坏与 Word 样张的对齐。

格式依据：南京理工大学《博士、硕士学位论文撰写格式》（2014 版），
<https://gs.njust.edu.cn/57/08/c13822a87816/page.htm>。

## 1. 总体思路：以"基线距"复刻 Word

学校样张是 Word 文档，其行距模型是"固定值 N 磅"：每一行占据一个高度恒为 N 的行框，
基线落在框内的固定位置，与字号、上下标、行内公式的高矮都无关。LaTeX 的默认模型相反——
`\baselineskip` 是**最小**基线距，遇到高行盒会自动撑开（`\lineskip`）。

因此模板的做法是：**把所有关键的垂直距离都换算成"基线到基线的距离"**，
再用固定行距 + 关掉行间胶退化的方式复刻。

具体手段有三个：

- `\lineskiplimit=-\maxdimen`：关掉"行盒过高则改用 `\lineskip`"的退化，任何行盒都不撑大行距。
  用于摘要、目录、图表目录等要求严格固定行距的地方。
- `\njust@fixbaseline[对齐]{基线距}{行内容}`：另起一行，并使其基线与**上一行的基线**相距定值。
  实现上先记下 `\prevdepth`，`\nointerlineskip` 掐掉自动行间胶，再按 `基线距 − prevdepth − 内容盒高`
  插入 `\vskip`。封面、封二、英文封二、声明页的每一行都是这样排的。
- `\njust@topbaseline{基线距}{行内容}`：页面首行版本，使首行基线距**版心上沿**为定值。
  先排一个零高空盒吃掉 `\topskip`，再按内容盒高补差。

### 1.1 正文固定行距 20bp

学校要求正文小四（12bp）、行距"固定值 20 磅"。麻烦在于 ctexbook 设了
`\baselinestretch = 1.3`，它会在**每一次** `\selectfont` 时乘到 `\f@baselineskip` 上——
直接写 `\baselineskip=20bp` 得到的是 26bp，而且任何一次字体切换（`\songti`、`\zihao` 等）
都会把它重算回去，事后再赋值也不稳。

解法是把**名义**行距设成 `20bp × 10/13`，经 1.3 倍之后恰为 20bp（误差 < 1sp），
于是任何 `\selectfont` 都保持 20bp。这个值绑定在 `\normalsize` 的重定义里，
每次回到正文都会恢复，避免旧模板"一次性设 `\baselineskip`"的脆弱做法。

标题同理：`\njust@wordline{字号}` 取名义行距 `20bp × 10/13`，
使标题行本身也是 20bp 行距——只有这样，"段前 + 20bp = 标题与正文的基线距"这套 Word 语义才成立。

### 1.2 `\topskip` 与每页行数

版心高 243mm = 688.8bp。Word 里固定 20bp 行距的小四首行，基线位于行顶下
`20 − descent 2.2 = 17.8bp`，所以 `\topskip = 17.8bp`。
这样首行基线与 Word 同位，且每页行数

```
1 + floor((688.8 − 17.8) / 20) = 34
```

与 Word 样张的满页 34 行一致。（原先 `\topskip = 12pt` 配 26bp 行距只能排 27 行。）

另外 Word 不会为了填满页面而拉伸页内垂直间距，满页后剩下的 8.8bp 留在页底——
用 `\raggedbottom` 复刻，顺带避免大量 underfull vbox 警告。

### 1.3 页眉页脚位置的折算

Word 设置是"页眉距顶 20mm、页脚距底 20mm"，`geometry` 却是按版心算 `headsep`/`footskip`，
需要折算：

- 页眉小五文字基线距页顶 23.2mm（页眉区顶 20mm + 单倍行 ascent）。fancyhdr 的页眉盒底
  在 `top − headsep` 处，文字基线在盒底上方一个 strut 深度 1.14mm，
  于是 `headsep = 30 − 23.2 − 1.14 = 5.66mm`；页眉横线顶即盒底 24.34mm（样张实测 24.1~24.5mm）。
- 页码基线距页底 20.68mm（页脚区底 20mm + descent），于是 `footskip = 24 − 20.68 = 3.32mm`。

这里有一个坑：fancyhdr 的页脚盒自然高 = `footruleskip`（默认 `0.3 × 20bp = 6bp`）+ 小五 strut 高 8.2bp，
若超过 `footskip`，页码基线会被**托高**。本模板没有页脚横线，故把 `\footruleskip` 置 0。

### 1.4 四级标题的段前段后

Word 样张（docx 实读）里章/节/款标题段落都是"行距固定 20bp + 段前/段后"，
且所有 20bp 行框内基线都在框顶下 17.8bp、框底上 2.2bp。于是**标题前后的基线距恒为
`段前(后) + 20bp`**：章→正文 38bp，节 32/32，款 26/26。

LaTeX 侧用 `\ctexset` 的 `beforeskip`/`afterskip` 复刻，前提是标题行的 `\baselineskip`
也必须是 20bp（见 1.1 的 `\njust@wordline`）。`\zihao` 的行距是 `1.2 × 1.3 = 1.56` 倍字号
（小三 23.4、四号 21.8、小四 18.7bp），会让节前多 1.8bp、款前少 1.2bp。

章标题有个特例：章总在页顶，`\vspace*` 的零高 hrule 先占去 `\topskip` 17.8bp，
再以 20bp 行距接标题基线，于是标题基线距版心顶 = `17.8 + beforeskip + 20`。
样张实测是 34.1bp，反推 `beforeskip = −3.7bp`。
（Word 的"段前 18 磅"在页顶只体现为 `34.1 − 17.8 = 16.3bp`，这里直接对齐样张实测值。）

四级标题（项）学校未规定段前段后，取 0，与正文同为 20bp 行距接排。
`afterskip` 为 0 时 LaTeX 会把标题当作段中标题（run-in），故须显式 `runin=false` 保持独立成行。

### 1.5 伪粗系数统一为 2

宋体（SimSun）与楷体（KaiTi）没有真正的粗体面，`\bfseries` 在 XeLaTeX 下会静默失效。
模板对宋/黑/楷都重新声明并打开 `AutoFakeBold` / `FakeBold`，**系数全文统一为 2**。
fontspec 的默认值 4 太重，封面标题会糊成一团。

封面"博士学位论文"用的 `njust@coverkai` 族、封二底部的 `njust@coversong` 族、
正文黑体 `zhhei` 族都是为此单独声明的。

## 2. 字体集与可选的方正魏碑

`sty/njustthesis.cls` 把中文字体集做成类选项（`windows` / `fandol` / `mac` / `ubuntu`，
默认 `windows`），它同时决定两件事：

1. 传给 `ctexbook` 的 `fontset=`；
2. 模板自己**按名字点名引用**的宋/黑/楷三款字体。

第 2 点不能省：上一节说过，模板要为伪粗重新声明字体族，而 `\setCJKfamilyfont` 必须写出
具体字体名。三个名字集中在 `\njust@songfont` / `\njust@heifont` / `\njust@kaifont` 里：

| 字体集 | 宋 | 黑 | 楷 |
|---|---|---|---|
| `windows` | SimSun | SimHei | KaiTi |
| `fandol` | FandolSong-Regular | FandolHei-Regular | FandolKai-Regular |
| `mac` | Songti SC | Heiti SC | Kaiti SC |
| `ubuntu` | Noto Serif CJK SC | Noto Sans CJK SC | AR PL UKai CN |

实现上有个细节：`\setCJKfamilyfont` 的字体名参数不保证展开宏，
所以经 `\njust@setfamily` 先 `\edef` 展开再调用，否则字体族里记下的会是宏名而不是字体名。

西文字体仍写死 Times New Roman（学校要求），数学字体用 TeX Gyre Termes Math。
在没有 Times New Roman 的系统上 fontspec 会回退，可自行改 `\setmainfont`。

封二顶部"博士学位论文"按样张用**方正魏碑简体**（`FZWBJW.TTF`）。该字体是商用字体，
不随仓库分发，`cls` 用 `\IfFileExists` 判断：文件在就用，不在就回退为当前字体集的楷体加伪粗，
并给出 `\ClassWarningNoLine` 与文档末尾的 `\typeout` 提示。详见 `fonts/README.md`。

## 3. 图表间距：R1~R4

学校样张对图表前后的间距没有规定，模板自己定了一套规则，数值取自 njustPhDRoad 旧模板实测。
R1~R4 只是本模板内部的约定编号，方便在 `sty/njust-style.sty` 的注释里互相指代。

### R1 图题在下、表题在上

位置由 `floatrow` 的 `capposition` **强制**，与 `\caption` 写在环境里的先后无关：

```latex
\floatsetup[figure]{capposition=bottom, captionskip=5bp}
\floatsetup[table]{capposition=top, captionskip=2bp}
```

题名五号，图号/表号后空一格（`labelsep=space`）。

### R2 正文 ↔ 浮动体：只由一个参数给出

无论浮动体落在行间（`[H]`/`[h]`）还是页顶/页底（`[t]`/`[b]`），
浮动体边缘到相邻正文的净空都只由一个参数决定，不再叠加行间胶：

| 位置 | 参数 | 值 | 说明 |
|---|---|---|---|
| 行间 | `\intextsep` | 6bp | 内核默认 14pt；取 6bp 是为了让三张 11.5cm 的曲线图能同页 |
| 页顶/页底 | `\textfloatsep` | 14bp | ≈ 6bp + 一行字高，视觉上与行间浮动体一致 |
| 浮动体相邻 | `\floatsep` | 12bp | |

### R3 题名行距与图题间距

题名行距取五号单倍 13.65bp（`10.5bp × ctex 1.3`）。ctex 默认的 1.56 倍会到 16.4bp，
多行子图题累积起来一页就少排一张图。

`caption` 默认会在题名末尾加一个整行高的支柱（深约 0.3 行 ≈ 4bp），
使图题下缘比字形实际下缘再低约 2bp，故设 `strut=off`，让题名盒高按字形算，
与 Word 里图题段落的行为一致。

图 ↔ 图题 5bp、子图 ↔ 子图题 5bp（旧模板值），表题 ↔ 表 2bp（表题紧贴上框线）。
注意 `floatrow` 接管浮动体之后，`caption` 的 `aboveskip`/`belowskip` 不再生效，
图/表与题名的距离由 `captionskip` 给出。

### R4 浮动体之后的正文首行不补行间胶

这是三处补丁，都用 `etoolbox` 的 `\patchcmd`，且都带失败告警。
不打补丁的话，图题之后会比图之前多出约一行（20bp）的空当。

**R4-a `[H]`**：`floatrow` 的 `\float@endH` 展开为"`\intextsep` + 盒子 + `\intextsep`"，
盒子后的正文首行还会按固定 20bp 行距补行间胶。补一个 `\nointerlineskip`，让盒子后只留 `\intextsep`。

**R4-b `[h]`（含 `htbp` 落在当前位置）**：内核 `\end@float` 在浮动体插入后把 `\prevdepth`
恢复为前一段末行深度，后文首行同样补行间胶。输出例程内部改不了主列表的 `\prevdepth`，
于是用一个标志位：`\@addtocurcol` 真正把浮动体放在当前位置时置位，
`\end@float` 在惩罚项触发输出例程**之后**据此补 `\nointerlineskip`；
被推迟的浮动体不置位，后文照常接前段。

这个补丁只覆盖**段落之间**（前后空一行）的浮动体；写在段落中间的浮动体走 `\vadjust` 分支，不处理。

**R4-c `[t]`**：内核 `\@cflt` 在 `\textfloatsep` 之后 `\unvbox` 正文列，
而正文列开头带着 `\topskip` 撑出的整行空间。减去 `\topskip` 之后，
浮动体底到后文首行基线恰为 `\textfloatsep`。

算法浮动体（ruled 框线样式）属论文专属，在 `sty/custom.sty` 里按同一思路配置：
`floatrow` 的 `thickrule`/`lowrule` 用 `\rule` 画线，会在段落模式里占一行并按行距排布，
使标题与上框线之间多出约 10pt；改用 `\hrule`（纯垂直材料，不产生行间胶），
线与标题、线与算法体之间只留 2pt，与 `float` 宏包的 ruled 样式一致。

## 4. 公式前允许空行

源码里 `\begin{equation}` 前若留了空行，TeX 会另起一段——先排一个只含缩进盒子的空行
（固定行距下即多出 20bp），再加 `\parskip`，且因段前无文字而改用**短**公式间距
（`\abovedisplayshortskip`）。结果是"公式前留空行"和"公式紧接正文"排出来不一样。

模板在进入显示公式环境时，若当前处于垂直模式（说明前面是空行），就：

1. `\vskip-\parskip` 抵消段间距；
2. `\noindent` 去掉缩进（空段不产生空行）；
3. 把 `\abovedisplayshortskip` 临时取为常规的 `\abovedisplayskip`。

第 3 点的改动要在环境结束后恢复——钩子在环境分组之外执行，所以得手动保存/恢复
（`\njust@savedshortskip` + `\ifnjust@dispfix`）。

覆盖的环境：`equation`、`align`、`gather`、`multline`、`flalign`、`alignat` 及其星号版。

**已知限制**：紧接正文时 TeX 会按前一行的实际长度决定用常规间距还是短间距
（前一行短且不与公式重叠时为 0bp）；有空行时前一行已排完、长度信息不可得，
这里一律按常规 5bp 处理。因此前一行占满时两种写法完全一致，前一行很短时"有空行"比"无空行"多 5bp。

## 5. `lineno` 残留保护

`[lineno]` 选项下加载 `lineno` 宏包并在 `\mainmatter` 处 `\linenumbers`。
问题出在**去掉**这个选项之后：上一次编译留下的 `.aux` 里仍有 `lineno` 写入的
`\@LN{行号}{页码}` 记录，命令未定义会报 100 个错误并中止输出（"No pages of output"）。

于是在 `\else` 分支里 `\providecommand\@LN[2]{}`，把它定义为空命令，
切换选项后无需先 `latexmk -C` 也能正常编译。

## 6. 参考文献 gbt7714

GB/T 7714—2025 顺序编码制，BibTeX 方案（zepinglee/gbt7714 v3.0.1，2026-07-20）。
编译链是 `xelatex → bibtex → xelatex ×2`，**不是 biber**。

宏包 `sty/gbt7714.sty` 与样式 `sty/gbt7714-2025-numeric.bst` 随模板分发；
系统 TeX 树里可能装有旧版（v2.x），`latexmkrc` 把 `sty/` 加进 `TEXINPUTS` 与 `BSTINPUTS`
保证优先用模板自带的这一份，换机器也不必先装宏包。

### 6.1 重新生成 .bst

CTAN 包里只有 `gbt7714-bst.dtx`，需要 docstrip 生成：

```bash
xetex gbt7714-bst.ins      # 必须用 xetex（.ins 首行即注明）
```

若误用 8 位的 `tex` 生成，文件里的中文与拼音表会被写成 `^^e7^^ad^^89` 形式。
BibTeX 按**字节数**算长度，页码起讫等会错乱——例如 `1120-1130` 变成 `11-11-`。

### 6.2 宏包选项

未被 gbt7714 识别的选项会转交 natbib：

- `compress` + `mincompress=3`：连续三篇及以上才压缩为起讫（`[9-11]`），两篇仍写作 `[7,8]`。
  宏包默认 `mincompress=2`（`[7-8]`），这里取国标示例之外的常见校规。
- `sort`：同一处的多篇按序号升序排列（`\cite{k3,k1}` → `[1,3]`）。

顺序编码制 + 右上角方括号上标是 gbt7714 v3 的默认引用格式，无需 `numbers`/`super` 选项
（v3 起这两个选项已废弃）。正文里 `\cite` 与 `\supercite` 输出一致，
后者只是别名，保留是为了兼容既有正文。

### 6.3 `\gbtsetup` 的 BST 控制选项

LaTeX 端无法直接给 BibTeX 传参，`\gbtsetup` 会让 `\bibliography` 自动写出
`Dissertation-BSTcontrol.bib`（内含 `@GBT7714BSTCTL` 条目）并一并交给 bibtex 读取。

| 选项 | 值 | 说明 |
|---|---|---|
| `bibpunct` | `half` | 著录项间用半角标点（GB 默认全角逗号/冒号/圆括号） |
| `uppercasefamily` | `false` | 西文姓不全大写（Rui 而非 RUI）。2025 版已取消全大写要求，此为默认值，显式写出备查 |
| `initializepinyin` | `true` | 汉语拼音名缩写为各音节首字母（Rui X T）。2025 版默认 false（宜用全称），学校样张仍用缩写形式，故打开 |
| `checkpinyin` | `true` | 开启拼音检测（默认值，上一条依赖它） |
| `doi` / `url` | `false` | 不著录 DOI 与 URL |

作者数上限沿用宏包默认 `maxbibnames`/`minbibnames = 3`，
即国标的"超过 3 个只著录前 3 个，其后加'等'"。

拼音音节的识别与拆分是 `.bst` 内置的，`.bib` 里保持 Zotero 导出的 `Rui, Xiaoting` 即可，
无需手工拆成 `Xiao Ting`；`Xiao-Ting` 写法得 `Rui X-T`（2025 版国标保留缩写中的连字符）。
西文作者不受影响（`Lloyd-Jones, David` → `Lloyd-Jones D`）。

## 7. 宏包禁忌

导言区（`sty/custom.sty`）不要加载下面这些，它们与模板已加载的宏包冲突：

### 不要加载 `float`

与 `floatrow` 互斥。需要新的浮动体类型请用 floatrow 的 `\DeclareNewFloatType`——
`[H]` 选项同样由 floatrow 提供。

典型例子是"算法"浮动体：`algorithm` 宏包会加载 `float`，所以模板的示例
`sty/custom.sty` **只加载 `algorithmic`**，浮动体本身用

```latex
\DeclareNewFloatType{algorithm}{placement=htbp, fileext=loa, name=算法}
\floatsetup[algorithm]{style=ruled, capposition=top}
```

定义。

### 不要加载 `bm` / `newtxmath`

与 `unicode-math` 冲突。粗体数学符号统一用 `\bm`，模板已经
`\providecommand\bm[1]{\symbf{#1}}` 把它映射到 `\symbf`。

**不要用 `\boldsymbol`**——它在 unicode-math 下会去找不存在的 `texgyretermes-math` 粗体字形，
然后**静默**回退成常规体，错得不显眼。

`\unimathsetup{bold-style=ISO}` 使 `\symbf` 输出粗**斜**体（"黑斜体"），
符合国内工科的矢量/矩阵记法。

### 其他已加载的宏包

`ctexbook`、`geometry`、`amsmath`+`amsthm`+`mathtools`、`unicode-math`、`graphicx`、
`booktabs`+`array`+`tabularx`+`multirow`+`makecell`、`caption`+`subcaption`、`floatrow`、
`tocloft`、`fancyhdr`、`gbt7714`(natbib)、`lineno`、`hyperref`、`cleveref`、`etoolbox`，
导言区不要重复加载。

## 8. 其他实现细节

- **表内文字五号**：用 `\AtBeginEnvironment{tabular}` 钩子实现。封面/封二等版式页的
  布局表格通过 `\njust@rawtabletrue`（局部）豁免这个钩子。
- **真空白背页**：双面下由 `\cleardoublepage` 插入的空白背页重定义为无页眉页脚。
- **目录条目行距**：条目行距固定 20bp 必须设在 `\@starttoc` 的**外层组**，
  因为 tocloft 条目的 `\par` 落在 `cftXfont` 字体组之外，
  且 ctex 的 `\baselinestretch = 1.3` 会放大 `\selectfont` 的行距。
- **"目录"自身列入目录**：`\njusttableofcontents` 里 `\addcontentsline`，
  由此生成 PDF 书签，主文件不必再写 `\pdfbookmark`。
  同理"图表目录"、摘要、致谢、参考文献、附录都走 `\njustchapter` 统一处理。
- **`\tableofcontents` 不可用**：tocloft/ctex 在文档开始时会抢回它的定义，
  模板另起名 `\njusttableofcontents` 绕开争夺。
- **图/表目录条目前缀**：`\cftfigpresnum{图~}` / `\cfttabpresnum{表~}`，编号盒宽 4em
  （小四下 48bp），容得下"图 10.12"，题名在此对齐，等效于 Word 的制表位。
  `\ctexset{chapter/lofskip=0pt, chapter/lotskip=0pt}` 去掉 ctexbook 在每章开头
  向 lof/lot 写入的 10pt 空隙。
- **带圈数字 ①～⑳**：默认按西文处理，落到 Times New Roman，其 Bold 字形缺字，
  图内 `\bfseries` 标注会丢字。`sty/custom.sty` 用
  `\xeCJKDeclareCharClass{CJK}{"2460 -> "2473}` 把它们归入 CJK 字符类，交给中文字体渲染。
- **书脊竖排**：整页装进高度恰为 `\textheight` 的 vbox。盒高不小于 `\topskip` 时首行顶齐版心上沿，
  `\boxmaxdepth=0` 把末行深度并入盒内，使末字墨迹落在版心下沿。
- **英文封二题目盒**：按 `[t]`/`[b]` 两种基线各排一份，两者高度差 = `(行数−1) × 25.3bp`，
  用来把"距题目**末**行的间距"折算回"距题目**首**行基线的距离"，
  这样题目折成几行都不影响后续各行的位置。

## 9. 已知可微调项（低优先级）

- 页眉/页脚到纸边的精确 20mm：由 `geometry` 的 `headsep`/`footskip` 控制，可按需微调。
- `cleveref` 生成的"式 (1.1)"中西文括号间距，可按需定制 `\crefformat`。
- 摘要的关键词与正文之间，学校样张附件 2.6 实为 2 行空行，模板有意收窄为 1 行。
