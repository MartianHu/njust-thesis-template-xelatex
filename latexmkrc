# latexmk 配置：XeLaTeX + BibTeX
#
# Copyright (C) 2026 MartianHu
# Released under the LaTeX Project Public License v1.3c or later
$pdf_mode = 5;          # 5 = xelatex
$postscript_mode = 0;
$dvi_mode = 0;
$xelatex = 'xelatex -synctex=1 -interaction=nonstopmode -file-line-error %O %S';
$bibtex_use = 2;        # 用 bibtex 处理参考文献（gbt7714 是 BibTeX 方案，不是 biber）
# 让 xelatex 优先找到随模板携带的 sty/gbt7714.sty（系统 TeX 树里可能有旧版 gbt7714）
ensure_path('TEXINPUTS', './sty//');
# 同理让 bibtex 优先找到 sty/gbt7714-2025-numeric.bst，而不是系统 TeX 树里的旧版
ensure_path('BSTINPUTS', './sty//');
# 不带文件名时编译模板示例主文件：latexmk -xelatex  ==  latexmk -xelatex Dissertation
@default_files = ('Dissertation.tex');
# 用法：
#   latexmk -xelatex              # 模板示例（Dissertation.tex，随仓库分发）
#   latexmk -xelatex Dissertation # 同上，显式写出
