# 中文版译文

游戏内容（物品、怪物、NPC、任务、成就、告示牌）的中文都从这里写回 `packages/server/data`。

- `names.csv`：所有名字的译名表，Excel 可以直接打开。**改译名只改这一个文件**，对话里提到的名字会一起变。
- `strings/`：对话和说明，和 `server/data` 里的文件一一对应。`en` 是英文原文，`zh` 是译文，译文里的 `{英文名}` 会换成 `names.csv` 里的中文。

改完后在仓库根目录运行：

```
node packages/tools/zh/apply.mjs
```

加 `--check` 只检查、不写文件。写回后重新编译并重启服务端就能看到。

界面文字不在这里：登录页、提示语在 `packages/common/i18n/zh`，其余直接写在网页端和服务端代码里；技能、附魔、传送点的显示名在 `packages/common/network/modules.ts`。

中文字体是缝合像素字体（Fusion Pixel 12px），SIL Open Font License，许可文件在 `packages/client/public/fonts/fusion-pixel/OFL.txt`。
