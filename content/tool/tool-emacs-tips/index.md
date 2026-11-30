---
title: "Emacs技巧无限进步"
summary: "本文记录我使用Emacs效率提升的“啊哈”时刻。"
lastmod: 2026-04-02T19:40:30+08:00
tags: ["工具", "emacs"]
draft: true
image:
  filename: "featured.png"
  preview_only: true
  focal_point: "Center"
cover:
  image: "featured.png"
  style: "glass"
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

## <span class="section-num">1</span> 本文初衷 {#本文初衷}



关于VI和Emacs等编辑器的学习曲线，网上流传着一个经典的图如下所示。

{{< figure src="2026-02-27-learning-curve.jpg" caption="<span class=\"figure-number\">Figure 1: </span>不同编辑器的学习曲线" >}}

我比较关注VI和Emacs。可以看出VI的学习曲线比较陡峭，但是一旦掌握之后就没有什么好折腾的了。但是，Emacs的学习曲线却一直在曲折中前进。这也基本上符合我对Vi和Emacs的使用感受。对于Emacs，我经常觉得自己已经配置的很好了，突然在某个时刻，一个更好的实现方式跳出来，然后我恍然大悟，原来还可以这样做。本文就是这些时刻的记录。


## <span class="section-num">2</span> 压缩warning窗口的弹出 {#压缩warning窗口的弹出}

每次我使用Org输出latex文档的时候总是会弹出一个buffer告知一些不痛不痒的问题，通过以下方法把warning buffer弹窗禁掉：

```emacs-lisp
;; 设置只有出现error的时候才弹出warning窗口
(setq warning-minimum-level :error)
(add-to-list 'warning-suppress-types '(org-export))
```

只要你不想要某些告警弹出warning窗口都可以加进去，后来我又加入了 `ox-latex` 和
`emacs` ，整个世界清净了（属于无法解决warning，就解决提出warning的人）

```emacs-lisp
(add-to-list 'warning-suppress-types '(ox-latex))
(add-to-list 'warning-suppress-types '(emacs))
```


## <span class="section-num">3</span> 不要直接永久删除文件 {#不要直接永久删除文件}

在MacOS上（我没有测试其他系统），在Emacs里面执行文件删除动作，文件默认永久删除。这是很危险的事情，尤其是在dired buffer中，按下 `d` 再按下 `x` 就永久删除当前文件了。我希望能够先把文件删除到垃圾桶里，而不是永久删除，这样至少有个缓冲。设置如下：

```emacs-lisp
(setq delete-by-moving-to-trash t)
(if (eq system-type 'darwin)
    (setq trash-directory "~/.Trash"))
```

如果不限制操作系统，可以省去判断操作系统：

```emacs-lisp
(setq delete-by-moving-to-trash t)
(setq trash-directory "~/.Trash")
```


## <span class="section-num">4</span> Org中英文对齐的终极解决方案 `cnfonts` {#org中英文对齐的终极解决方案-cnfonts}

很长时间，我一直在寻找Emacs Org模式下的中英文对齐方案，直到找到了 [cnfonts](https://github.com/tumashu/cnfonts) 。

我的配置如下：

```emacs-lisp
(defun zclbasic/init-cnfonts()
  (use-package cnfonts
    :defer nil
    :init
    (setq cnfonts-use-face-font-rescale t)
    (setq cnfonts-profiles
          '("program" "org-mode" "read-book"))
    :config
    (define-key cnfonts-mode-map (kbd "C--") #'cnfonts-decrease-fontsize)
    (define-key cnfonts-mode-map (kbd "C-=") #'cnfonts-increase-fontsize)
    (setq cnfonts-directory "~/.spacemacs.d/private/cnfonts/")
    ))
```

可以通过 `cnfonts-switch-profile` 快速切换profile（会弹出菜单供选择）。也可以通过
`cnfonts-next-profile` 直接切换到下一个profile。

在spacemacs的 `user-init` 部分添加 `cnfonts-mode` 默认启动Emacs就唤醒cnfonts。

```emacs-lisp
(defun dotspacemacs/user-config ()
  "Configuration for user code:
This function is called at the very end of Spacemacs startup, after layer
configuration.
Put your configuration code here, except for variables that should be set
before packages are loaded."
  (cnfonts-mode 1)
  )
```


### <span class="section-num">4.1</span> 在Emacs中插入链接 {#在emacs中插入链接}

1.  使用 `org-insert-link` 命令插入可以插入 `org-store-link` 中保存的链接地址。
2.  使用 `org-cite-insert` 命令插入bibtex，但是这个需要在文件中提前设置好bib文件。
3.  使用 `org-ref-insert-ref-link` 命令插入当前文件中设置的标签。
4.  使用 `helm-org-in-buffer-headings` 命令列举当前orgbuffer的headline，方便插入到当前为止。


### <span class="section-num">4.2</span> 在Emacs中添加对dot语言的支持 {#在emacs中添加对dot语言的支持}

```emacs-lisp
;; 添加对dot的支持 brew install graphviz
(add-to-list 'org-babel-load-languages '(dot . t))
```

另外需要安装 graphviz

```shell
brew install graphviz
```
