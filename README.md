`irm https://raw.githubusercontent.com/alexkaokao/alexs-dsh/main/install.ps1 | iex`

# Alex 的 DSH（DeepSeek Harness 公开配置模板）

![Windows](https://img.shields.io/badge/Windows-PowerShell-blue)
![Plugins](https://img.shields.io/badge/精选插件-65%2B1-brightgreen)
![One Command](https://img.shields.io/badge/安装-一条命令-orange)
![License](https://img.shields.io/badge/License-MIT-yellow)
![Free](https://img.shields.io/badge/完全免费-永久开源-red)

> **一条命令，装出满配 DSH——完全免费，永久开源。** 这是我自己每天在用的 DeepSeek Harness 完整配置，毫无保留全部公开：65 个精选插件 + 1 个可选、暗色主题、工作台增强、长期记忆、联网搜索、安全拦截门，全部调校完毕。别人花几周试插件、踩坑、调参数，你装好 Node.js、pnpm、Git 三个免费基础工具后，复制第一行命令回车，直接用上成品。不要钱、不绑卡、没有付费版、没有隐藏收费——配置全给你，模型填你自己的，不绑定任何一家。

## 为什么值得装

这不是拼凑的插件列表，是一套真实使用、长期打磨的成品配置：从 104 个依赖逐个盘点，65 个留下、38 个明确排除（模型接入、账号池、破甲、自动批准、外传类一律不要），每个插件的用途、版本、官方来源都写在 [PLUGINS.md](PLUGINS.md) 里可查可验。界面、记忆、搜索、安全四条线一次配齐，装完就是能干活的状态，而不是装完再花一周调教的半成品。

- **65 个插件全是实战筛选**：从上百个插件里逐个试用后留下的，每个都写清用途和官方来源（见 [PLUGINS.md](PLUGINS.md)），38 个不好用/有风险的明确排除并说明理由
- **界面直接拉满**：暗色主题、桌宠、壁纸、工作台面板，装完就是成品样子，不用再美化
- **记忆与搜索开箱即用**：长期记忆、上下文管理、联网搜索、成本统计，日常干活的四件套齐全
- **安全有门**：危险操作拦截、权限分级，AI 干活不乱删你的文件
- **干净透明**：不含作者的模型接入、账号、凭证、会话记录；脚本只从官方 npm 与插件官方 GitHub 仓库下载，不打包转发任何第三方代码，你可以先读脚本再运行
- **模型你说了算**：装完填你自己的服务商和 Key，DeepSeek、通义、智谱等任选，不绑定任何一家


照着本页装完即可得到同款界面、暗色主题、工作台增强、记忆、搜索与安全拦截门配置，**不包含任何作者的模型接入、账号、凭证、会话记录、日志或缓存**。

> 安全提示：本仓库**不打包转发** DeepSeek Harness 本体及任何第三方插件代码；安装脚本仅从官方 npm registry（`https://registry.npmjs.org`）与各插件官方 GitHub 仓库实时下载。建议先下载查看 `install.ps1` 后再运行；若你修改了仓库名或分支，请替换第一行命令中的 `alexs-dsh` / `main`。

## 环境要求（Windows）

开始前请确保已从官方渠道安装：

- **Node.js**（LTS）：https://nodejs.org
- **pnpm**：https://pnpm.io （装完 Node 后也可运行 `npm install -g pnpm`）
- **Git**：https://git-scm.com （安装 GitHub 来源插件时需要）

## 傻瓜安装步骤

### 方式一：一键命令（最快）

打开 **PowerShell**，复制第一行命令回车：

```powershell
irm https://raw.githubusercontent.com/alexkaokao/alexs-dsh/main/install.ps1 | iex
```

脚本会按顺序：
1. 检查 `node`、`npm`、`pnpm`、`git`（缺哪项会给出官方地址并停下报错）；
2. 从官方 npm 源安装 `@deepseek-ai/dsh@0.4.0-rc.1`；
3. 自动备份你原有的配置（若存在），再写入脱敏配置；
4. 按 `plugins.json` 逐个从官方源安装全部 65 个精选插件（失败立即停止并报错）；
5. 提示你填写自己的模型接入信息。

### 方式二：先克隆检查再运行（推荐更透明）

```powershell
git clone https://github.com/alexkaokao/alexs-dsh.git
cd alexs-dsh
powershell -ExecutionPolicy Bypass -File .\install.ps1
```

可选参数：
- `-IncludeOptional`：一并安装可选插件（如 `ds-bot`）；
- `-SkipDshInstall`：若你本机已装好 `dsh`，可跳过全局重装；
- `-Profile <名称>`：默认安装到 `desktop` profile，可按需修改。

## 装完后填你自己的模型

1. 启动 Web 界面：
   ```powershell
   dsh web
   ```
   如需桌面客户端，请前往官方 GitHub Releases 自行下载：https://github.com/deepseek-ai/deepseek-harness/releases
2. 进入界面 **「设置 → 模型」**，填写你自己的服务商与凭证；
3. 或者打开 `%USERPROFILE%\.dsh\profiles\desktop\cordis.patch.yml`，找到 `agent-default-model` 与 `llm-pi-ai` 段落，参照里面的中文注释填写（**只填环境变量名，真实凭证放环境变量，勿写明文**）。

## 仓库目录说明

| 文件/目录 | 用途 |
| --- | --- |
| `README.md` | 本傻瓜安装说明（首行一键命令） |
| `install.ps1` | Windows 一键安装脚本（UTF-8 BOM，每步中文提示，失败即停） |
| `plugins.json` | 供脚本读取的结构化插件清单 |
| `PLUGINS.md` | 完整插件清单表（含 8 个内置 bundle、默认安装 65 个、可选 1 个及默认排除 38 个的原因） |
| `config/profiles/desktop/` | 脱敏后的 `cordis.patch.yml`、`cordis.yml`、`compatibility.json`、`.npmrc`、`pnpm-workspace.yaml` |
| `config/globals/` | 脱敏后的暗色主题与界面外观偏好（`dream-skin.json`、`pet.json`、`wallpaper/settings.json` 等） |
| `.gitignore` | 防止误提交凭证、会话、数据库、日志、备份文件 |

## 里面有什么 / 没什么

- **有**：`dsh-perm-gate` 安全拦截门（默认 `ask`，47 条禁止规则 + 24 条确认规则 + 0 条自动放行）、`cc-safety-net` 命令安全网、暗色主题家族、增强侧边栏、上下文压缩与记忆、免密钥联合搜索、桌面/浏览器工具偏好。
- **没有**：任何模型供应商接入/密钥/账号池、会话记录、记忆库、日志、缓存、远程配对私钥、本地私有插件，也不包含 `dsh-purge` 或任何破甲/自动批准/外传类插件。

完整插件明细与排除原因见 [PLUGINS.md](./PLUGINS.md)。

## 许可与声明

本仓库自创配置模板与脚本采用 MIT 协议（见 [LICENSE](./LICENSE)）。DeepSeek Harness 及各第三方插件版权归各自原作者所有，本仓库仅记录其官方安装标识与公开链接。

## 常见问题

- **插件安装中途失败怎么办？** 脚本会停在失败的那个插件并报错，你的原配置已自动备份。先按报错检查网络，再重跑一键命令即可继续（已装好的插件会跳过或重装，不影响使用）。
- **更新后模型没了？** 当前版本重跑会覆盖模型配置（原配置有备份），从备份恢复或重新填写一次即可；自动保留正在开发中。

## 完全免费，永久开源

- **全部免费**：本仓库所有配置、插件清单、安装脚本全部免费公开，没有付费版、没有 Pro 版、没有隐藏收费，永远不会收费。好东西就该让所有人用上。
- **更新方式**：重跑第一行一键命令即可更新到最新版。当前版本重跑会先自动备份你的原配置，再写入新模板——你的模型接入需要从备份里恢复或重新填写一次（自动保留模型的更新模式正在开发中）。
- **诚实说明**：安装脚本已做静态审计与配置脱敏扫描，但尚未在干净 Windows 机器上完成全量真机实测；插件来自各自官方源，个别插件若上游下架或改名，安装可能在该插件处停下报错——原配置已备份，按报错处理后重跑即可。遇到问题欢迎提 Issue，我会修。
- 喜欢这个项目，欢迎点 Star、提 Issue 说说你想要什么，你的反馈决定下一步做什么。
