# 重装纪元

[![版本](https://img.shields.io/github/package-json/v/diudiuyoubaigei/cz-chongzhuang)](https://github.com/diudiuyoubaigei/cz-chongzhuang/releases/latest '版本')
[![MIT 许可](https://img.shields.io/github/license/diudiuyoubaigei/cz-chongzhuang)](./LICENSE '许可协议')
[![构建状态](https://img.shields.io/github/actions/workflow/status/diudiuyoubaigei/cz-chongzhuang/build.yml?branch=main&label=build)](https://github.com/diudiuyoubaigei/cz-chongzhuang/actions/workflows/build.yml '构建状态')
[![E2E 状态](https://img.shields.io/github/actions/workflow/status/diudiuyoubaigei/cz-chongzhuang/e2e.yml?branch=main&label=e2e)](https://github.com/diudiuyoubaigei/cz-chongzhuang/actions/workflows/e2e.yml 'E2E 状态')
[![开放议题](https://img.shields.io/github/issues/diudiuyoubaigei/cz-chongzhuang)](https://github.com/diudiuyoubaigei/cz-chongzhuang/issues '开放议题')

![重装纪元](packages/client/public/screenshot.png)

重装纪元是一款开源的 2D 网页多人在线角色扮演游戏（MMORPG）。打开浏览器就能玩，无需安装任何客户端。

本项目最初源自 Little Workshop 的演示游戏 BrowserQuest（BQ），在保留原有美术素材的基础上，
代码完全重写，并持续扩充玩法内容。项目采用 **MIT 许可协议**发布，代码完全开源，欢迎提交
改进建议与问题报告。

## 特性

- 基于 µWebSockets 的多人在线同步
- 增强型渲染引擎（动态光照、遮罩、动态图块、动画图块）
- 区域（Region）/ 分块系统：客户端按需缓存并持久化服务端下发的地图数据
  - 动态图块（随角色成就、任务进度等条件变化）
  - 全局对象（树木等可交互图块）
- 玩家之间的交易系统
- 公会系统，支持聊天与多世界
- 武器附魔系统
- 任务与成就系统
- 技能（Skill）系统
- 攻击方式（Attack Style）系统
- 小游戏（Minigame）系统，用于限时活动
- 基于插件的怪物行为（可用于 Boss 等特殊怪物）
- 基于插件的物品交互
- Hub 中枢：跨服通信与同步（私聊、全局消息）
- 增强的地图解析，支持压缩图块数据
- Yarn workspaces 组织的 monorepo 工程结构
- 多服之间的玩家状态同步（好友列表、公会、在线状态）
- 基于 REST API 的游戏内排行榜

## 快速开始

### 环境要求

首先需要安装 [Node.js](https://nodejs.org/zh-cn/download) 才能运行本项目；如果你希望把用户数据
保存到服务端，还需要可选地安装 [MongoDB](https://www.mongodb.com/try/download/community)。

#### 关于 Node.js

> 请使用大于或等于 `v18.14.1` 的 Node.js 版本，并遵循
> [长期支持（LTS）发布计划](https://nodejs.org/zh-cn/about/releases)，以获得最稳定的开发体验。
> 更旧的版本无法配合当前的依赖与包管理器正常工作。

#### 关于 MongoDB

> MongoDB 并不是运行游戏的前置条件；但如果你安装了它并以完整功能模式启动服务端，
> 就可以保存与持久化用户数据。配置方法参见[配置](#配置)一节，并将 `SKIP_DATABASE` 设为 `false`。
> _如果选择启用 MongoDB，不一定要创建用户，也可以通过 `MONGODB_AUTH` 配置项开启认证。_

#### 关于 Yarn

本项目使用 [Yarn](https://yarnpkg.com) 管理依赖，推荐通过 [Corepack](https://nodejs.org/dist/latest/docs/api/corepack.html) 启用：

```console
corepack enable
```

> <https://yarnpkg.com/getting-started/install>

### 安装

安装依赖：

```console
yarn
```

### 运行

开发模式（热更新）：

```console
yarn dev
```

构建生产版本：

```console
yarn build
```

分别启动各服务的生产构建：

```console
yarn start
```

### 配置

项目自带一份默认配置 [`.env.defaults`](.env.defaults)。你可以复制一份为 `.env` 并按需修改，
`.env` 中未定义的项会回退到 `.env.defaults`。

> _请注意_，每次修改配置后都需要重新构建客户端并重启服务端。

## 测试

### 端到端测试

运行 E2E 测试同样需要先准备一个 MongoDB 实例。

测试专用环境的配置写在 [`.env.e2e`](.env.e2e) 中；其中的配置项会依次回退到 `.env`、
再回退到 [`.env.defaults`](.env.defaults)。

命令行运行全部测试：

```console
yarn test:run
```

以交互式界面运行（可选择要跑的用例）：

```console
yarn test:open
```

## 玩法机制说明

### 区域系统

区域系统把地图切分成较小的区块，再分批下发给客户端。客户端会把地图数据缓存到本地存储中，
以便更快加载。当服务端出现新的地图版本时，客户端会清空缓存并重新拉取。

区域系统分为静态图块与动态图块两类：静态图块不会变化，是地图的永久组成部分；动态图块会随
条件变化，例如根据角色的成就/任务进度，或者根据树木是否已被砍伐而呈现不同状态。

### 图块地图

本项目使用 [Tiled Map Editor](https://www.mapeditor.org/) 创建与修改地图。地图编辑完成后，
通过[地图解析](#地图解析)工具导出一份精简的地图数据。服务端接收绝大部分数据，用于计算碰撞、
图块属性以及区域（PVP、音乐等）；客户端只保存必要的信息，例如图块层级与动画。

### 地图解析

在 [`packages/tools/map/data/`](packages/tools/map/data/) 中修改完地图后，
在 [`packages/tools/`](packages/tools/) 目录下执行 `yarn exportmap` 即可解析地图数据。

示例命令：

```console
yarn exportmap ./data/map.json
```

构建当前使用的游戏地图：

```console
yarn map
```

### Hub 中枢

受 Node.js 运行时性能限制，与其用单个大服承载数千玩家，不如拆分多个服务端。Hub 正是为此设计：
Hub 启动后，各服务端填入 Hub 的地址即可自动接入。Hub 是客户端的主要连接入口；收到连接请求时，
Hub 会自动挑选一个有空位的服务器，也可以让玩家从服务器列表中自行选择。

启用 Hub 服务端的方法参见[配置](#配置)，将下列配置项设为 `true`：

```sh
API_ENABLED=true
HUB_ENABLED=true
```

## 参与开发

欢迎提交 Issue 与 Pull Request。提交前请确认：

- 改动通过 `yarn lint` 的脚本与样式检查；
- 涉及游戏文案的改动，同步更新 `packages/tools/zh/` 中的译名与译文，并运行
  `node packages/tools/zh/apply.mjs` 写回 `packages/server/data/`；
- 涉及地图的改动，附上导出的地图数据。

## 许可协议

本项目的代码以 **[MIT 许可协议](https://choosealicense.com/licenses/mit/)** 发布，
详见 [`LICENSE`](./LICENSE)。

美术素材（sprites、音乐、物品/怪物/NPC 等资源）沿用原有的 **CC-BY-SA 3.0** 授权，
并会继续扩充。具体素材来源已在游戏内的「制作名单」中逐一署名。

本项目为完全独立的开源项目，与任何第三方组织或商业产品无关。
