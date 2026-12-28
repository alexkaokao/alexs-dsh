# 插件清单表（PLUGINS.md）

> 本仓库**不打包分发** DeepSeek Harness 本体或任何第三方插件源码；`install.ps1` 会从官方 npm registry（`https://registry.npmjs.org`）或官方 GitHub 仓库按以下清单实时安装。

- 基准 DSH CLI：`@deepseek-ai/dsh@0.4.0-rc.1`（官方仓库：https://github.com/deepseek-ai/deepseek-harness）
- 内置官方 bundles：8 个
- 纳入默认安装：65 个（其中自动加入 `bundles`：48 个）
- 可选插件（`-IncludeOptional`）：1 个
- 默认排除：38 个（模型接入 / 账号池 / 签到 / 远程中继 / 本地私有 / 已归档 / 外部 IM 凭证）
- 合计盘点依赖：104 个（与原环境 `profiles/desktop/package.json` 完全一致）

## 一、内置官方 Bundles（随 DSH 自带，无需另装）

| 包名 | 说明 |
| --- | --- |
| `@deepseek-ai/dsh-base` | DSH 官方内置组件 |
| `@deepseek-ai/dsh-web-app` | DSH 官方内置组件 |
| `@deepseek-ai/dsh-desktop-host` | DSH 官方内置组件 |
| `@deepseek-ai/dsh-experimental-tool-worktree` | DSH 官方内置组件 |
| `@deepseek-ai/dsh-experimental-plugin-market-bundle` | DSH 官方内置组件 |
| `@deepseek-ai/dsh-client-ui-connectors` | DSH 官方内置组件 |
| `@deepseek-ai/dsh-experimental-auto-review` | DSH 官方内置组件 |
| `@deepseek-ai/dsh-experimental-forge-bundle` | DSH 官方内置组件 |

## 二、默认安装插件（共 65 个，全部来自官方 npm / GitHub）

