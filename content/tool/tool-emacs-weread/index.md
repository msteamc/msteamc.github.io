---
title: "用Emacs管理微信读书笔记"
summary: "微信读书的阅读笔记要变成Org-roam的节点，进而变成我的知识网络中的节点，以备随时调用。"
lastmod: 2026-03-17T11:37:11+08:00
tags: ["tool", "org", "emacs", "roam"]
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

## <span class="section-num">1</span> 说明 {#说明}

首先，我不是要在Emacs里面打开微信读书。我只是在Emacs里管理微信读书的读书笔记。如果要在Emacs里面打开微信读书，需要配置Emacs的浏览器功能，可能懒猫的EAF会帮上忙，不过我对Emacs里使用浏览器不感冒。我更倾向于使用chrome完成信息搜集功能。

在此之前，我完成了以下流程：

1.  使用Org noter为zotero的论文记录笔记，并放到Org Roam的管理体系中；
2.  使用Org Roam构建卡片式笔记系统，让笔记节点互相连接，构建知识网络；
3.  使用Org Capture来撰写博客文章，并输出为markdown和tex；
4.  使用zotero管理参考文献并自动输出bibtex；

今天这篇博文记录如何使用Emacs来管理微信读书笔记。一个完整的信息流应该是：长大喇叭口输入，提取信息，记录笔记，整理笔记，输出结果。记录和整理笔记的过程是一个不断思考的过程。笔记整理完成的那一刻，一篇文章应该准备的差不多了。

我的信息输入有以下几个：

1.  阅读论文，通过org-noter记录笔记，变成org-roam的节点；
2.  阅读经典，通过微信读书记录感悟，最后变成org-roam的节点；


## <span class="section-num">2</span> 背景 {#背景}

我是微信读书的重度用户，每个月5块钱挑战30天阅读30小时，一年也才60块钱。比包月会员划算且更能督促我手不释卷。我在阅读的过程中，经常会做一些笔记。时间久了我就想把自己的笔记管理起来。使用Org Roam正好可以把一本书的笔记作为一个node。大致思路是：

微信读书 → 写笔记 → 使用浏览器笔记助手导出笔记 → 把一本书的笔记创建成一个org
roam文件 → 整理输出博文


## <span class="section-num">3</span> 浏览器配置 {#浏览器配置}

