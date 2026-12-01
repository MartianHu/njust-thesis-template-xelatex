% !TEX root = ../Dissertation.tex
%%%%% ==========================================================================
%%  njustthesis.cls  —— 南京理工大学博士学位论文模板（现代实现）
%%  Target : TeX Live 2025+ / XeLaTeX + BibTeX
%%  Base   : ctexbook
%%  version: v1.0.0 (2026-09-20)
%%  说明   : 格式依据：南京理工大学《博士、硕士学位论文撰写格式》（2014 版），
%%           https://gs.njust.edu.cn/57/08/c13822a87816/page.htm
%%
%%  Copyright (C) 2026 MartianHu
%%  Released under the LaTeX Project Public License v1.3c or later
%%%%% ==========================================================================
\NeedsTeXFormat{LaTeX2e}[2022/06/01]
\ProvidesClass{sty/njustthesis}[2026/09/20 v1.0.0 NJUST PhD thesis, modern XeLaTeX]

%% -------- 类选项 --------
%% [blind]  匿名送审：封面/封二/英文封二的作者与导师姓名留白、导师职称隐去；致谢、附录等由主文件用
%%          \blindinput{chap/8_thanks} 引入，此时自动改用 chap/8_thanks_blind.tex
\newif\ifnjust@blind \njust@blindfalse
\DeclareOption{blind}{\njust@blindtrue}
%% [lineno] 审阅用：正文起逐行标行号（实现见 njust-style.sty；定稿去掉此选项）
\newif\ifnjust@lineno \njust@linenofalse
\DeclareOption{lineno}{\njust@linenotrue}
%% [windows]/[fandol]/[mac]/[ubuntu] 中文字体集，默认 windows。
%% 该选项同时决定：(a) 传给 ctexbook 的 fontset=；(b) 本模板按名字点名引用的
%% 宋/黑/楷三款字体（封面、封二、声明页、目录、标题等处的伪粗声明都要指名字体文件）。
%% fandol 用 TeX Live 自带的开源字体，Linux/macOS/Overleaf/CI 上无需安装商业字体即可编译。
\def\njust@fontset{windows}
\DeclareOption{windows}{\def\njust@fontset{windows}}
\DeclareOption{fandol}{\def\njust@fontset{fandol}}
\DeclareOption{mac}{\def\njust@fontset{mac}}
\DeclareOption{ubuntu}{\def\njust@fontset{ubuntu}}
%% 其余选项透传给 ctexbook
\DeclareOption*{\PassOptionsToClass{\CurrentOption}{ctexbook}}
\ProcessOptions\relax

%% -------- 字体集对应的宋/黑/楷字体名 --------
%% 本模板多处需要按名字重新声明字体（开 AutoFakeBold/FakeBold，因为宋体/楷体通常
%% 没有真正的粗体面），故把三款字体名集中在这里，随 \njust@fontset 切换。
\def\njust@fontsetwindows{windows}
\def\njust@fontsetfandol{fandol}
\def\njust@fontsetmac{mac}
\ifx\njust@fontset\njust@fontsetfandol
  \def\njust@songfont{FandolSong-Regular}
  \def\njust@heifont{FandolHei-Regular}
  \def\njust@kaifont{FandolKai-Regular}
\else\ifx\njust@fontset\njust@fontsetmac
  \def\njust@songfont{Songti SC}
  \def\njust@heifont{Heiti SC}
  \def\njust@kaifont{Kaiti SC}
\else\ifx\njust@fontset\njust@fontsetwindows
  \def\njust@songfont{SimSun}
  \def\njust@heifont{SimHei}
  \def\njust@kaifont{KaiTi}
\else  % ubuntu
  \def\njust@songfont{Noto Serif CJK SC}
  \def\njust@heifont{Noto Sans CJK SC}
  \def\njust@kaifont{AR PL UKai CN}
\fi\fi\fi

%% -------- 载入基类 --------
%% UTF8、A4、正文小四(zihao=-4)、双面、每章右页起(openright)
%% fontset 由上面的类选项决定（默认 windows：Windows 自带 宋/黑/楷/仿宋）
\LoadClass[UTF8,a4paper,zihao=-4,fontset=\njust@fontset,twoside,openright]{ctexbook}

%% -------- 载入版式与参考文献配置（所有宏包在此加载）--------
\RequirePackage{sty/njust-style}