| 分类 | 插件名 | 版本 | 来源 | 加入 bundles | 用途说明 | 官方来源链接 |
| --- | --- | --- | --- | --- | --- | --- |
| 上下文与记忆 | `@furongjun1999/dsh-memory` | `0.12.1` | npm | 是 | 灵枢长期记忆与反思沉淀 | https://github.com/FuRongJun-1999/dsh-memory |
| 上下文与记忆 | `billion-context` | `0.1.219` | npm | 是 | 长上下文压缩与前缀缓存优化 | https://github.com/ranxianglei/billion-context |
| 上下文与记忆 | `context-loom` | `0.2.0` | npm | 是 | 实时上下文检视与非破坏编辑 | https://github.com/yanhuojiyusheng/context-loom |
| 上下文与记忆 | `dsh-context-compression-improved` | `0.27.3` | npm | 是 | 工具返回结果精简压缩 | https://github.com/drscrewdriver/dsh-context-compression-improved |
| 上下文与记忆 | `dsh-continual-evolve` | `0.19.4` | npm | 是 | 按工作区分区的本地 SQLite 记忆与技能库 | https://github.com/ZK-Andy/dsh-continual-evolve |
| 上下文与记忆 | `dsh-deja` | `0.26.3` | npm | 是 | 跨会话记忆与历史检索 MCP | https://github.com/vshulcz/deja-vu |
| 上下文与记忆 | `dsh-prime-memory` | `0.37.1` | npm | 是 | L0-L3 分层蒸馏记忆 | https://github.com/drscrewdriver/dsh-prime-memory |
| 主题与视觉 | `@nonamelego/dsh-catppuccin` | `0.7.6` | npm | 否（按需切换） | Catppuccin 主题与毛玻璃皮肤 | https://github.com/NoNameLeGo/dsh-catppuccin-theme |
| 主题与视觉 | `beauticode-dsh` | `1.0.33` | npm | 是 | 图片/视频背景插件 | https://github.com/starsstreaming/beautiCode |
| 主题与视觉 | `dsh-bloom-theme` | `0.36.0` | npm | 否（按需切换） | Bloom 玻璃莫兰迪主题 | https://github.com/webkubor/dsh-bloom-theme |
| 主题与视觉 | `dsh-claude-desktop-theme` | `0.13.3` | npm | 否（按需切换） | Claude Desktop 风格主题 | https://github.com/zkforge/dsh-claude-desktop-theme |
| 主题与视觉 | `dsh-codefall` | `0.2.0` | npm | 否（按需切换） | 数字雨开机动画与绿色语义主题 | https://github.com/4444Hao/dsh-codefall |
| 主题与视觉 | `dsh-cyber-green-theme` | `1.0.1` | npm | 否（按需切换） | 赛博绿 CRT 主题 | https://github.com/1165655527-dot/dsh-cyber-green-theme |
| 主题与视觉 | `dsh-dream-skin` | `11.3.0` | npm | 否（按需切换） | Dream Skin 主题皮肤（当前预设模式：dark） | https://github.com/RevolutionLA/dsh-dream-skin |
| 主题与视觉 | `dsh-font-color` | `0.2.2` | npm | 否（按需切换） | 自定义会话文字颜色 | https://github.com/1010231693/dsh-font-color |
| 主题与视觉 | `dsh-opencode-palette` | `2.1.12` | npm | 否（按需切换） | 38 款经典配色主题包 | https://github.com/FeatherHunter/dsh-opencode-palette |
| 主题与视觉 | `dsh-quartz` | `0.4.3` | npm | 否（按需切换） | Liquid Glass 半透明材质 | https://github.com/5alex52/dsh-quartz |
| 主题与视觉 | `dsh-shell-wallpaper` | `0.4.4` | npm | 否（按需切换） | 外壳背景壁纸插件 | https://github.com/1020252969/dsh-wallpaper |
| 主题与视觉 | `dsh-startup-screen` | `1.3.1` | GitHub | 否（按需切换） | 交互式启动界面与动画（GitHub 官方仓库） | https://github.com/6shenhonghong9/dsh-startup-screen |
| 主题与视觉 | `dsh-status-rotator` | `0.38.0` | npm | 否（按需切换） | 运行状态栏短语轮播美化 | https://github.com/01Virex/dsh-status-rotator |
| 主题与视觉 | `dsh-theme-palette` | `1.13.7` | npm | 否（按需切换） | OKLCH 色域安全主题配色 | https://github.com/zuoyunlai/dsh-theme-palette |
| 主题与视觉 | `dsh-vscode-themes2` | `1.2.0` | npm | 否（按需切换） | 导入与应用 VS Code 配色主题 | https://github.com/zxbc/dsh-vscode-themes2 |
| 主题与视觉 | `dsh-zhuoer-theme` | `0.7.38` | npm | 否（按需切换） | 卓尔主题（当前 boot-colors 预设主题：dark） | https://github.com/zuoyunlai/dsh-zhuoer-theme |
| 安全与权限门 | `cc-safety-net` | `2.12.6` | npm | 是 | 编码代理命令安全网，拦截破坏性命令与敏感文件访问 | https://github.com/kenryu42/cc-safety-net |
| 安全与权限门 | `dsh-perm-gate` | `5.10.86` | npm | 是 | 权限拦截门（默认 ask，禁止危险命令与凭证误读，0 条自动放行） | https://github.com/drscrewdriver/dsh-perm-gate |
| 工作台与效率 | `dock-base` | `0.2.5` | npm | 是 | VSCode 风格布局基座外壳 | https://github.com/AKS1st/dock |
| 工作台与效率 | `dsh-agent-compare` | `4.1.0` | npm | 是 | 多代理结果对比视图 | https://github.com/lijiaqi-AI-Product-Manager/dsh-agent-compare |
| 工作台与效率 | `dsh-at-file` | `0.6.3` | npm | 是 | Codex 风格 @路径 文件引用（官方 npm 包，无公开 repo 字段） | https://www.npmjs.com/package/dsh-at-file |
| 工作台与效率 | `dsh-better-sidebar` | `0.37.0` | npm | 是 | 增强侧边栏与底部工作台 | https://github.com/omdsh-dev/DSH-better-sidebar |
| 工作台与效率 | `dsh-codinput` | `0.7.3` | npm | 是 | CodeMirror 6 增强输入框与 Markdown 预览 | https://github.com/0x2fovo/DSH-Codinput |
| 工作台与效率 | `dsh-cost-meter` | `1.9.140` | npm | 是 | 对话开销与用量统计 | https://github.com/Han-1413141/dsh-cost-meter |
| 工作台与效率 | `dsh-fast` | `0.2.45` | npm | 是 | 只读性能诊断（会话加载耗时等） | https://github.com/PerryLink/dsh-fast |
| 工作台与效率 | `dsh-flowglass` | `0.7.8` | npm | 否（按需切换） | 会话执行流与子代理可视化（未默认加入 bundles） | https://github.com/Iwctwbh/dsh-flowglass |
| 工作台与效率 | `dsh-manage-session` | `2.1.76` | npm | 是 | 会话控制台：归档、搜索、回收站与体检 | https://github.com/drscrewdriver/dsh-manage-session |
| 工作台与效率 | `dsh-model-logos` | `0.11.1` | npm | 是 | 模型选择器品牌图标显示 | https://github.com/Altermoe/dsh-model-logos |
| 工作台与效率 | `dsh-model-quick-selector` | `2.4.2` | npm | 是 | 快捷模型选择器界面 | https://github.com/Arrosam/dsh-model-quick-selector |
| 工作台与效率 | `dsh-prompt-optimizer` | `2.1.0` | npm | 是 | 提示词优化辅助 | https://github.com/winditer/dsh-prompt-optimizer |
| 工作台与效率 | `dsh-rewind-plugin` | `0.30.1` | npm | 是 | 会话快照回退插件 | https://github.com/SiriLee/dsh-rewind |
| 工作台与效率 | `dsh-thinking-levels` | `4.17.27` | npm | 是 | 思考强度（reasoning_effort）调节控制 | https://github.com/drscrewdriver/dsh-thinking-levels |
| 工作台与效率 | `dsh-tidy-display` | `0.9.103` | npm | 是 | 消息分段卡片与折叠清爽显示 | https://github.com/drscrewdriver/dsh-tidy-display |
| 工作台与效率 | `dsh-workbench-plus` | `0.9.30` | npm | 是 | 多 Shell 识别、侧栏停靠与本地文件预览增强 | https://github.com/Administrator-Y/dsh-workbench-plus |
| 市场与基础设施 | `@changfenhuang/dsh-genui` | `0.22.0` | npm | 是 | 生成式 UI 组件渲染 | https://github.com/omdsh-dev/dsh-genui |
| 市场与基础设施 | `@deepseek-ai/dsh-atomic-write` | `0.4.0-rc.1` | npm | 否（按需切换） | DeepSeek 官方原子文件写入基础库 | https://github.com/deepseek-ai/deepseek-harness |
| 市场与基础设施 | `@xiaoyuyu6420/dsh-backup` | `0.15.1` | GitHub | 是 | 本地配置备份插件（GitHub 官方仓库） | https://github.com/xiaoyuyu6420/dsh-backup |
| 市场与基础设施 | `dsh-armory` | `2.5.21` | npm | 是 | Skill/MCP/Expert/Plugin 统一看板 | https://github.com/2026heshao/dsh-armory |
| 市场与基础设施 | `dsh-automation` | `0.2.0-alpha.0` | npm | 是 | 持久化后台自动化 Run/Worker 框架 | https://github.com/cofy-x/dsh-automation |
| 市场与基础设施 | `dsh-cron-panel` | `0.1.23` | npm | 是 | 定时任务管理面板 | https://github.com/a792883583/dsh-cron-panel |
| 市场与基础设施 | `dsh-find-plugin` | `0.4.0` | npm | 是 | 代理内检索 GitHub DSH 插件 | https://github.com/awesome-dsh-plugin/dsh-find-plugin |
| 市场与基础设施 | `dsh-m` | `0.13.9` | npm | 是 | 自定义清单插件市场与 dshm CLI | https://github.com/iasiv5/dsh-m |
| 市场与基础设施 | `dsh-niub` | `0.1.1` | npm | 是 | 原生 Niubash bash 工具 | https://github.com/hairyf/dsh-niub |
| 市场与基础设施 | `dsh-plugins-update` | `0.2.9` | npm | 是 | 插件更新检查面板 | https://github.com/fengzhiyushui/dsh-plugins-update |
| 市场与基础设施 | `dsh-routing-suite` | `0.1.2` | npm | 是 | 轻量智能路由模式预设 | https://github.com/dragonbaba/dsh-routing-suite |
| 市场与基础设施 | `dsh-skillpie` | `2.5.1` | npm | 是 | SkillPie 技能库标签页 | https://github.com/skillpie/dsh-plugins |
| 市场与基础设施 | `dshmarket` | `1.89.1` | npm | 是 | DSH 插件市场 | https://github.com/dsh-market/dsh-market |
| 搜索与工具 | `@liustack/modlens` | `3.28.1` | npm | 是 | 可视化与内容理解辅助 | https://github.com/liustack/modlens |
| 搜索与工具 | `@liustack/modsearch` | `5.10.19` | npm | 是 | 增强搜索插件 | https://github.com/liustack/modsearch |
| 搜索与工具 | `dsh-browser-cdp` | `1.37.9` | npm | 是 | 可视化 Agent 浏览器（CDP） | https://github.com/drscrewdriver/dsh-browser-cdp |
| 搜索与工具 | `dsh-builtin-browser` | `2.0.0` | npm | 是 | 侧边栏内置浏览器 | https://github.com/wqty123/dsh-browser |
| 搜索与工具 | `dsh-computer-use-win` | `0.7.3` | npm | 是 | Windows 桌面与浏览器 Computer Use MCP | https://github.com/Yu-tao-Li/dsh-computer-use-win |
| 搜索与工具 | `dsh-ego-browser` | `0.18.0` | npm | 是 | ego-lite 结构化浏览器工具与观察窗 | https://github.com/omdsh-dev/dsh-ego-browser |
| 搜索与工具 | `dsh-free-search` | `1.7.0` | npm | 是 | 多引擎网页搜索 | https://github.com/DDDMUC/dsh-free-search |
| 搜索与工具 | `dsh-office-kit` | `0.6.0` | npm | 是 | Office 文档处理套件（需构建原生辅助依赖） | https://github.com/Tranquillitatis-Lab/dsh-office-kit |
| 搜索与工具 | `dsh-union-search` | `0.41.95` | npm | 是 | 免 Key 联合网页搜索 | https://github.com/drscrewdriver/dsh-union-search |
| 搜索与工具 | `dsh-windows-mcp` | `0.2.26` | npm | 是 | Windows 桌面自动化 MCP（已排除 App/PowerShell/FileSystem） | https://github.com/helloHub1212/dsh-windows-mcp |
| 搜索与工具 | `dsh-windows-parallel-mcp` | `0.40.0` | npm | 是 | Windows 并行桌面操作 MCP | https://github.com/drscrewdriver/dsh-windows-parallel-mcp |

