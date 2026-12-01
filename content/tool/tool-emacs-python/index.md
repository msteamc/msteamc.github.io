---
title: "Emacs: python最佳IDE"
summary: "介绍了我在Emacs中使用python编程的一些配置。"
lastmod: 2026-12-01T14:34:43+08:00
tags: ["工具"]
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
    url: "#"
    label: 公众号
---

在Spacemacs中使用python，只需要在init.el中加入[python layer](https://www.spacemacs.org/layers/+lang/python/README.html)，然后稍加配置就可以愉快使用。具体添加过程可以参考python layer的文档。在此简单介绍自己的配置过程。

```emacs-lisp
(python :variables
        python-test-runner '(pytest nose)
        python-backend 'lsp
        python-enable-tools '(uv)
        python-formatter 'yapf
        python-enable-yapf-format-on-save t
        python-fill-column 80
        python-sort-imports-on-save t)
```


## <span class="section-num">1</span> 使用lsp作为补全工具 {#6509F8BA-2608-4863-B196-89E8C710B345}

首先安装lsp，我使用[pylsp](https://pypi.org/project/python-lsp-server/)，你也可以使用pyright（微软出的python lsp server）。

`brew install python-lsp-server`

在python layer的变量里面加上：

`(python :variables python-backend 'lsp)`

就自动设置server为pylsp，如果你要使用pyright，则需要特定设置：

`(python :variables python-backend 'lsp python-lsp-server 'pyright)`


## <span class="section-num">2</span> 保存文件时自动格式化python代码 {#7EC5BEBD-FB35-43DA-81B4-0D5250A1E724}

<div class="verse">

(python :variables<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;python-formatter 'yapf<br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;python-enable-yapf-format-on-save t)<br />

</div>

同时记得安装 `yapf` ，命令是 `brew install yapf flake8` 。


## <span class="section-num">3</span> 使用uv管理python项目 {#9F23D8B7-D713-4DEE-BB21-4DA64EA2D12A}

uv([github地址](https://github.com/astral-sh/uv)，[官方文档(英文)](https://docs.astral.sh/uv/)，[中文文档](https://hellowac.github.io/uv-zh-cn/))可以管控 Python 项目从环境、依赖、运行到打包发布的全流程，速度比传统工具快10–100 倍，其目的是替代 pip + venv +
pip-tools + poetry + pyenv + pipx + twine的全能工具。

安装UV
`brew install uv`


### <span class="section-num">3.1</span> UV主要功能详解 {#uv主要功能详解}

1.  虚拟环境管理（替代 venv/virtualenv）。

    自动创建 / 激活 / 管理虚拟环境，无需手动 `python -m venv`

    支持指定 Python 版本： `uv venv --python 3.12` 如果环境中没有3.12的python，uv
     会自动安装python。 `uv venv` 会自动在当前文件夹下创建 `.venv/` 子文件夹。如果要删除虚拟环境只需要删除 `.venv` 文件夹即可（执行命令 `rm -rf .venv` )。

    自动激活，直接 `uv run` 即可在环境内执行命令
2.  包管理（替代 pip）。安装 / 卸载 / 更新依赖： `uv add requests` 、 `uv remove
          requests` 、 `uv upgrade` 兼容 requirements.txt、pyproject.toml、setup.py 。全局缓存：重复安装秒级完成，无需重复下载。

3.  依赖锁定（替代 pip-tools）。自动生成 uv.lock，精确锁定所有依赖版本（含传递依赖）。确保 “一次配置，处处一致”，解决环境不一致问题。命令： `uv lock` （生成锁文件）、 `uv sync` （按锁文件还原环境）。

4.  Python 版本管理（替代 pyenv） 自动安装 / 管理多版本 Python： `uv python
          install 3.13` 。指定 Python 版本，自动匹配环境。

5.  脚本 / 工具运行（替代 pipx） `uv run script.py` ：直接在虚拟环境运行脚本，无需手动激活。使用uvx临时运行全局工具（如 uvx ruff check .），自动创建隔离环境

6.  项目初始化与打包（替代 poetry/twine） `uv init` ：快速生成标准 Python 项目结构。内置打包与发布： `uv build` 、=uv publish= （替代 twine）


### <span class="section-num">3.2</span> 为什么用 UV（核心优势） {#为什么用-uv-核心优势}

-   极速：Rust 底层 + 并行解析 + 全局缓存，比 pip 快 10–100 倍
-   全能：一个工具替代一整套工具链，命令极简
-   零依赖：单二进制文件，无需 Python 环境即可安装
-   兼容：无缝迁移现有项目，不破坏原有工作流
-   轻量：无冗余，CI/CD 构建时间大幅缩短


## <span class="section-num">4</span> 在Emacs Org中使用python {#EFAA3958-74BD-4862-B8C8-A4FD7BCCB25A}

可以把Org当做python notebook来使用，实现所谓的文学编程。文学编程（Literate
Programming）由计算机科学家高德纳（Donald Knuth）于 1984 年正式提出，核心是将程序以自然语言论述与代码片段交织的形式书写，优先服务于人类理解而非编译器执行顺序。

<div class="wereadnote">

“Let us change our traditional attitude to the construction of programs:
Instead of imagining that our main task is to instruct a computer what to do,
let us concentrate rather on explaining to human beings what we want a computer
to do.”

</div>

时至今日，AI极大提高生产力，文学编程完全走向了另外一个极端：通过提示词就可以指导计算机完成相关人物。人类编程经历了如下阶段：代码→文学编程→提示词。当前提示词编程还没有那么高效，AI大模型依然存在幻觉。尤其对于需要精细调整的地方，还需要人类亲自下场。
