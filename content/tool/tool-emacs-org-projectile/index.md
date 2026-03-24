---
title: "Emacs+Org+Projectile: Emacs里的项目管理"
summary: "在Emacs里，我通过Projectile和Org projectile实现项目管理功能。"
lastmod: 2026-03-06T22:29:00+08:00
tags: ["org", "emacs"]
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

Emacs的project.el提供了方便的项目管理方案，projectile 在此基础上提供了更加全面的
功能。我使用projectile来管理我的项目，使用org-projectile管理每个项目的代办事项。
本文介绍我在spacemacs里面使用projectile和Org-projectile的经验。


## <span class="section-num">1</span> 这两个包解决了什么问题 {#这两个包解决了什么问题}

1.  `Projectile` ：自动识别项目根目录（Git/Makefile/package.json/.projectile），
    一键搜文件、切项目、开终端、跑编译。

2.  `org-projectile` ：给每个项目绑定一个 TODOs.org，用 Org 强大的 TODO / 标签 /
    优先级 / 截止日期管理任务。一个项目一个代办，项目之间互不干扰。

3.  `合体效果` ：在哪写代码，就在哪记任务；切项目自动切任务清单；全局 Agenda 统一
    看所有项目待办。


## <span class="section-num">2</span> Projectile 的安装和配置 {#projectile-的安装和配置}

spacemacs已经自带projectile，并且和Helm深度集成。因为projectile是一个全局的功能
所以我把相关功能都绑定到全局快捷键上：

在spacemacs的 spacemacs-project layer上定义了如下快捷键(不需要用脑子记住这些快捷
键，用肌肉记住。我一般使用 `M-x` 多敲几次就形成肌肉记忆了。)：

```emacs-lisp
(spacemacs/set-leader-keys
  ;; File path
  "fyC" 'spacemacs/projectile-copy-file-path-with-line-column
  "fyD" 'spacemacs/projectile-copy-directory-path
  "fyL" 'spacemacs/projectile-copy-file-path-with-line
  "fyY" 'spacemacs/projectile-copy-file-path
  ;; Project
  "p!" 'projectile-run-shell-command-in-root
  "p&" 'projectile-run-async-shell-command-in-root
  "p%" 'projectile-replace-regexp
  "pa" 'projectile-toggle-between-implementation-and-test
  "pb" 'projectile-switch-to-buffer
  "pc" 'projectile-compile-project
  "pu" 'projectile-run-project
  "pd" 'projectile-find-dir
  "pD" 'projectile-dired
  "pe" 'projectile-edit-dir-locals
  "pf" 'projectile-find-file
  "pF" 'projectile-find-file-dwim
  "pE" 'projectile-find-references
  "pg" 'projectile-find-tag
  "pG" 'projectile-regenerate-tags
  "pi" 'projectile-install-project
  "pI" 'projectile-invalidate-cache
  "pk" 'projectile-kill-buffers
  "pp" 'projectile-switch-project
  "pr" 'projectile-recentf
  "pR" 'projectile-replace
  "pT" 'projectile-test-project
  "pv" 'projectile-vc)
```

在Helm layer中也定义了helm-projectile的相关快捷键：

```emacs-lisp
(spacemacs/set-leader-keys
  "pb"  'helm-projectile-switch-to-buffer
  "pd"  'helm-projectile-find-dir
  "pf"  'helm-projectile-find-file
  "pF"  'helm-projectile-find-file-dwim
  "ph"  'helm-projectile
  "pp"  'helm-projectile-switch-project
  "pr"  'helm-projectile-recentf
  "sgp" 'helm-projectile-grep)
```

我根据自己的使用做了一些补充：

```emacs-lisp
(spacemacs/set-leader-keys
  "pa" 'helm-projectile-find-other-file
  "pf" 'helm-projectile-find-file-dwim
  "ps" 'projectile-save-project-buffers
  )
```

可以根据自己需要，随时定义这些快捷键，这也是Emacs的魅力所在。你的工作流永远都可
以优化。


## <span class="section-num">3</span> org- projectile安装和配置 {#org-projectile安装和配置}

在多项目并行的日常里，最痛苦的莫过于：代码在 Projectile 里切得飞快，待办却散在各
个 Org 文件，找项目任务要翻半天。

好在 Spacemacs 有一对黄金组合：Projectile 管项目，org-projectile 管项目专属待办。
代码、文档、TODO 全部归位，切换项目即切换任务清单，这才是 Emacs 里该有的工作流。

spacemacs自带org-projectile，只需要打开就行。

```emacs-lisp
;; 在 dotspacemacs-configuration-layers 里这样写
((org :variables
      org-projectile-projects-file "TODOs.org"))  ; 每个项目根目录下的任务文件名
```

让所有的项目TODO在agenda里面显示：

```emacs-lisp
;; 把所有项目的 TODOs.org 加入 org-agenda
(with-eval-after-load 'org-agenda
  (require 'org-projectile)
  (setq org-agenda-files
        (delete-dups (append org-agenda-files
                             (org-project-capture-todo-files)))))
```

在Org layer中定义了两个快捷键

```emacs-lisp
(spacemacs/set-leader-keys
  "aop" 'spacemacs/org-project-capture-capture
  "po" 'spacemacs/org-project-capture-goto-todos)
```


## <span class="section-num">4</span> 进阶技巧 {#进阶技巧}

技巧1.  自动添加项目标签。设置如下：

```emacs-lisp
(add-hook 'org-projectile-capture-template-hook
          (lambda () (setq org-tags (list (projectile-project-name)))))
```

每条任务自动带上项目名标签，这样就可以在Agenda 方便的筛选对应项目的代办。

技巧2. 切换项目时自动打开代办文件。设置如下：

```emacs-lisp
(setq projectile-switch-project-action
      (lambda () (spacemacs/org-project-capture-goto-todos)))
```

这样设置可以实现切换到某个项目之后，代码和代办一起打开。

技巧3. 自定义 Capture 模板（更美观）。我们可以像定义org capture模板一样定义org
   projectile capture的模板

```emacs-lisp
(setq org-projectile-capture-template
      "* TODO %?\n  - Created: %U\n  - Project: %a\n")
```


## <span class="section-num">5</span> 总结 {#总结}

Projectile + org-projectile 是 Spacemacs 里成本最低、收益最高的工作流之一：

1.  代码导航用 Projectile
2.  任务管理用 Org-projectile
3.  项目与任务强绑定。
4.  全局 Agenda 做总控。

从此告别「代码一堆、任务乱飞」。真正做到在哪开发，就在哪管理。
