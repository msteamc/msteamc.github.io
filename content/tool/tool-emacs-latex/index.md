---
title: "Emacs+Org+\\( \\mathbf{\\LaTeX} \\) : 写论文的好拍档"
summary: "本文分享我以Emacs+Org为核心，输出文档为PDF的过程。"
lastmod: 2026-03-12T20:52:00+08:00
tags: ["tool", "emacs", "latex", "org"]
draft: true
image:
  filename: "featured.png"
  preview_only: true
  focal_point: "Center"
cover:
  image: "featured.png"
links:
  - icon: custom/youtube-color
    url: https://youtube.com
    label: Youtube
  - icon: custom/bilibili-color
    url: https://www.bilibili.com
    label: B站
  - icon: custom/wechat-color
    url: https://x.com/alexjohnson
    label: 公众号
---

作为Emacs的拥趸，自然不能放弃在Emacs中完成编辑\\(\mathbf{\LaTeX}\\) 的全部流程。用
Emacs Org写数学论文，可兼顾纯文本编辑效率与 LaTeX 专业排版，全程在 Emacs 内完成
写作、公式、引用、导出 PDF，无需切换工具。

本文介绍如何在Emacs中基于Org模式完成文档编辑并输出\\(\mathbf{\TeX}\\) 文档和PDF文
档。主要包括以下几个部分：

