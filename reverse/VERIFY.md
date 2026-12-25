# 交付物校验结果

```
PNG total 9688, sampled 400, unreadable 0
Audio total 666, sampled 60, unreadable 0
Fonts 26, unreadable 0
Translation namespaces 8, total rows 12579
GDScript 989 (patch 49), tscn 454, tres 868, empty 0
Main pack files 14018

RESULT: ok=196 fail=0
```

---

## 追加校验：fork 基线可编译性与翻译运行时一致性

### A. Godot 4.6.1 编译与启动

| 项 | 结果 |
|---|---|
| `Godot --headless --path fork_base --import` | 退出码 0 |
| SCRIPT ERROR | **0** |
| ERROR | **0** |
| `--quit-after 300` 启动 | 正常进入 splash → updater 流程 |
| `Str.d()` 残留调用 | **0**（275 文件 / 2857 处已回填明文） |

> 原始 `v3.3.3` 包内共有 152 处 `Identifier "Str" not declared in the current scope`（1424 处调用）。
> 密文全部解密并回填为明文字面量后，该错误归零。

### B. 翻译运行时一致性（fork vs 官方客户端）

以官方客户端 `res://translations/*.translation`（`OptimizedTranslation`）为基准，
用 Godot 4.6.1 实际加载双方资源并逐键比对：

| 比对集合 | 键数 | 与官方一致 | 回归 | 官方亦无 | 已汉化 |
|---|---:|---:|---:|---:|---:|
| 静态 `tr("…")` 键（`scripts/`，排除 addons） | 1482 | **1458** | **0** | 24 | **1425** |
| 动态 msgid（`description:*` / `name:*`，由 `data/*.json` 构造） | 3369 | **3369** | **0** | 0 | **3368** |
| **合计** | **4851** | **4827** | **0** | 24 | **4793** |

- 「官方亦无」的 24 个键是运行时拼接前缀（如 `BUG_SEVERITY_`、`GUILD_RANK_`），
  官方客户端同样解析不到，非回归。
- 全部 12579 条翻译的 **zh 列 100% 有值**（官方简体中文已随包提供）。
- 结论：**fork 的翻译行为与官方客户端逐字节一致，且中文可用。**

### C. msgid（可编辑键）恢复率

| 命名空间 | 行数 | msgid 已恢复 | 运行时用到 | 运行时用到但 msgid 未知 |
|---|---:|---:|---:|---:|
| achievements | 449 | 416 | 0 | 0 |
| crafting | 37 | 15 | 2 | 0 |
| descriptions | 2225 | 2213 | 1606 | 0 |
| housing_names | 1781 | 1781 | 1766 | 0 |
| misc | 1577 | 319 | 72 | 0 |
| npcs | 176 | 0 | 0 | 0 |
| quests | 1895 | 401 | 5 | 0 |
| translations | 4439 | 2592 | 1376 | 0 |
| **合计** | **12579** | **7737 (61.5%)** | **4827** | **0** |

- msgid 是 Godot `OptimizedTranslation` 的哈希键，只有它已知才能在 CSV 里**编辑**该行。
- **运行时真正用到的 4827 个键，msgid 100% 已知** → 汉化改写无需占位 key。
- 剩余 4842 条 msgid 未知的行**客户端运行时从不查询**（服务端下发文本 / 动态拼装标签），
  占位 key `<ns>_<bucket>_<hash>` 不影响任何行为。

### D. `Str.d()` 密文恢复

| 项 | 数值 |
|---|---|
| 唯一密文 | 879 / 879（100%） |
| 调用点 | 2857（275 文件） |
| 地面真值校验 | 8 / 8 命中（`tests/test_time_format.gd`） |
| 解密结果 | 全部可打印 ASCII，无重复、无非法字符 |

---

## 追加校验：`AtlasPacker` 封包与官方生产服联机

### E. `AtlasPacker` 算法复刻（逐字节比对）

`python3 _tools/verify_atlas_packer.py [_tools/_archive/reverse/official_hub_capture.pkl]`

| 检查 | 结果 |
|---|---|
| `pack(reference plaintext)` vs 官方客户端帧 | **PACK MATCH: True** |
| `unpack(server body)` vs `Packets.Connected`(0x2d) | **UNPACK MATCH: True** |
| `unpack(pack(x)) == x` | **ROUNDTRIP MATCH: True** |
| 官方客户端完整会话解密 | **13 个封包帧全部解出**（版本握手 / 补丁清单 JSON / JWT / keepalive），PASS |

被解出的官方会话明文（节选）：

```
SEND len=32   17 00 06 76 33 2e 33 2e 33 00 08 76 33 2e 33 2e 33 2d 31 00 00   ("v3.3.3" / "v3.3.3-1")
RECV len=16   2d                                                                 (Packets.Connected)
RECV len=1248 02 15 00 00 04 d4 7b 22 ...                                       (补丁清单 JSON)
RECV len=544  31 00 01 66 65 79 4a ...                                           (JWT)
SEND len=16   6d 00 00 01                                                        (keepalive)
```

算法（详见 `REPORT.md` §2.11）：
`AES-256-CBC` + `PKCS#7` + `uint32_be(len)` 前缀，
KEY = `uPOEUg0Y8pOtjXOFOtp8Wj0KH8izGKAP`，IV = `a1de4bb12a507ee8`。

GDScript 复刻位于 `fork_base/scripts/compat/AtlasPackerFallback.gd`，
自检脚本 `fork_base/tools/packer_test.gd`（`PACK MATCH: true` / `unpack(server body) = 2d`）。

### F. fork 直连官方生产服

| 环节 | 结果 |
|---|---|
| 版本落差根因 | `_custom_features="steam,production,omnia_atlaspacker,omnia_str"`（**带下划线**；`custom_features=` 无效） |
| 运行日志 | `[Modules] production, hub hub.kaetram.com:20526, api https://api.kaetram.com` |
| Hub 握手 | `[Updater] Received VERSION: server_major=v3.3.3 server_version=v3.3.3-1` |
| 更新流程 | `[Updater] Received COMPLETE`，后续 sprite/item/mob/quest 等数据下载全部正常 |
| 世界列表 | `https://api.kaetram.com/all` → **5 个世界全部 v3.3.3**，客户端显示 5 worlds / 0 skipped |
| 脚本错误 | `--import` 与实际运行两轮均 **0 SCRIPT ERROR / 0 ERROR** |

`https://devapi.kaetram.com/all` 返回 v3.4.0 —— 说明 v3.3.3 客户端只能直连生产服，
这是「不追 v3.4.0」策略的技术依据。

### G. stock Godot 承载官方引擎语义的补齐

| 缺口 | 处理 | 验证 |
|---|---|---|
| `RenderingServer.shader_warm_up()` | `OmniaCompat.shader_warm_up()` | 0 脚本错误 |
| `TileSet` 的 `map_*` 烘焙元数据被丢弃 | `scripts/map/KaetramTileSet.gd`（`@export` 声明 8 个属性）+ 挂到两个 tileset | 8 个属性全部读回原值 |
| `AStarGrid2D.max_traversals` | `Map.gd` 加存在性守卫 | 0 脚本错误 |

---

**总判定：PASS**
