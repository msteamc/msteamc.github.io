---
title: "Helm: 让Emacs如虎添翼"
summary: "Helm 整合 buffer 管理、文件查找、命令检索、代码导航等核心功能，无需切换多个插件，统一交互逻辑。"
lastmod: 2026-02-27T17:28:00+08:00
tags: ["tool", "helm", "emacs"]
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

大约2008年，我开始使用Emacs，到现在差不多18年了。我曾无数次被“找东西”这件事打断
思路——切换buffer要翻半天列表，查找文件要输入完整路径，执行命令要拼命回忆完整指令，
哪怕是简单的检索，都要多花好几步操作。直到我遇到了Helm，这个被称为“Emacs瑞士军刀”的
扩展插件，彻底重构了我使用Emacs的方式，让每一次操作都变得高效又流畅。

如果你也在被Emacs的“检索繁琐”困扰，如果你想让自己的Emacs操作效率翻倍，那么Helm就
是你想要的那个利器。本文从基础安装到进阶技巧，从核心功能到实战场景，帮你零门槛上
手这个Emacs必备神器。注意：本文中的快捷键都是基于spacemacs配置框架。


## <span class="section-num">1</span> 什么是Helm？ {#什么是helm}



很多人第一次接触 [Helm](https://emacs-helm.github.io/helm/) ，会误以为它只是一个“高级搜索插件”，但其实它的核心价值，是
统一Emacs的各类交互场景。Helm是anything插件的fork版本，经过多年的迭代优化，已经
成为Emacs生态中最成熟、最强大的交互框架之一。

它的核心逻辑很简单：用“实时模糊过滤+统一交互界面”，替代Emacs原生的繁琐检索方式。
无论是buffer管理、文件查找、命令执行，还是代码导航、文献管理，都能通过Helm的统一
入口完成，无需切换多个插件，也无需记忆复杂的操作路径，让你专注于内容创作，而非操
作本身。

一句话总结：Helm不是“锦上添花”，而是能让你从“勉强用Emacs”到“爱上用Emacs”的关键工
具，适合所有Emacs用户——不管你是刚入门的新手，还是深耕多年的老手。


## <span class="section-num">2</span> Helm核心功能 {#helm核心功能}



Helm的功能覆盖了Emacs日常使用的绝大多数场景，而且每一个功能都精准击中了原生操作
的痛点。下面重点拆解几个高频实用功能，让你直观感受它的强大。


### <span class="section-num">2.1</span> 缓冲管理（helm-buffers-list） {#缓冲管理-helm-buffers-list}



Emacs原生的buffer管理（C-x C-b），当打开的buffer数量较多时，需要翻页查找，操作繁
琐且耗时。而Helm的buffer管理，完美解决了这个问题：

-   实时模糊匹配：输入buffer名称的任意字符，Helm会即时过滤结果，无需输入完整名称；

-   便捷操作：选中buffer后，按Enter切换，按C-d直接关闭，无需额外快捷键；

-   覆盖原生：只需将helm-buffers-list绑定到C-x C-b，就能直接替代原生操作，零学习成本。

我自己的使用体验是：以前切换buffer要花10秒左右翻找，尤其是当buffer有非常多的时候
用了Helm后，3秒内就能定位到目标buffer，极大提升了操作流畅度。


### <span class="section-num">2.2</span> 文件查找（helm-find-files） {#文件查找-helm-find-files}



原生的文件查找（C-x C-f）需要输入完整的文件路径，一旦路径较深，不仅容易输错，还
需要频繁按Tab补全。而Helm的文件查找功能，堪称“文件检索天花板”：

-   模糊匹配+自动补全：输入文件名、目录名的任意字符，实时过滤结果，支持多级目录模
    糊检索；

-   内置文件操作：选中文件后，然后按下 `C-z` 就会出现很多关于这个文件的操作。

-   历史记录：自动记录最近打开的文件，输入时优先匹配，重复打开文件更高效。


### <span class="section-num">2.3</span> 命令检索（helm-M-x） {#命令检索-helm-m-x}



对于Emacs新手来说，最头疼的就是记不住海量的命令。而Helm-M-x完美解决了这个痛点，
它替代了原生的M-x命令，支持模糊匹配命令名称。我把这个命令绑定在 `SPC SPC` 上。

比如你想执行“打开init.el配置文件”的命令（find-file ~/.emacs.d/init.el），无需完
整输入，只需在Helm界面输入“init”，就能快速定位到相关命令，按Enter直接执行。哪怕
是记不住命令的完整名称，只要记得关键词，就能轻松找到。


### <span class="section-num">2.4</span> 拓展适配 {#拓展适配}



Helm的强大之处，不仅在于自身的核心功能，更在于它庞大的拓展生态。它可以与Emacs主
流插件无缝联动，实现更进阶的需求：

-   搭配helm-projectile：实现项目内文件快速定位，比如用
    `helm-projectile-find-file-dwim` 模糊查找项目中的任意文件，适合项目开发；

-   搭配helm-gtags：实现代码导航，比如用M-.跳转到函数定义、M-,返回上一级，提升代码
    阅读效率；

-   搭配helm-bibtex：实现文献管理，快速搜索、插入引用、打开PDF，适合学术研究；

-   搭配helm-swoop：实现文本内模糊搜索，快速定位关键词，替代原生的搜索功能。


## <span class="section-num">3</span> Helm安装与基础配置 {#helm安装与基础配置}




### <span class="section-num">3.1</span> spacemacs自带helm layer {#spacemacs自带helm-layer}



当前我使用spacemacs，spacemacs自带了[helm layer](https://www.spacemacs.org/layers/+completion/helm/README.html)。没事儿干的时候，我喜欢读
spacemacs的使用说明书，常读常新，经常会发现一些巧思。对于自己日常的习惯操作我也
会在文档中查阅看看有没有更加快捷的方法，正所谓“无限进步”。

如果你不用 spacemacs（当然我强烈推荐你使用这个配置框架），可以自行安装。常见的有
两种安装方式。


### <span class="section-num">3.2</span> 自行安装方式一：通过packages.el安装（推荐） {#自行安装方式一-通过packages-dot-el安装-推荐}



这是最便捷的安装方式，Emacs原生支持，步骤如下：

<div class="verse">

1. 在init.el中添加软件源（若未添加）<br />
(require 'package)<br />
(add-to-list 'package-archives '("melpa" . "<https://melpa.org/packages/>") t)<br />
(package-initialize)<br />
<br />
2. 执行以下命令安装Helm<br />
M-x package-refresh-contents （更新软件包列表）<br />
M-x package-install （输入helm，回车安装）<br />

</div>


### <span class="section-num">3.3</span> 自行安装方式二：通过源码安装（不推荐） {#自行安装方式二-通过源码安装-不推荐}



1.  从GitHub下载源码：<https://github.com/emacs-helm/helm>
2.  解压源码包到Emacs的elisp目录（通常是~/.emacs.d/elisp/）

3.  在init.el中添加加载配置：

<!--listend-->

```emacs-lisp
(add-to-list 'load-path "~/.emacs.d/elisp/helm")
(require 'helm)
(require 'helm-config)
```


## <span class="section-num">4</span> 我常用的命令 {#我常用的命令}



这部分是我日常使用Helm的汇总。说实话，至今Helm依然能不断地给我惊喜，我的效率也随
着这些惊喜不断地提升。


### <span class="section-num">4.1</span> `helm-recentf` {#helm-recentf}



通过 `SPC f r` 调用命令 `lazy-helm/helm-recentf`

{{< figure src="emacs-helm-recentf.png" caption="<span class=\"figure-number\">Figure 1: </span>Emacs Helm 调用 `SPC f r` 命令" >}}

我经常使用这个命令来调用最近打开的文件。注意在这个buffer中右下角有一个 `C
z(actions)` 提示。可以在这个页面中按下组合按键 `C z` (ctrl+z)。会有一个动作列表
弹出来供你选择：

{{< figure src="2026-02-26-22-16-42-c-z.png" caption="<span class=\"figure-number\">Figure 2: </span>`C z` 唤醒的动作菜单。" >}}

这个菜单提供了很多方便的命令，比如在另一个窗口打开文件，在另一个frame中打开文件，
跳转到这个文件所在的文件夹，对比这个文件，复制这个文件，删除这个文件等等一系列操
作。


### <span class="section-num">4.2</span> `helm-mini` {#helm-mini}



通过 `SPC b b` 调用 `lazy-helm/helm-mini` 命令，唤醒 `helm-mini` 窗口，这个窗口
和 `helm-recentf` 的区别在于不仅包含了 `helm-recentf` 的内容而且包含了当前打开的
所有buffer。可以说是 `helm-recentf` 和 `helm-buffers-list` 两个命令的合集。


### <span class="section-num">4.3</span> 唤醒transient状态 {#唤醒transient状态}



在所有的helm buffer中都可以通过 `s-M-SPC` (shift+alt+SPC) 唤醒transient状态。唤
醒transient state之后就可以方便的使用单个键来实现多个候选目标之间的跳转已经对应
动作的选择。


### <span class="section-num">4.4</span> `helm-colors` {#helm-colors}



我设置 `SPC C l` 调用 `helm-colors` 命令，用来选取各种颜色。

{{< figure src="2026-02-26-22-46-01-helm-colors.png" caption="<span class=\"figure-number\">Figure 3: </span>使用 `SPC C l` 唤醒 `helm-colors`" >}}

在这个helm buffer中可以通过 `C z` 复制或者插入当前所选的颜色。


### <span class="section-num">4.5</span> `helm-faces` {#helm-faces}



这个命令把所有的主题配置收集在一起（包括对应的字号，颜色，字体等）。以前我使用
`describe face` 到处找配色设置，现在用 `helm-faces` 一把搞定。


### <span class="section-num">4.6</span> `helm-documentation` {#helm-documentation}



Spacemacs 中自带了一份Org格式的helm的使用文档。闲来无事可以多读几遍，一定会有新
的感悟和收获。


### <span class="section-num">4.7</span> `helm-register` {#helm-register}



关于register我一直没有用起来，平常我都用bookmark比较多。register的便利在我这里并
没有发挥出来。


### <span class="section-num">4.8</span> helm buffer中的 `C-c` {#helm-buffer中的-c-c}



唤醒一个helm buffer之后可以继续执行 `C-c` 这个时候唤醒一个快捷键菜单进一步对helm
buffer进行操作。这个快捷键菜单如下

{{< figure src="2026-02-27-08-48-31_helm-c-c.png" caption="<span class=\"figure-number\">Figure 4: </span>在Helm菜单中执行 `C-c` 唤醒新的菜单" >}}

这里如果继续按下 `l` 就会把helm buffer的相对行号给显示出来。当然也可以通过设置

```emacs-lisp
(add-hook 'helm-after-initialize-hook
          'helm-init-relative-display-line-numbers)
```

(helm-init-relative-display-line-numbers spacemacs//hide-cursor-in-helm-buffer spacemacs//prevent-minibuffer-escape helm-reset-yank-point spacemacs//helm-prepare-display)

来实现helm buffer里面默认显示行号。显示行号之后有两个方便的指令：

1.  `M-%d` 在当前行之前的第 `%d` 行上执行默认指令；
2.  `C-%d` 在当前行之后的第 `%d` 行上执行默认指令；

比如我使用 `helm-recentf` 唤醒最近使用文档的helm buffer。就可以使用 `M-%d` 和
`C-%d` 这两个命令在当前行的第1到9个文件之间快速实现打开文件（打开文件是默认指令）。

好，让我们回到 `C-c` 唤醒的快捷键菜单。另一个我用的比较多的是 `C-f` 。该指令执行
的是 `helm-follow-mode` 命令。具体结果是：在helm buffer中上下移动行，就可以在另
一个窗口中显示当前行对应的buffer。不用等按下回车。这对我要快速预览一系列文件来说
非常好用。尤其是当我在一个项目中搜索某个关键词，这个关键词在该项目的很多文件都出
现了。通过打开 `helm-follow-mode` 可以在多个文件之间快速跳转，然后快速浏览该关键
词在不同文件中的上下文。


### <span class="section-num">4.9</span> 标记helm buffer的候选项 {#标记helm-buffer的候选项}



以 `helm-recentf` 唤醒的最近文档buffer为例，我们可以一次标记多个文件，然后对这个
文件执行同一个动作，实现对多个文件的批处理。具体操作为：

1.  `C-@` 标记当前候选项；
2.  `M-a` 取消标记当前候选项；
3.  `M-u` 取消标记所有被标记的候选项；
4.  `M-m` 标记所有候选项，再次按下就取消标记所有候选项；


### <span class="section-num">4.10</span> `helm-resume` {#helm-resume}



`SPC r l` 调用 `lazy-helm/helm-resume` 来重新打开上次打开的那个helm buffer。


### <span class="section-num">4.11</span> helm buffer中的搜索 {#helm-buffer中的搜索}



通常我在一个helm buffer中直接输入就可以得到我想要的目标。但是helm 支持一些更加准
确的匹配选项。具体来说有以下几条：

1.  通过 `*` 匹配major mode。比如 `*lisp` 匹配major mode是 `lisp` 的buffer。当然
    可以用 `!` 表达相反的概念。 `*!lisp` 表示匹配major mode不是 `lisp` 的buffer。
2.  通过 `@` 搜索buffer 内容而不是名字。 比如 `@foo` 搜索文件内容包含 `foo` 的
    buffer。当然 `@!foo` 表示，内容不包含 `foo` 的buffer。


## <span class="section-num">5</span> Helm V.S. 同类工具：为什么选择Helm？ {#helm-v-dot-s-dot-同类工具-为什么选择helm}



Emacs生态中，还有Ivy、Consult等类似的交互插件，很多人会纠结该选哪一个。这里客观
对比一下，帮你做出选择：

-   Helm vs Ivy：Ivy更轻量、启动更快，但功能相对简单，适合追求简洁的用户；Helm功能
    更全面、拓展生态更完善，多栏显示能展示更多信息，适合需要复杂操作的场景。对于
    Ivy的速度问题我当前使用的是mac mini M4，对于Helm的反应几乎是瞬间的，看不到有任
    何的延迟。

-   Helm vs Consult：Consult更注重与Emacs原生功能的融合，配置更简洁，但社区支持和
    拓展适配不如Helm。Consult的一致性也不如Helm。

我的建议是：如果你是新手，想快速上手、一站式解决所有检索需求，选Helm；如果你是老
手，追求轻量和简洁，可尝试Ivy或Consult。但对于大多数用户来说，Helm的“全能性”和
“易用性”，足以满足日常使用的所有需求。我也是在折腾了Ivy和Consult之后选择在
spacemacs中老老实实使用Helm。


## <span class="section-num">6</span> 总结：Helm值得你花10分钟尝试 {#总结-helm值得你花10分钟尝试}



使用Helm之后，它给我带来的最大改变，不是“学会了一个新插件”，而是“重构了我的Emacs
操作逻辑”——从以前的“被动检索”，变成了现在的“主动高效定位”。

它不需要你花费大量时间学习，花10分钟安装配置，绑定几个常用快捷键，就能快速上手；
它也不会增加你的操作负担，反而能帮你节省大量重复检索的时间，让你更专注于自己的工
作（开发、写作、研究）。

如果你也在使用Emacs，如果你也想提升操作效率，不妨试试Helm。相信我，它会成为你
Emacs中最常用、最离不开的插件之一。

最后，附上Helm官方Wiki链接，如果你想深入学习，可以参考官方文档：
<https://github.com/emacs-helm/helm/wiki>