%%%%% ==========================================================================
%%  论文元数据命令（在 Dissertation.tex 中赋值）
%%%%% ==========================================================================
\newcommand\njust@define[2]{\expandafter\def\csname njust@#1\endcsname{#2}}
%% 逐项声明：\<key>{值}
\newcommand\classification[1]{\njust@define{classification}{#1}}
\newcommand\confidential[1]{\njust@define{confidential}{#1}}
\newcommand\UDC[1]{\njust@define{UDC}{#1}}
\renewcommand\title[1]{\njust@define{title}{#1}}
%% 封面题目分两行书写（固定两条下划线）；titlebottom 可为空，此时封面第二条为空线、封二只排一行
\newcommand\titletop[1]{\njust@define{titletop}{#1}}
\newcommand\titlebottom[1]{\njust@define{titlebottom}{#1}}
%% 书脊竖排题目（默认同 title）
\newcommand\spinetitle[1]{\njust@define{spinetitle}{#1}}
\newcommand\titleEN[1]{\njust@define{titleEN}{#1}}
\renewcommand\author[1]{\njust@define{author}{#1}}
\newcommand\authorEN[1]{\njust@define{authorEN}{#1}}
\newcommand\advisor[1]{\njust@define{advisor}{#1}}
\newcommand\advisortitle[1]{\njust@define{advisortitle}{#1}}
\newcommand\advisorEN[1]{\njust@define{advisorEN}{#1}}
\newcommand\coadvisor[1]{\njust@define{coadvisor}{#1}}
\newcommand\coadvisortitle[1]{\njust@define{coadvisortitle}{#1}}
\newcommand\coadvisorEN[1]{\njust@define{coadvisorEN}{#1}}
\newcommand\coadvisorlabelEN[1]{\njust@define{coadvisorlabelEN}{#1}}  % 如 Assoc. Prof.
\newcommand\degreetype[1]{\njust@define{degreetype}{#1}}     % 学位类别，如 工学博士
\newcommand\degreeheader[1]{\njust@define{degreeheader}{#1}}  % 页眉学位字样，如 博士学位论文
\newcommand\major[1]{\njust@define{major}{#1}}
\newcommand\majorEN[1]{\njust@define{majorEN}{#1}}
\newcommand\researchfield[1]{\njust@define{researchfield}{#1}}
\newcommand\submitdate[1]{\njust@define{submitdate}{#1}}
\newcommand\submitdateEN[1]{\njust@define{submitdateEN}{#1}}
\newcommand\school[1]{\njust@define{school}{#1}}
\newcommand\schoolEN[1]{\njust@define{schoolEN}{#1}}

%% 缺省值（防止未赋值时报错）
\njust@define{classification}{}\njust@define{confidential}{}\njust@define{UDC}{}
\njust@define{title}{（论文题目）}\njust@define{titleEN}{(English Title)}
\njust@define{titletop}{（论文题目）}\njust@define{titlebottom}{}
\njust@define{spinetitle}{（论文题目）}
\njust@define{author}{（作者姓名）}\njust@define{authorEN}{(Author)}
\njust@define{advisor}{（导师姓名）}\njust@define{advisortitle}{教授}
\njust@define{advisorEN}{(Supervisor)}
\njust@define{coadvisor}{}\njust@define{coadvisortitle}{}\njust@define{coadvisorEN}{}
\njust@define{coadvisorlabelEN}{Assoc.~Prof.}
\njust@define{degreetype}{工学博士}\njust@define{degreeheader}{博士学位论文}
\njust@define{major}{（学科名称）}\njust@define{majorEN}{(Major)}
\njust@define{researchfield}{（研究方向）}
\njust@define{submitdate}{2026年6月}\njust@define{submitdateEN}{June, 2026}
\njust@define{school}{南京理工大学}
\njust@define{schoolEN}{Nanjing University of Science \& Technology}

%% 匿名送审下对个人信息做遮盖：留白（6em 空盒，不画下划线）；封面的姓名栏本身已有下划线
\newcommand\njust@blindout[1]{\ifnjust@blind\hbox to 6em{}\else#1\fi}
%% 匿名送审下隐去导师职称（教授 / Prof. 等）：直接输出空，封面/封二的职称分散盒因此为空盒
\newcommand\njust@blindtitle[1]{\ifnjust@blind\else#1\fi}
%% 匿名送审时改用 *_blind 版本的章节文件：\blindinput{chap/8_thanks} 在 [blind] 下
%% 引入 chap/8_thanks_blind.tex，否则引入 chap/8_thanks.tex
\newcommand\blindinput[1]{\ifnjust@blind\input{#1_blind}\else\input{#1}\fi}

%%%%% ==========================================================================
%%  通用小工具
%%%%% ==========================================================================
%% 固定宽度下划线栏：\njustline[宽度]{内容}
%% 默认 300bp 只是兜底值（封面各栏都显式给宽度，见 \makecover）
\newcommand\njustline[2][300bp]{\underline{\makebox[#1][c]{#2}}}
%% 标题字间距（封面“博士学位论文”等）：当前为直通；如需字距可后续用 \ziju 增强
\newcommand\njustspacedchars[1]{#1}
%% ---- expl3 工具 ----
\ExplSyntaxOn
%% \njustvertical{文本}：逐字竖排（书脊用），置于 \centering 段落环境内
\NewDocumentCommand \njustvertical { m }
  {
    \tl_set:Ne \l_tmpa_tl {#1}
    \tl_map_inline:Nn \l_tmpa_tl { ##1 \par }
  }
%% \njustspreadbox{宽度}{文本}：把文本各字符用可伸缩空隙分散排满指定宽度（职称对齐用）
\NewDocumentCommand \njustspreadbox { m m }
  {
    \tl_set:Ne \l_tmpa_tl {#2}
    \seq_set_split:NnV \l_tmpa_seq { } \l_tmpa_tl
    \hbox_to_wd:nn {#1} { \seq_use:Nn \l_tmpa_seq { \hfil } }
  }
\ExplSyntaxOff
%% 导师职称统一分散宽度（取正/副导师职称中较宽者）
\newlength\njust@titlewd
\newcommand\njustspreadtitle[1]{{\njust@coverkai\zihao{4}\njustspreadbox{\njust@titlewd}{#1}}}
%% 封二职称分散宽度与分散盒（小二楷体）
\newlength\njust@innertitlewd
\newcommand\njust@innerspreadtitle[1]{{\njust@coverkai\zihao{-2}\njustspreadbox{\njust@innertitlewd}{#1}}}
%% 封面信息表标签：宋体加粗、统一宽度两端分散（以六字标签“指导教师姓名”为准）
\newlength\njust@coverlabelwd
\newcommand\njust@coverlabel[1]{{\bfseries\songti\njustspreadbox{\njust@coverlabelwd}{#1}}}
%% 封面/封二姓名：不足三字宽的姓名（两字名）分散排满三字宽，与三字名对齐；
%% 三字及以上、以及匿名遮盖盒（6em）保持原样。以当前字体的“汉汉汉”宽度为准。
\newcommand\njust@name[1]{%
  \settowidth\@tempdima{#1}%
  \settowidth\@tempdimb{汉汉汉}%
  \ifdim\@tempdima<\@tempdimb \njustspreadbox{\@tempdimb}{#1}\else #1\fi}
%% \njust@setfamily{族名}{字体}{features}：先 \edef 展开字体名宏（\njust@kaifont 等随
%% 字体集类选项切换），再调 \setCJKfamilyfont——不展开的话族里会记下宏名而非字体名。
\newcommand\njust@setfamily[3]{%
  \edef\njust@tmp{\noexpand\setCJKfamilyfont{#1}{#2}[#3]}\njust@tmp}
%% 封面“博士学位论文”专用楷体：轻度伪粗（默认 \bfseries 伪粗系数 4 过重）
\njust@setfamily{njust@coverkai}{\njust@kaifont}
  {FakeBold=2,BoldFont=\njust@kaifont,BoldFeatures={FakeBold=2}}
\newcommand\njust@coverkai{\CJKfamily{njust@coverkai}}
%% 各字体集的黑体多未配粗体面（如 Windows 的 SimHei），\bfseries\heiti 会静默失效；补轻度伪粗
\njust@setfamily{zhhei}{\njust@heifont}{AutoFakeBold=2}
%% 封二“博士学位论文”魏碑体：方正魏碑简体。该字体为商用字体，不随仓库分发
%% （见 fonts/README.md）；缺失时回退为当前字体集的楷体加伪粗，并在日志中提示。
\IfFileExists{fonts/FZWBJW.TTF}{%
  \setCJKfamilyfont{njust@weibei}{FZWBJW.TTF}[Path=fonts/]%
}{%
  \njust@setfamily{njust@weibei}{\njust@kaifont}
    {FakeBold=2,BoldFont=\njust@kaifont,BoldFeatures={FakeBold=2}}%
  \ClassWarningNoLine{sty/njustthesis}{fonts/FZWBJW.TTF (FZWeiBei) not found;
    inner cover title falls back to KaiTi. See fonts/README.md}%
  \AtEndDocument{\typeout{^^Jsty/njustthesis: fonts/FZWBJW.TTF (FZWeiBei) not
    found; inner cover title falls back to KaiTi. See fonts/README.md^^J}}%
}
\newcommand\njust@weibei{\CJKfamily{njust@weibei}}
%% 封二底部宋体：轻度伪粗（系数 2 与封面楷体/黑体统一）；\bfseries 下日期数字走 TNR Bold
\njust@setfamily{njust@coversong}{\njust@songfont}
  {FakeBold=2,BoldFont=\njust@songfont,BoldFeatures={FakeBold=2}}
\newcommand\njust@coversong{\CJKfamily{njust@coversong}}
%% \njust@fixbaseline[对齐]{基线距}{行内容}：另起一行并使其与上一行的基线距为定值
%% （复刻 Word“固定值”行距语义，不受行盒高深与 \lineskip 影响）；对齐默认 c，可 l/r
\newcommand\njust@fixbaseline[3][c]{%
  \par\@tempdima=\prevdepth
  \nointerlineskip
  \sbox\@tempboxa{#3}%
  \vskip\dimexpr#2-\@tempdima-\ht\@tempboxa\relax
  \noindent\makebox[\linewidth][#1]{\box\@tempboxa}\par}
%% \njust@topbaseline{基线距}{行内容}：页面首行版，使其基线距版心上沿为定值
%% （先以零高空盒吃掉 \topskip，再按内容盒高补差）
\newcommand\njust@topbaseline[2]{%
  \hbox{}\nointerlineskip
  \sbox\@tempboxa{#2}%
  \vskip\dimexpr#1-\topskip-\ht\@tempboxa\relax
  \noindent\makebox[\linewidth][c]{\box\@tempboxa}\par}
%% 英文封二题目盒（0.88 版心宽自动折行，TNR 2 号加粗、单倍行距 25.3bp）；
%% [t]/[b] 两种基线各排一份，高度差 = (行数-1)×25.3bp，供折算基线距用
\newsavebox\njust@engboxt
\newsavebox\njust@engboxb
\newcommand\njust@engtitlebox[1]{%
  \begin{minipage}[#1]{0.88\textwidth}\centering
    \bfseries\zihao{2}\setlength\baselineskip{25.3bp}\njust@titleEN\par
  \end{minipage}}

%%%%% ==========================================================================
%%  1. 中文封面  \makecover
%%%%% ==========================================================================
\newcommand\makecover{%
  \cleardoublepage\thispagestyle{empty}%
  \njust@rawtabletrue % 本页布局表格不套“表内五号”钩子
  %% 职称分散宽度 = max(三字宽, 正/副导师职称中较宽者)：教授/院士→分散为三字宽，副研究员→四字宽
  \settowidth\njust@titlewd{\njust@coverkai\zihao{4}副教授}%
  \settowidth\@tempdima{\njust@coverkai\zihao{4}\njust@advisortitle}%
  \ifdim\@tempdima>\njust@titlewd \njust@titlewd=\@tempdima\fi
  \settowidth\@tempdima{\njust@coverkai\zihao{4}\njust@coadvisortitle}%
  \ifdim\@tempdima>\njust@titlewd \njust@titlewd=\@tempdima\fi
  %% 信息表标签分散宽度 = 六字标签自然宽
  \settowidth\njust@coverlabelwd{\bfseries\songti\zihao{4}指导教师姓名}%
  % \begin{center}
    %% 顶部：分类号 / 密级 / UDC（五号宋体，长下划线留待手填）
    %% 本段的 10bp 竖向空隙、100bp 下划线宽与 4.8cm 横向间距均为样张（附件 2.1）实测
    {\vskip 10bp
      \songti\zihao{5}%
     分类号~\njustline[100bp]{\njust@classification}\hspace{4.8cm}
     密级~\njustline[100bp]{\njust@confidential}\par%\hspace{1.4cm}\par
     \vskip 10bp
     %% UDC：上标“注1”置于下划线内左端；线右端与分类号下划线右端对齐
     %% 本行盒宽取 \textwidth−\parindent：段首缩进已占用 2em（21.08pt），
     %% 若仍按 \textwidth 取宽，整行超出右版心 21.08pt（旧版本 Overfull 来源）
     \settowidth\@tempdima{分类号~}%
     \settowidth\@tempdimb{UDC}%
     \makebox[\dimexpr\textwidth-\parindent\relax][l]{%
       UDC\underline{\makebox[\dimexpr\@tempdima+100bp-\@tempdimb\relax][l]{%
         \raisebox{.6ex}{\scriptsize\xeCJKsetup{CJKecglue={}}注1}\hfill
         \njust@UDC\hfill}}}\par}
    \vskip 10bp
    \begin{center}
    %% 校徽：宽 355bp、占位高 4cm 均为样张（附件 2.1）实测折算值
    \parbox[c][4cm][c]{\textwidth}{\centering
      \includegraphics[width=355bp]{figures/logo/njust.pdf}}%
    % \vskip 20bp
    %% 博士学位论文（轻度伪粗楷体 32bp；字号与 20bp 字间距按样张实测）
    {\njust@coverkai\fontsize{32bp}{36bp}\selectfont
      博\hspace{20bp}士\hspace{20bp}学\hspace{20bp}位\hspace{20bp}论\hspace{20bp}文}%
    % \vskip \stretch{2}
    \vskip 40bp  %% “博士学位论文”与题目下划线之间的净空（样张实测）
    %% 题目（黑体小一，按学校样张固定两条下划线；titlebottom 为空时第二条留空线。
    %% 封二不受此影响：titlebottom 为空时封二只排一行题目）
    %% 下划线宽 400bp、两条间距 15bp：样张实测
    {\bfseries\heiti\zihao{-1}\njustline[400bp]{~\njust@titletop~}%
     \\[15bp]
     \njustline[400bp]{~\njust@titlebottom~}}%
    \njust@fixbaseline{18bp}{\songti\zihao{-4}（题名和副题名）}%
    \vskip\stretch{2}
    %% 作者（加粗楷体小二；下划线宽 180bp 按样张实测）
    {\njust@coverkai\zihao{-2}\njustline[180bp]{~\njust@name{\njust@blindout{\njust@author}}~}}%
    \njust@fixbaseline{17bp}{\hspace{0.15cm}\songti\zihao{-4}（作者姓名）}%
    \vskip\stretch{2}
    %% 导师等信息表（标签宋体加粗四号、统一宽度两端分散；值加粗楷体；
    %% 下划线宽 299bp、行距系数 1.25 均为样张实测）
    {\songti\zihao{4}%
     \setlength\tabcolsep{1bp}%
     \renewcommand\arraystretch{1.25}%
     \begin{tabular}{cc}
       \njust@coverlabel{指导教师姓名} &
         \njustline[299bp]{{\njust@coverkai\zihao{3}\njust@name{\njust@blindout{\njust@advisor}}}\hspace{1.5em}\njustspreadtitle{\njust@blindtitle{\njust@advisortitle}}}\\
       \njust@cover@coadvisorrow
       \njust@coverlabel{学位类别} &
         \njustline[299bp]{\njust@coverkai\zihao{4}\njust@degreetype}\\
       \njust@coverlabel{学科名称} &
         \njustline[299bp]{\njust@coverkai\zihao{4}\njust@major}\\
       \njust@coverlabel{研究方向} &
         \njustline[299bp]{\njust@coverkai\zihao{4}\njust@researchfield}\\
       \njust@coverlabel{论文提交时间} &
         \njustline[299bp]{\njust@coverkai\zihao{4}\bfseries\njust@submitdate}\\
     \end{tabular}}%
  \end{center}
  %% 底部脚注（与信息表相隔 1.5em，视觉调整；样张未给出精确值）
  \vspace{1.5em}
  {\songti\zihao{5}\noindent 注1:~注明《国际十进分类法~UDC》的类号。\par}%
  %% —— 封面背面：书脊（竖排楷体，题名上顶版心上沿、校名下顶版心下沿；附件2.2）——
  %% 整页装进高度恰为 \textheight 的 vbox：盒高不小于 \topskip 时首行顶齐版心上沿，
  %% \boxmaxdepth=0 把末行深度并入盒内，末字墨迹落在版心下沿
  \clearpage\thispagestyle{empty}%
  \vbox to\textheight{%
    \boxmaxdepth\z@
    \centering\kaishu\zihao{5}%
    %% 竖排每字一行：行距 13bp（五号单倍）、字距 \parskip 4bp，按样张附件 2.2 实测
    \setlength\parskip{4bp}\setlength\baselineskip{13bp}%
    \njustvertical{\njust@spinetitle}\par
    \vspace{\stretch{1}}
    \njustvertical{南京理工大学}\par}%
  \clearpage
  \njust@rawtablefalse}
%% 封面副导师行：按学校样张（附件2.1）指导教师下固定留一条下划线，无副导师时排空线；
%% 封二/英文封二则无副导师时不排该行。含 & 的表格行须在 tabular 外预构造。
\newcommand\njust@cover@coadvisorrow{& \njustline[299bp]{}\\}
\AtBeginDocument{%
  \ifx\njust@coadvisor\@empty\else
    \gdef\njust@cover@coadvisorrow{%
      & \njustline[299bp]{{\njust@coverkai\zihao{3}\njust@name{\njust@blindout{\njust@coadvisor}}}\hspace{1.5em}\njustspreadtitle{\njust@blindtitle{\njust@coadvisortitle}}}\\}%
  \fi}

%%%%% ==========================================================================
%%  2. 中文封二  \makeinnercover
%%%%% ==========================================================================
\newcommand\makeinnercover{%
  \cleardoublepage\thispagestyle{empty}%
  \njust@rawtabletrue
  %% 封二职称分散宽度（小二楷体）= max(三字宽, 正/副导师职称中较宽者)
  \settowidth\njust@innertitlewd{\njust@coverkai\zihao{-2}副教授}%
  \settowidth\@tempdima{\njust@coverkai\zihao{-2}\njust@advisortitle}%
  \ifdim\@tempdima>\njust@innertitlewd \njust@innertitlewd=\@tempdima\fi
  \settowidth\@tempdima{\njust@coverkai\zihao{-2}\njust@coadvisortitle}%
  \ifdim\@tempdima>\njust@innertitlewd \njust@innertitlewd=\@tempdima\fi
  \begin{center}
    %% 顶部：博 士 学 位 论 文（方正魏碑简体小二；字间距 6bp 按样张附件 2.3 实测）
    {\njust@weibei\zihao{-2}
      博\hspace{6bp}士\hspace{6bp}学\hspace{6bp}位\hspace{6bp}论\hspace{6bp}文}%
    %% 与题目相隔 2 行 2 号单倍行距空行（Word 单倍行距≈1.3 字号：空行 2×28.6bp，
    %% 加小二行 descent≈3.3bp 与 2 号行 ascent≈24.6bp → 基线距 85bp）
    \njust@fixbaseline{85bp}{\bfseries\heiti\zihao{2}\njust@titletop}%
    %% 题目（黑体二号加粗，伪粗系数 2 与封面一致，可两行；两行为相邻 2 号单倍行 28.6bp）
    \ifx\njust@titlebottom\@empty\else
      \njust@fixbaseline{28.6bp}{\bfseries\heiti\zihao{2}\njust@titlebottom}\fi
    %% 作者与导师（楷体小二，伪粗与封面统一；职称统一宽度分散对齐）
    %% 与题目末行相隔 3 行 2 号单倍行距空行：基线距 = 2 号行 descent 4.0bp
    %% + 3×28.6bp + 小二行 ascent 20.1bp ≈ 110bp；tabular 取 [t] 使基线落在首行
    \njust@fixbaseline{110bp}{\njust@coverkai\zihao{-2}%
     \renewcommand\arraystretch{1.25}%
     \begin{tabular}[t]{rl}
       %% 作者与指导教师相隔 1 行小二单倍行距空行：基线距 = 2×23.4bp = 46.8bp；
       %% 小二实际 \baselineskip=18×1.2×1.3=28.08bp（ctex \zihao 行距 1.2×字号
       %% 再乘 \baselinestretch 1.3），arstrut 行距 1.25×28.08=35.1bp，故另加 11.7bp
       作\hspace{2em}者： & \njust@name{\njust@blindout{\njust@author}}\\[11.7bp]
       指导教师： & \njust@name{\njust@blindout{\njust@advisor}}\hspace{8bp}\njust@innerspreadtitle{\njust@blindtitle{\njust@advisortitle}}\\
       \njust@inner@coadvisorrow
     \end{tabular}}%
    \vspace{\stretch{2}}
    %% 底部：校名与日期（宋体小二，轻度伪粗与封面统一；日期数字 TNR Bold）
    %% 字间距 6bp 同顶部；校名与日期相隔 8bp（样张实测）
    {\njust@coversong\bfseries\zihao{-2}
      南\hspace{6bp}京\hspace{6bp}理\hspace{6bp}工\hspace{6bp}大\hspace{6bp}学}\\[8bp]
    {\njust@coversong\bfseries\zihao{-2}\njust@submitdate}
  \end{center}
  \clearpage
  \njust@rawtablefalse}
%% 封二副导师行（无标签，与主导师名对齐）
\newcommand\njust@inner@coadvisorrow{}
\AtBeginDocument{%
  \ifx\njust@coadvisor\@empty\else
    \gdef\njust@inner@coadvisorrow{%
      & \njust@name{\njust@blindout{\njust@coadvisor}}\hspace{8bp}\njust@innerspreadtitle{\njust@blindtitle{\njust@coadvisortitle}}\\}%
  \fi}

%%%%% ==========================================================================
%%  3. 英文封二  \makeengcover
%%%%% ==========================================================================
\newcommand\makeengcover{%
  \cleardoublepage\thispagestyle{empty}%
  \njust@rawtabletrue
  %% 题目块按 [t]/[b] 预排两份（见 \njust@engtitlebox）
  \sbox\njust@engboxt{\njust@engtitlebox{t}}%
  \sbox\njust@engboxb{\njust@engtitlebox{b}}%
  %% Ph.D. Dissertation（小二 TNR）顶版心上沿：Word 下 TNR 行高 1.15 字号
  %% （leading 0.043 + ascent 0.891 + descent 0.216），首行基线距版心顶
  %% = (0.043+0.891)×18 ≈ 16.8bp
  \njust@topbaseline{16.8bp}{\zihao{-2} Ph.D.~Dissertation}%
  %% 与题目首行相隔 2 行 2 号单倍行距（TNR 单倍 = 1.15×22 = 25.3bp）：
  %% 基线距 = 小二行 descent 3.9bp + 2×25.3bp + 2 号行 ascent 20.5bp ≈ 75bp
  \njust@fixbaseline{75bp}{\usebox\njust@engboxt}%
  %% 题目末行与 By 相隔 1 行 2 号单倍行距：46.9bp = 2 号行 descent 4.8bp
  %% + 25.3bp + 小二行 ascent 16.8bp；另加 (行数-1)×25.3bp 折算回距首行基线
  \njust@fixbaseline{\dimexpr 46.9bp+\ht\njust@engboxb-\ht\njust@engboxt\relax}%
    {\itshape\zihao{-2} By}%
  \njust@fixbaseline{31.4bp}{\bfseries\itshape\zihao{-2}\njust@blindout{\njust@authorEN}}%
  %% 作者与 Supervised by Prof. 相隔 2 行小二单倍行距（1.15×18 = 20.7bp）：
  %% 基线距 = 小二行 descent 3.9bp + 2×20.7bp + 小二行 ascent 16.8bp ≈ 62.1bp
  \njust@fixbaseline{62.1bp}{\zihao{-2}%
     \renewcommand\arraystretch{1.4}%
     \begin{tabular}[t]{rl}
       {\itshape Supervised by\njust@blindtitle{ Prof.}} & {\bfseries\itshape\njust@blindout{\njust@advisorEN}}\\
       \njust@eng@coadvisorrow
     \end{tabular}}%
  \vspace{\stretch{2}}
  %% 底部校名与日期相隔 12bp（样张附件 2.4 实测）
  {\centering
    {\zihao{-2}\njust@schoolEN}\\[12bp]
    {\zihao{-2}\njust@submitdateEN}\par}
  \clearpage
  \njust@rawtablefalse}
%% 英文封二副导师行
\newcommand\njust@eng@coadvisorrow{}
\AtBeginDocument{%
  \ifx\njust@coadvisorEN\@empty\else
    \gdef\njust@eng@coadvisorrow{%
      {\itshape\njust@blindtitle{\njust@coadvisorlabelEN}} & {\bfseries\itshape\njust@blindout{\njust@coadvisorEN}}\\}%
  \fi}

%%%%% ==========================================================================
%%  4. 声明与授权声明  \makestatement （文字为学校固定内容，不得改动）
%%%%% ==========================================================================
%% 声明签名行内容（左：签名下划线；右：年 月 日），由 \njust@fixbaseline[l] 排出
\newcommand\njust@signrow{\zihao{4}研究生签名：\underline{\makebox[3cm]{}}\hspace{3.5cm}
    年\hspace{0.9cm}月\hspace{0.9cm}日}
\newcommand\makestatement{%
  \cleardoublepage\thispagestyle{empty}%
  %% 本页复刻 Word 模板附件 2.5，该节开行网格 linePitch=15.6bp：四号行（自然高
  %% 18.2bp）与三号行（20.8bp）均占 2 格=31.2bp 并在格内垂直居中，故
  %% 四号行 格顶→基线 22.13bp / 基线→格底 9.07bp；三号行 23.07bp / 8.13bp
  %% “声明”（三号宋体，伪粗系数 2 与封面统一）顶版心：基线距版心顶 23.1bp
  \njust@topbaseline{23.1bp}{\njust@coversong\bfseries\zihao{3}声\hspace{15bp}明}%
  %% 正文行距 = 网格 2 格 31.2bp；标题→正文首行基线距 = 8.13+22.13 ≈ 30.3bp，
  %% 段落 interline 已给 31.2bp，补 -0.9bp
  \vskip-0.9bp
  {\zihao{4}\setlength\baselineskip{31.2bp}\setlength\parindent{2em}%
  本学位论文是我在导师的指导下取得的研究成果，尽我所知，在本学位论文中，除了加以标注和致谢的部分外，不包含其他人已经发表或公布过的研究成果，也不包含我为获得任何教育机构的学位或学历而使用过的材料。与我一同工作的同事对本学位论文做出的贡献均已在论文中作了明确的说明。\par}
  %% 与签名行相隔 1 行四号空行（占 2 格）：基线距 = 9.07+31.2+22.13 ≈ 62.4bp
  \njust@fixbaseline[l]{62.4bp}{\njust@signrow}%
  %% 与授权标题相隔 3 行四号空行：基线距 = 9.07+3×31.2+23.07 ≈ 125.7bp
  \njust@fixbaseline{125.7bp}{\njust@coversong\bfseries\zihao{3}学位论文使用授权声明}%
  %% 与授权内容相隔 1 行三号空行（占 2 格）：基线距 = 8.13+31.2+22.13 ≈ 61.5bp，
  %% 段落 interline 已给 31.2bp，补差 30.3bp
  \vskip 30.3bp
  {\zihao{4}\setlength\baselineskip{31.2bp}\setlength\parindent{2em}%
  南京理工大学有权保存本学位论文的电子和纸质文档，可以借阅或上网公布本学位论文的部分或全部内容，可以向有关部门或机构送交并授权其保存、借阅或上网公布本学位论文的部分或全部内容。对于保密论文，按保密的有关规定和程序处理。\par}
  %% 与签名行相隔 2 行四号空行：基线距 = 9.07+2×31.2+22.13 ≈ 93.6bp
  \njust@fixbaseline[l]{93.6bp}{\njust@signrow}%
  \clearpage}

%%%%% ==========================================================================
%%  5. 摘要 / 关键词 环境
%%%%% ==========================================================================
%% 中文摘要（Word 样张附件 2.6：正文小四、行距固定 20bp；前置页码自摘要起编）
\newenvironment{abstractCN}{%
  \njustchapter{摘\hspace{2em}要}%
  \setcounter{page}{1}%
  %% 行距固定 20bp（复刻 Word“固定值”：关掉 interline 退化，任何行盒均不撑大）
  \zihao{-4}\setlength\baselineskip{20bp}\lineskiplimit=-\maxdimen
}{}
\newcommand\keywordsCN[1]{%
  %% 与正文相隔 1 行空行（固定 20bp 行距 → 基线距 2×20=40bp，interline 给 20bp）。
  %% 学校样张附件 2.6 实为 2 行空行（\vskip 40bp），此处有意收窄为 1 行。
  \par\vskip 20bp
  \noindent{\njust@coversong\bfseries\zihao{4}关键词：}{\zihao{-4} #1}\par}
%% 英文摘要（附件 2.7 同构；右页起，页码接续不重置）
\newenvironment{abstractEN}{%
  \njustchapter{Abstract}%
  \zihao{-4}\setlength\baselineskip{20bp}\lineskiplimit=-\maxdimen
}{}
\newcommand\keywordsEN[1]{%
  \par\vskip 20bp   % 同中文：1 行空行（样张为 2 行）
  \noindent{\bfseries\zihao{4} Key words: }{\zihao{-4} #1}\par}

%%%%% ==========================================================================
%%  6. 特殊无编号章标题（摘要/目录/图表目录/致谢/参考文献/附录）：三号加粗居中
%%%%% ==========================================================================
%% 手动排版（不走 ctex 编号章机制）：三号宋体加粗（伪粗系数 2 与封面统一）居中，
%% 且进目录/书签/页眉。Word 样张：段前段后 18bp、标题行距固定 20bp（底对齐）
%% → 标题基线距版心顶 = 18+20-三号 descent 2.93 ≈ 35.1bp
\newcommand\njustchapter[1]{%
  \cleardoublepage
  \phantomsection
  \addcontentsline{toc}{chapter}{#1}%
  \markboth{#1}{#1}%
  \njust@topbaseline{35.1bp}{\njust@coversong\bfseries\zihao{3}#1}%
  \vspace{18bp}%
}

%%%%% ==========================================================================
%%  7. 页码：前置罗马数字（大写，与学校附件样本一致）
%%%%% ==========================================================================
\renewcommand\frontmatter{%
  \cleardoublepage
  \@mainmatterfalse
  \pagenumbering{Roman}}
%% \mainmatter（ctexbook 默认）切回 arabic 并从 1 重新编号；\backmatter 不重置。

\endinput
%%%%% ==========================================================================
%%  End of njustthesis.cls
%%%%% ==========================================================================