## 三、可选插件（共 1 个，需传 `-IncludeOptional` 才安装）

| 分类 | 插件名 | 版本 | 用途说明 | 官方来源链接 |
| --- | --- | --- | --- | --- |
| Bot 团队协作 | `ds-bot` | `0.4.15` | 长生命周期 Bot 团队插件，原环境未加入 bundles，可选安装 | https://github.com/Fei-Craft/DS-Bot |

## 四、默认排除插件（共 38 个，不随模板自动安装）

> 按「不带模型接入」与安全红线原则，以下原环境插件默认排除。如需某款，请先自行审查源码与条款，再手动通过 `dsh plugin --profile desktop add <包名>` 安装。

| 排除类别 | 插件名 | 原版本 | 排除原因 | 官方来源链接 |
| --- | --- | --- | --- | --- |
| IM 凭证接入（可选） | `@xmanrui/dsh-im` | `5.16.1` | 接入微信/飞书/QQ/TG 等外部消息平台凭证，按需自装 | https://github.com/xmanrui/dsh-im |
| 已归档插件 | `dsh-autotier` | `0.3.1` | 上游 README 已声明 Archive 退役，由 DSH 原生及 dsh-fast 替代 | https://github.com/PerryLink/dsh-autotier |
| 本地私有插件 | `dsh-model-manager` | `2.0.0` | 使用本地 link: 路径，无官方源，且不打包转发 | 无（本地私有） |
| 本地私有插件 | `dsh-workbuddy-studio` | `1.0.0` | 使用本地 link: 路径，无官方源，且含双账号池管理 | 无（本地私有） |
| 模型接入与代理 | `@crackedopal/dsh-clinepass` | `0.1.0` | ClinePass 供应商模型接入，默认排除 | https://github.com/HateYouLittle/dsh-clinepass |
| 模型接入与代理 | `dsh-agy-cli-native` | `0.3.27` | 本机 Antigravity CLI 模型路由，默认排除 | https://github.com/AndrewGPU/dsh-agy-cli-native |
| 模型接入与代理 | `dsh-agy-link` | `0.6.202` | Google Antigravity / Gemini 多凭证接入，默认排除 | https://github.com/amlyczz/dsh-agy-link |
| 模型接入与代理 | `dsh-agy-native` | `0.2.0` | Google AI 订阅原生 LLM 适配器，默认排除 | https://github.com/weijiafu14/dsh-agy-native |
| 模型接入与代理 | `dsh-bundle-antigravity-acp` | `3.0.1` | Antigravity ACP 服务对接 bundle，默认排除 | https://github.com/AlaIchhe/dsh-antigravity-acp |
| 模型接入与代理 | `dsh-codex-cli-native` | `0.2.52` | 本机 Codex CLI 模型路由，默认排除 | https://github.com/AndrewGPU/dsh-codex-cli-native |
| 模型接入与代理 | `dsh-connect-doubao-plus` | `1.24.0` | 豆包扫码账号接入，默认排除 | https://github.com/Chsw-CC/dsh-connect-doubao-plus |
| 模型接入与代理 | `dsh-connect-minimaxcode` | `0.19.0` | MiniMax Code 桌面端账号接入，默认排除 | https://github.com/JeffTsuiCUG/dsh-connect-minimaxcode |
| 模型接入与代理 | `dsh-connect-trae` | `4.20.5` | Trae 账号模型接入与签到，默认排除 | https://github.com/dingminhua/dsh-connect-trae |
| 模型接入与代理 | `dsh-connect-workbuddy` | `5.43.10` | WorkBuddy 账号模型接入（含账号池与积分账本），默认排除 | https://github.com/dingminhua/dsh-connect-workbuddy |
| 模型接入与代理 | `dsh-free-model` | `3.4.10` | 第三方免费账号渠道模型聚合，默认排除 | https://github.com/YpipaQ/dsh-free-model |
| 模型接入与代理 | `dsh-free-models-hub` | `0.3.1` | 免费模型榜单与快捷配置面板，默认排除 | https://github.com/yu-wenchao/dsh-free-models-hub |
| 模型接入与代理 | `dsh-free-vision` | `1.0.8` | 第三方免费视觉代理接入，默认排除 | https://github.com/FuzzySoul/dsh-free-vision |
| 模型接入与代理 | `dsh-llm-balance` | `0.7.1` | LLM 供应商余额查询卡片，需账号接入后按需自装 | https://github.com/AlienGene/dsh-llm-balance-siderbar |
| 模型接入与代理 | `dsh-llm-openai-completions` | `0.5.1` | 自定义 OpenAI 兼容网关传输层插件，默认排除 | https://github.com/drscrewdriver/dsh-llm-openai-completions |
| 模型接入与代理 | `dsh-neartoken` | `0.33.0` | 第三方站点设备授权与 Token 接入，默认排除 | https://github.com/HuanLinOTO/dsh-neartoken |
| 模型接入与代理 | `dsh-nvidia-models-panel` | `1.3.40` | NVIDIA NIM 模型检测与 Key 管理面板，默认排除 | https://github.com/windxxf/dsh-nvidia-models-panel |
| 模型接入与代理 | `dsh-opencode-free-models` | `0.1.0` | 第三方免密模型通道面板，默认排除 | https://github.com/yu-wenchao/dsh-opencode-free-models |
| 模型接入与代理 | `dsh-openrouter-plus` | `0.10.2` | OpenRouter 路由预设中继，默认排除 | https://github.com/GnaneshKunal/dsh-openrouter-plus |
| 模型接入与代理 | `dsh-qoder-connect` | `0.3.0` | Qoder 账号模型接入，默认排除 | https://github.com/masknull/dsh-qoder-connect |
| 模型接入与代理 | `dsh-qwenwork-connect` | `4.1.0` | 千问办公账号模型接入，默认排除 | https://github.com/AlaIchhe/dsh-qwenwork-connect |
| 模型接入与代理 | `dsh-router-core` | `0.4.15` | 多协议/多供应商模型路由网关，默认排除 | https://github.com/CARVIN94/dsh-router |
| 模型接入与代理 | `dsh-router-loomy` | `0.2.2` | 讯飞 Loomy 通道供应商插件，默认排除 | https://github.com/2404723600/dsh-router-loomy |
| 模型接入与代理 | `dsh-router-traework` | `0.3.23` | TRAE SOLO 通道供应商插件，默认排除 | https://github.com/CARVIN94/dsh-router-traework |
| 模型接入与代理 | `dsh-third-kernel` | `0.5.1` | 第三方本机 CLI 内核桥接（Codex/Claude/AGY），默认排除 | https://github.com/hairyf/dsh-third-kernel |
| 模型接入与代理 | `dsh-vision-proxy` | `0.4.1` | 图片自动转写代理供应商，默认排除 | https://github.com/Flyvhidbwo/dsh-vision-proxy |
| 模型接入与代理 | `dsh-workbuddy-memory` | `0.2.7` | 依赖 WorkBuddy 客户端记忆联动，默认排除 | https://github.com/Jasery/dsh-workbuddy-memory |
| 签到与额度池 | `dsh-checkin-all` | `1.5.15` | 每日自动签到领积分，涉及第三方账号凭证，默认排除 | https://github.com/AIcivilization/dsh-checkin-all |
| 签到与额度池 | `dsh-cyberegg` | `0.1.8` | 积分查询与手动签到面板，默认排除 | https://github.com/1015677515/dsh-cyberegg |
| 签到与额度池 | `dsh-get-it-for-free` | `3.9.1` | 免费签到型多渠道账号接入，默认排除 | https://github.com/hulibuld/dsh-get-it-for-free |
| 签到与额度池 | `dsh-xdpool` | `3.9.0` | 多账号免费额度聚合池，默认排除 | https://github.com/XDTrees/dsh-xdpool |
| 账号切换与轮换 | `@local/dsh-account-switcher` | `0.3.0` | 多账号凭证切换与自动轮换，默认排除 | https://github.com/hyqweasd5-png/dsh-account-switcher |
| 远程访问与中继 | `ds-harness-remote` | `0.6.13` | 涉及 P2P 远程访问暴露与配对凭证，请按需自行审查后安装 | https://github.com/liguobao/ds-harness-remote |
| 远程访问与中继 | `dsh-mobile-plugin` | `0.5.229` | 涉及手机 API/中继与私钥配对凭证，默认不随模板安装 | https://github.com/WNLUO/dsh-mobile-plugin |

## 五、红线核查结果

- 是否含 `dsh-purge`：否（0 处）。
- 是否含破甲、自动批准、凭证外传类插件：否（`dsh-perm-gate` 已核实为安全拦截门：`defaultAction: ask`、`deny: 47`、`ask: 24`、`allow: 0`）。
- 是否打包分发任何 DSH 本体或插件源码：否。