1.  环境准备，包括相关软件，数学模板和配置。
2.  文档写作，主要包括在Org中插入\\(\mathbf{\LaTeX}\\) 公式，图片，参考文献。
    Org中预览\\(\mathbf{\LaTeX}\\) 公式。关于如何配置公式预览，可以参照[官方指导](https://orgmode.org/worg/org-tutorials/org-latex-preview.html)。
3.  文档输出，包括输出\\(\mathbf{\TeX}\\) 和PDF。
4.  技巧汇总。
5.  常见问题定位和解决。


## <span class="section-num">1</span> 环境准备 {#环境准备}


### <span class="section-num">1.1</span> Emacs安装和配置 {#emacs安装和配置}

在Mac上安装Emacs，我重点参照了[这个网页](https://github.com/d12frosted/homebrew-emacs-plus) 。主要的指令如下：

```bash
$ brew tap d12frosted/emacs-plus

# Pre-built binaries (fast, ~1 min)
$ brew install --cask emacs-plus-app          # latest stable
$ brew install --cask emacs-plus-app@master   # nightly from master

# Build from source (customizable, ~30 min)
$ brew install emacs-plus        [options]    # latest stable
$ brew install emacs-plus@master [options]    # from master
```


### <span class="section-num">1.2</span> Emacs 配置 {#emacs-配置}

本文所有配置都基于[spacemacs](https://www.spacemacs.org/)。Spacemacs 开箱即用，减少折腾。Spacemacs 默认安装Org，
请确保latex, bibtex, pdf等相关layer都写入配置。


### <span class="section-num">1.3</span> \\(\mathbf{\LaTeX}\\) 发行版 {#mathbf-latex-发行版}

根据操作系统自行安装。

1.  Windows：TeX Live / MiKTeX
2.  macOS：MacTeX
3.  Linux：TeX Live（sudo apt install texlive-full）

最好一次完全安装以免到后面缺这少那，浪费时间去debug。


### <span class="section-num">1.4</span> \\(\mathbf{\LaTeX}\\) 文档类和Org模板。 {#mathbf-latex-文档类和org模板}

如果要支持中文，记得使用[CTeX文档类](https://mirror-hk.koddos.net/CTAN/language/chinese/ctex/ctex.pdf)或者加入CTeX包。以个简单的Org模板如下所示：

```org
#+TITLE: 数学论文标题
#+AUTHOR: 作者名
#+DATE: \today
#+LATEX_CLASS: article  % 或 amsart（AMS数学类）
#+LATEX_CLASS_OPTIONS: [12pt, a4paper]
#+LANGUAGE: zh-CN
#+OPTIONS: tex:t toc:t  % 开启LaTeX公式、目录
#+LATEX_HEADER: \usepackage{amsmath,amssymb,amsfonts}  % 数学核心宏包
#+LATEX_HEADER: \usepackage{geometry}
#+LATEX_HEADER: \geometry{margin=1in}
#+LATEX_HEADER: \usepackage{ctex}  % 中文支持（xelatex）
#+LATEX_HEADER: \bibliographystyle{plain}  % 参考文献样式
```


### <span class="section-num">1.5</span> Emacs 文档类设置 {#emacs-文档类设置}

设置 `org-latex-classes` 来把上一章节的设置放到这个变量下面，从而让自己的Org文档
开头变得更加简洁。

```emacs-lisp { linenos=true, linenostart=1 }
(add-to-list 'org-latex-classes
             '("article"
               "\\documentclass[10pt,a4paper,UTF8]{article}"
               ("\\section{%s}" . "\\section*{%s}")
               ("\\subsection{%s}" . "\\subsection*{%s}")
               ("\\subsubsection{%s}" . "\\subsubsection*{%s}")
               ("\\paragraph{%s}" . "\\paragraph*{%s}")
               ("\\subparagraph{%s}" . "\\subparagraph*{%s}")))
```

当然也可以把相关的设置都放在Org的文档开头，然后把这些设置专门
用一个Org文档保存，最后作为头文件include进来。一个简单的例子如下：

```org
#+setupfile: ../OrgSet/testSet.org
```

当前，我采用的是这个方式，在 `testSet.org` 文件中，不仅存放了\\(\mathbf{\LaTeX}\\)
相关的设置，还保存了一些通用的设置。

```org
# 作者姓名
#+AUTHOR:
# org 导出的语言 'zh'是中文。latex 会调用能够处理中文的编译器
#+LANGUAGE: zh
# 一些选项：
#+OPTIONS:   *:t <:nil timestamp:nil toc:nil prop:nil
# 再一些选项：
#+OPTIONS:   H:3 num:t  \n:nil  @:t ::t |:t ^:nil -:t f:t
# 又一些选项：
#+OPTIONS:   TeX:t LaTeX:t skip:nil d:nil todo:nil pri:nil tags:nil

#+EXPORT_SELECT_TAGS: export
#+EXPORT_EXCLUDE_TAGS: noexport
# ##############LATEX
# latex 的文档类
#+LaTeX_CLASS: org-article-cn
# latex 文档类的选项
#+LaTeX_CLASS_OPTIONS: [a4paper,ctex,11pt,listings-color,microtype,paralist,colorlinks=true]
# 设置Org输出的latex文档的作者关键字
#+LATEX_HEADER: \author{name}
```

另外我还用Org和Hugo搭建了静态博客系统，这个文件中还会放一些导出Hugo markdown的设
置，在此就不岔开赘述。


## <span class="section-num">2</span> Org文档数学内容写作 {#org文档数学内容写作}


### <span class="section-num">2.1</span> 文档级别 {#文档级别}

Org的标题级别和导出的\\(\mathbf{\LaTeX}\\)文档标题级别是一一对应的，亦不再赘述。


### <span class="section-num">2.2</span> 数学公式 {#数学公式}

常见的公式有：

1.  行内公式，用前后各一个美元符号或者反斜杠加括号包括起来，示例如下:
    ```latex
    一个行内公式$f(x)=\int_{a}^{b}g(t)dt$或者\(g(x) = ax + b\)
    ```
    最后输出就是“一个行内公式 \\(f(x)=\int\_{a}^{b}g(t)dt\\) 或者\\(g(x) = ax + b\\)”
2.  行间公式用前后各两个美元符号或者反斜杠加方括号包括起来，示例如下：
    ```latex
    一个行间公式$$f(x)=\int_{a}^{b}g(t)dt$$或者\[g(x) = ax + b\]
    ```
    最后输出就是：一个行间公式\\[f(x)=\int\_{a}^{b}g(t)dt\\]或者\\[g(x) = ax + b\\]
3.  带编号的公式，示例如下：
    ```latex
    \begin{equation}
      \label{eq:main}
      \nabla\cdot\mathbf{E}=\frac{\rho}{\epsilon_0}
    \end{equation}
    ```
    最后输出是：

    $$ \nabla\cdot\mathbf{E}=\frac{\rho}{\epsilon_0} \tag{1} $$

数学公式预览使用命令 `org-latex-preview` 。公式预览的设置如下所示：

```emacs-lisp
(setq org-preview-latex-default-process 'imagemagick)
(setq org-preview-latex-process-alist
      '((imagemagick
         :programs
         ("latex" "convert")
         :description "pdf > png"
         :image-input-type "pdf"
         :image-output-type "png"
         :image-size-adjust
         (1.0 . 1.0)
         :latex-compiler
         ("xelatex -interaction nonstopmode -output-directory %o %f")
         :image-converter
         ("convert -density %D -trim -antialias %f -quality 600 %O"))))
;;设置预览公式的尺寸
(plist-put org-format-latex-options :scale 1.5)
```


### <span class="section-num">2.3</span> 使用CDLatex快速输入数学符号 {#使用cdlatex快速输入数学符号}

spacemacs已经在Org layer中安装并配置cdlatex默认随着org mode启动。

在spacemacs中使用cdlatex非常简单只需要按下 `` ` `` 就自动唤醒了cdlatex的三页快捷键
(背后是唤醒了 `cdlatex-math-symbol` 命令 )。

{{< figure src="2026-03-02-16.28.39-cdlatex.png" caption="<span class=\"figure-number\">Figure 1: </span>`` ` `` 唤醒cdlatex" >}}

然后可以根据页面提示快速的执行希腊字符的插入。

| 快捷键   | 功能            | 示例（输入→生成）                 |
|-------|---------------|---------------------------|
| `\frac`  | 快速插入分式    | `\frac` → `\frac{}{}` （光标自动定位到分子） |
| `\int`   | 积分符号（支持上下限） | `\int` → `\int_{}^{}`             |
| `\sum`   | 求和符号        | `\sum` → `\sum_{}^{}`             |
| `\alpha` | 希腊字母（缩写更快捷） | `\a` → `\alpha` 、 `\b` → `\beta` |
| `^`      | 上标            | `x^2` → `x^{2}` （自动补全大括号） |
| `_`      | 下标            | `x_1` → `x_{1}`                   |
| C-c &lt; | 左箭头（≤、&lt; 等符号） | C-c &lt; → `\leq`                 |
| C-c &gt; | 右箭头（≥、&gt; 等符号） | C-c &gt; → `\geq`                 |
| C-c (    | 括号自动补全    | (x+y) → `\left(` x+y `\right)`    |

cdlatex 有三页快捷键，每个页面的符号通过 cdlatex-math-symbol-alist 配置:

```emacs-lisp { linenos=true, linenostart=1 }
;; ========== CDLaTeX 三页快捷键 自定义数学符号 ==========
(setq cdlatex-math-symbol-alist
      '((?a ("\\alpha" "\\forall"))      ; 按 `a 输入 \alpha，按 ``a 输入 \forall
        (?b ("\\beta"  "\\bigcap"))      ; 按 `b 输入 \beta，按 ``b 输入 \bigcap
        (?i ("\\in"    "\\imath" "\\infty"))       ; 自定义 i 键
        (?0 ("\\emptyset"))))            ; 自定义数字键
```

如果我们要为某个按键添加或者修改映射的希腊字母，只需要按照对应的格式填入即可。

当然这个列表要随着我对cdlatex使用的深入而不断的优化，这是一个长期迭代的过程。这
个长期也是长期主义的长期。

当然我们也可快速的修饰数学符号。在数学环境中（比如两个$之间），可以通过输入字符，
然后按下单引号再加上候选修饰快捷键来快速修饰。比如 `R'b` 这三个键实现的功能是把
数学符号 `R` 变成 `\(\mathbf{R}\)` ， 在按下单引号（调用了命令
`org-cdlatex-math-modify` ）的那一刻，会有一个如下的菜单弹出：

{{< figure src="2026-03-02-17.29.34-cdlatex-modifier.png" caption="<span class=\"figure-number\">Figure 2: </span>单引号唤醒数学符号修饰符" >}}

当然，可以通过参照 `cdlatex-math-modify-alist-default` 的值，修改
`cdlatex-math-modify-alist` 以增加数学修饰符。这也是一个不断精进的过程。


## <span class="section-num">3</span> 文档输出 {#文档输出}

命令 `org-export-dispatch` 唤醒输出窗口，选择 `l o` 就可以输出pdf 并打开。


## <span class="section-num">4</span> 技巧汇总 {#技巧汇总}


### <span class="section-num">4.1</span> 自动删除临时文件 {#自动删除临时文件}

\\(\mathbf{\LaTeX}\\)编译过程中会产生很多临时文件，可以通过如下设置自动删除这些过
程文件。

```emacs-lisp
;; pdf编译成功之后，自动删除以下后缀的文件，让文件夹更加的清爽。
(setq org-latex-logfiles-extensions
      (quote ("lof" "log" "thm" "xdv" "out" "lot" "tex~" "aux"
              "idx"  "toc" "nav" "snm" "vrb" "dvi" "fdb_latexmk"
              "blg" "brf" "fls" "entoc" "ps" "spl" "bbl")))
```


### <span class="section-num">4.2</span> 默认使用PDF tool打开PDF {#默认使用pdf-tool打开pdf}

可以在Emacs中打开PDF，设置如下：

```emacs-lisp
(setq org-file-apps
      '(("\\.pdf\\'" . emacs)
        (auto-mode . emacs)))
```


### <span class="section-num">4.3</span> 修改预览\\(\mathbf{\LaTeX}\\)公式图片的地址 {#修改预览-mathbf-latex-公式图片的地址}

预览\\(\mathbf{\LaTeX}\\)公式是通过插入图片的形式完成的，这些图片可以指定到专门的
文件夹。

```emacs-lisp
;; set the org latex preview directory
(setq org-preview-latex-image-directory "~/temp/ltximg/")
```


### <span class="section-num">4.4</span> 控制图片在TeX中的宽度 {#控制图片在tex中的宽度}

可以在配置文件中设置图片在TeX中的宽度：

```emacs-lisp
;; DONE ;;;;;;;;;;控制export 的 Tex文件中图片的宽度;;;;;;
(setq org-latex-image-default-width "0.6\\linewidth")
```


## <span class="section-num">5</span> 常见问题 {#常见问题}


### <span class="section-num">5.1</span> 中文编译不显示中文字符 {#中文编译不显示中文字符}

记得使用CTeX包或者文档类。
