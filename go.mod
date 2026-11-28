module github.com/HugoBlox/kit/templates/dev-portfolio-free

go 1.19

require (
	github.com/HugoBlox/kit/modules/blox v0.0.0-20260124040029-77f7678f08ac
	github.com/HugoBlox/kit/modules/integrations/netlify v0.0.0-20260102210655-66cba27dc652
)

require github.com/HugoBlox/kit/modules/slides v1.2.5 // indirect

// HugoBlox 模块来源改为自有 fork（固定版本，避免上游更新自动进入）。
// 模块身份仍为原路径，故 require 与 module.yaml 保持不变，仅用 replace 重定向。
replace (
	github.com/HugoBlox/kit/modules/blox => github.com/msteamc/kit/modules/blox v0.0.0-20260124040029-77f7678f08ac
	github.com/HugoBlox/kit/modules/integrations/netlify => github.com/msteamc/kit/modules/integrations/netlify v0.0.0-20260102210655-66cba27dc652
	github.com/HugoBlox/kit/modules/slides => github.com/msteamc/kit/modules/slides v1.2.5
)
