# fonts/ —— 方正魏碑简体（可选字体）

学校样张（《博士、硕士学位论文撰写格式》附件 2.3）里，**封二**顶部的"博士学位论文"
字样用的是**方正魏碑简体**（FZWeiBei，文件名 `FZWBJW.TTF`）。

这是一款**商用字体**，版权归北京北大方正电子有限公司所有，因此**不随本仓库分发**，
`.gitignore` 里已用 `fonts/*.TTF` / `fonts/*.ttf` 排除。

## 启用

把 `FZWBJW.TTF` 放进本目录（即 `fonts/FZWBJW.TTF`），重新编译即可自动启用，
无需改动任何 `.tex`/`.cls`/`.sty`。字体来源请自行通过方正官方渠道或本机已有授权取得。

## 缺失时的行为

字体文件不存在时，模板**不会报错**，封二标题自动回退为当前字体集的**楷体加伪粗**
（`FakeBold=2`），排版位置与行距不变，只是字形不同。同时会在编译日志里给出提示：

```
Class sty/njustthesis Warning: fonts/FZWBJW.TTF (FZWeiBei) not found;
    inner cover title falls back to KaiTi. See fonts/README.md
```

文档结束时还会再 `\typeout` 一遍同样的提示，方便在长日志末尾一眼看到。

正式送审/归档前若要与学校样张完全一致，请补上该字体文件后重新编译。

## 实现位置

`sty/njustthesis.cls` 中的 `\IfFileExists{fonts/FZWBJW.TTF}{...}{...}` 分支，
定义了字体族 `njust@weibei`（用 `\njust@weibei` 切换）。
