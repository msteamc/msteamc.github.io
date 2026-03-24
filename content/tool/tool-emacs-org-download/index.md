---
title: "Org download: Emacs Org中的图片获取和管理利器"
summary: "Org download 是 Org Mode 生态中最主流的图片插入与管理扩展，由 abo-abo 开发维护， 核心功能是让图片、截图等文件一键存入 Org 文档，彻底解决原生 Org 插入图片繁琐的问 题，是笔记、文档、博客写作的必备工具。"
lastmod: 2026-02-27T15:41:00+08:00
tags: ["emacs", "org"]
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

## <span class="section-num">1</span> 简介 {#简介}



[Org download](https://github.com/abo-abo/org-download) 是 Org Mode 生态中最主流的图片插入与管理扩展，由 abo-abo 开发维护，
核心功能是让图片、截图等文件一键存入 Org 文档，彻底解决原生 Org 插入图片繁琐的问
题，是笔记、文档、博客写作的必备工具。

通过org download，我们可以把五个来源的图片拖拽到Emacs Org文件中。这五个来源是：

1.  浏览器器的图片。
2.  文件浏览器中的图片。在 `dired` 中可以通过 `0 w` 获取图片的地址。
3.  使用 `org-download-yank` 获得的图片。该图片保存在 `kill-ring` 中。
4.  使用截图工具获得的截图。在macos上，可以使用截图命令工具 `screencapture` 获得截图。
5.  剪切板中的图片。使用 `org-download-clipboard` 获取(使用该命令需要通过brew安装
    `pngpaste` 命令)。


## <span class="section-num">2</span> 使用场景 {#使用场景}



常见的适用场景包括：

1.  Org 笔记插入配图，这也是我经常使用的场景。
2.  技术文档 / 博客写作实时贴图。
3.  学习笔记整理截图与资料。
4.  项目文档管理本地与网络图片。

当然，以上场景都需要基于Emacs的Org模式。


## <span class="section-num">3</span> 安装方式 {#安装方式}

当前这个包已经集成在spacemacs的Org layer中。使用spacemacs可以开箱即用。

使用其他Emacs配置可以通过如下两种方式安装：

1.  包管理器安装（推荐）：M-x package-install RET org-download RET
2.  手动安装：下载 org-download.el 加入 load-path 后 require。


## <span class="section-num">4</span> 基础配置 {#基础配置}



在spacemacs中，我的配置如下：

```emacs-lisp { linenos=true, linenostart=1 }
(defun org/init-org-download ()
  (use-package org-download
    :commands (org-download-enable
               org-download-yank
               org-download-screenshot)
    :init
    (add-hook 'org-mode-hook 'org-download-enable)
    (spacemacs/declare-prefix-for-mode 'org-mode "miD" "download")
    (spacemacs/set-leader-keys-for-major-mode 'org-mode
      "iDy" 'org-download-yank
      "iDs" 'org-download-screenshot)
    :config
    (setq-default org-download-image-dir "~/images/byOrgDownload")
    (setq org-download-screenshot-method "screencapture -i %s")
    (setq org-download-screenshot-file "~/images/byOrgDownload/orgdl.png")
    ))
```

其中 `:config` 部分设置了三个变量，其意义分别是：

1.  `org-download-image-dir` 设置图片保存地址。
2.  `org—download-screenshot-method`  设置截图命令。
3.  `org-download-screenshot-file` 设置图片名称格式。

另外 `org-download-timestamp` 设置为 `t` 。这样会在截图的命名前面默认加上日期，
生成的图片最终会被命名为 `年-月-日_时-分-秒_orgdl.png` 格式。比如下面的这个图片
就是我截屏当前Org文件缓冲区中的图片。

{{< figure src="2026-02-26_15-32-03_orgdl.png" caption="<span class=\"figure-number\">Figure 1: </span>使用 `org-download-screenshot` 截屏当前Org缓冲区的结果" >}}


## <span class="section-num">5</span> 常用流程 {#常用流程}



我经常使用三个流程：一、从网络上下载图片；二、使用截图工具截图。三、从剪切板获取
图片。

一、从网络上下载图片，首先在网络上找到自己想下载的图片，右键复制图片地址。然后进
入Emacs Org文件。调用命令 `org-download-image` ，在minibuffer中输入刚刚复制的图
片地址，Org download会自动下载图片，并把图片保存在 `org-download-image-dir` 指定
的文件夹中。

二、使用截图工具截图。按照之前的配置。调用 `org-download-screenshot` 会自动唤醒
`screencapture` 截图工具，然后把截图保存在 `org-download-image-dir` 指定的文件夹
中。

三、当我从某个软件制作了一幅图片之后，会有一个复制图片按钮，点击这个按钮，图片就
进入了操作系统的剪切板（clipboard）。调用 `org-download-clipboard` 就会把这个图
片插入到当前的Emacs Org文件中。这个命令还有一个附带的好处：它会把对应的图片自动
的放到 `org-download-image-dir` 中。本文的封面就是在剪映中创建的，然后复制为png
插入到当前的文件中。

{{< figure src="2026-02-26_15-53-17_orgdl.png" caption="<span class=\"figure-number\">Figure 2: </span>当前文件的封面就是通过 `org-download-clipboard` 插入并管理的" >}}


## <span class="section-num">6</span> 快捷键设置 {#快捷键设置}



在spacemacs中可以方便的为 `org-download` 常用的命令设置快捷键。我的配置如下：

```emacs-lisp
(spacemacs/set-leader-keys-for-major-mode 'org-mode
  "iDy" 'org-download-yank
  "iDs" 'org-download-screenshot
  "iDc" 'org-download-clipboard
  "iDi" 'org-download-image)
```