在浏览器中我使用 [微信读书笔记助手](https://chromewebstore.google.com/detail/%E5%BE%AE%E4%BF%A1%E8%AF%BB%E4%B9%A6%E7%AC%94%E8%AE%B0%E5%8A%A9%E6%89%8B/cmlenojlebcodibpdhmklglnbaghpdcg?hl=zh-CN&utm_source=ext_sidebar) 这个插件导出符合Org格式的笔记。chrome插件商店中有很多支持导出微信读书笔记的插件，之所以选中这个，是因为它支持 **自定义笔记导出格式** 。基于此我就可以把笔记导出的格式变成Org格式，同时还可以把Org的时间标签格式套在这个插件的自定义格式里面。

这个插件的设置相对简单，找到该插件的配置页面，去“想法”区域设置相关参数，具体为：

| 参数   | 值                                           |
|------|---------------------------------------------|
| 想法标注前缀 | `#+begin_wereadnote *【引用原文】\(\rightarrow\)*` |
| 想法标注后缀 | 设置为空                                     |
| 想法前缀 | `*【读书笔记】\(\downarrow\)*  [{createTime}]` |
| 想法后缀 | `#+end_wereadnote`                           |

具体设置截图为：

{{< figure src="2026-03-06-17.24.49-weread-assistant.png" caption="<span class=\"figure-number\">Figure 1: </span>微信读书笔记助手的配置。" >}}

另外，把标题区域的格式从markdown的 `#` 改为 Org的 `*` ，可以灵活配置。

注意我设置每条笔记导出都在一对 `begin_wereadnote` 和 `end_wereadnote` 中。

导出的动作很简单直接在Chrome中点击微信读书笔记的按钮然后导出我的想法就行。如下图所示：

{{< figure src="2026-03-06 17.40.17-weread-export-chrome.png" >}}

点击“获取我的想法”即可，这个时候你的读书笔记已经在系统的粘贴板里面了。到Emacs的
Org Roam 缓冲区中执行粘贴命令就行 （ `yank` ，我一般绑定在 `C-y` 这个组合键上）。

比如我的一条笔记按照如上格式导出后是：

{{< figure src="2026-03-06-17.48.16-weread-export-example.png" >}}

只要回到Org中，就到了我的舒适区了。我可以灵活的设置这对环境的导出格式。接下来，我就设置导出到 hugoblox的博客中的css格式和到处到latex后的格式。


## <span class="section-num">4</span> 导出到hugoblox的网页css设置 {#导出到hugoblox的网页css设置}

在 `assets/css/` 中创建 `custom.css` ，并设置css格式，我喜欢蒂芙尼蓝色，所以我的设置如下：

```css
/* ========== 读书笔记 - wereadnote（高级蒂芙尼配色版） ========== */
.wereadnote {
  /* 基础排版 */
  line-height: 1.75;
  font-size: 15px;
  font-family: "PingFang SC", "Source Han Serif CN", "KaiTi", serif;
  font-weight: 400;

  /* 蒂芙尼核心配色：浅蒂芙尼蓝基底，与正文区分 */
  background-color: rgba(242, 250, 248, 0.92); /* 浅蒂芙尼蓝，高级不艳 */
  color: #23524b; /* 更深的蒂芙尼墨绿，批注层级清晰 */
  border: 1px solid rgba(216, 236, 230, 0.9);
  border-left: 9px solid #81c1b3; /* 经典蒂芙尼蓝侧边线，高级辨识度 */

  /* 高级质感细节 */
  border-radius: 30px;
  padding: 24px 28px;
  margin: 18px 0;
  box-shadow: 0 3px 8px rgba(180, 220, 212, 0.04);

  /* 双模式适配+高级渲染 */
  color-scheme: light dark;
  mix-blend-mode: normal;
  transition: all 0.3s ease;
}


/* hover交互增强（提升高级感） */
.weread:hover, .wereadnote:hover {
  box-shadow: 0 5px 12px rgba(180, 220, 212, 0.1);
  transform: translateY(-2px);
}
.dark .weread:hover, .dark .wereadnote:hover {
  box-shadow: 0 5px 12px rgba(60, 90, 84, 0.18);
}
```

在网页中导出的样子为：

{{< figure src="2026-03-06-17.53.35-weread-hugo-css-ex.png" >}}

你可以根据自己的需求来设置相关的格式。


## <span class="section-num">5</span> 导出到latex然后生成PDF {#导出到latex然后生成pdf}

生成的tex文档也会包含一对 `wereadnote` 如下图所示。

{{< figure src="2026-03-06-17.57.02-weread-tex.png" >}}

接下来我就可以在tex的文档类里面配置 `wereadnote` 的格式。我的设置如下

```latex
\RequirePackage{tcolorbox} % 核心：实现彩色盒子/自定义环境
\tcbuselibrary{skins, breakable,shadows,raster} % 加载阴影、可换行、高级样式库
% ========== 1. 定义颜色：复刻蒂芙尼配色（对应CSS的色值） ==========
\definecolor{wereadnote-bg}{RGB}{242,250,248} % 笔记背景：#F2FAF8
\definecolor{wereadnote-text}{RGB}{35,82,75} % 笔记文字：#23524B
\definecolor{wereadnote-border}{RGB}{216,236,230} % 笔记边框：#D8ECE6
\definecolor{wereadnote-side}{RGB}{129,193,179} % 笔记左侧线：#81C1B3
% ========== 2. 读书笔记环境：wereadnote（左侧蒂芙尼蓝边 100% 生效） ==========
\newtcolorbox{wereadnote}[1][]{
  breakable,
  width=\linewidth,
  boxrule=1pt,
  colframe=wereadnote-border,
  colback=wereadnote-bg,
  coltext=wereadnote-text,
  fontupper=\fontsize{8pt}{10pt}\selectfont, % 15pt字号，行高1.75
  fontfamily=KaiTi,       % 楷体
  rounded corners=10pt,
  shadow={3pt}{3pt}{8pt}{0.04}{wereadnote-border!30},
  % 核心修复：用leftupper=4pt 实现左侧纯色边栏（替代overlay绘制）
  leftupper=4pt,          % 左侧预留4pt宽度的边栏
  colupper=wereadnote-side, % 边栏颜色（蒂芙尼蓝）
  % 调整内边距：原left=28pt 改为 left=32pt（28+4），保证文字位置不变
  left=32pt, right=28pt, top=24pt, bottom=24pt,
  % 保留hover交互
  underlay boxed title={\if\tcb@mouseover\relax
    \tcbset{shadow={5pt}{5pt}{12pt}{0.1}{wereadnote-border!50}}
  \fi},
  #1
}
```

生成的PDF中显示的样式为：

{{< figure src="2026-03-06-18.28.58-weread-tex-pdf.png" >}}

我也不知道为什么最左边的那个宽的边框没有实现。不过已经初具形态。


## <span class="section-num">6</span> zotero中导入所读书籍并导出bibtex {#zotero中导入所读书籍并导出bibtex}

之前的一篇博文我介绍了如何使用zotero管理参考文献，并使用zotero的 better bibtex插件和zotmoov插件来管理bibtex和pdf。

当我阅读一篇经典书籍的时候我也希望这个书的bibtex能够在我的书库中出现。在zotero中也可以方便的完成，只要找到这个书的ISBN号，然后点击 “Add Item(s) by Identifier”按钮就行。

之后导出bibtex。只要去需要导出的文件夹上选择导出，然后选择保持更新better bibtex
就可以自动更新bib文件（当库文件有变化的时候）。


## <span class="section-num">7</span> 总结 {#总结}

本文介绍我是如何使用Emacs管理我的微信读书笔记。涉及到的工具有：

1.  chrome： 网页版微信读书；
2.  chrome插件：微信读书笔记助手；这个插件的最大优点是可以自定义笔记的导出格式；
3.  Emacs Org Roam：用Org Roam管理导出的笔记；构建自己的知识网络；
4.  zotero：使用zotero和插件better bibtex管理zotero书库的bibtex。

通过设置，我就只用专心读书记笔记，之后的一切就丝滑衔接上了。接下来就要当个书虫，把我收藏的那些经典抽丝剥茧，一本一本的啃完。
