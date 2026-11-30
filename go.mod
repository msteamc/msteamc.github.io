module github.com/HugoBlox/kit/templates/dev-portfolio-free

go 1.19

// 主题模块统一来自自有 fork 的 shiyu40-noattribution 分支，不依赖上游 HugoBlox/kit。
require (
	github.com/msteamc/kit/modules/blox v0.11.1-0.20261129012645-710e51c3980f
	github.com/msteamc/kit/modules/integrations/netlify v1.2.2-0.20261129012645-710e51c3980f
)

require github.com/msteamc/kit/modules/slides v1.2.6-0.20261129012645-710e51c3980f // indirect
