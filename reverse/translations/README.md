# 翻译表导出说明（Kaetram v3.3.3）

本目录是 Kaetram v3.3.3 客户端内 8 个 `.translation` 资源（Omnia 自研 `OptimizedTranslation` 格式，Godot `OptimizedTranslation` 二进制变体）的完整转储。

## 目录结构

```
translations/
├── README.md
├── msgid_map.json          # 恢复出的 msgid → (bucket|hash) 映射，可复用的反查底稿
├── <ns>/                   # 每个命名空间一个目录
│   ├── messages.csv        # 主表：bucket,hash,msgid,english,<19 个语言列>
│   ├── <locale>.csv        # 单语言对照：english,<locale>
│   └── fork_ready.csv      # 可直接被 Godot `csv_translation` 导入器使用的表
└── _patch_patch/           # patch-v3.3.3-1 相对主包在 `translations` 命名空间上的增量
    └── translations.<locale>.csv
```

## 命名空间

`achievements` / `crafting` / `descriptions` / `housing_names` / `misc` / `npcs` / `quests` / `translations`

与客户端 `tools/text_fit/csv_table.gd` 中 `_o1af9587b` 常量一致，客户端原始工程使用的源文件为 `res://translations/<ns>.csv`（CSV 首列为 key，其余列为 locale）。

## 语言（19）

`ar de en es fr hi id it ja ko nb nl pl pt ro ru tl tr zh`

对齐方式：Godot `OptimizedTranslation` 的元素 key = `fnv1a(msgid, seed=bucket_func)`，**与 locale 无关**，因此同一 `(bucket, key)` 在所有语言文件中指向同一条 msgid，可据此把 19 个语言文件逐行对齐。英文取 `en`（存在时）。

## 汉化状态

**官方简体中文（zh）已随包提供，12579 条 zh 列 100% 有值。**

`fork_base/scripts/constants/Modules.gd` 的语言表含 `"zh": "简体中文"`，
运行时 `ensure_locale_loaded()` 会按 `res://translations/<ns>.<locale>.translation` 动态挂载，
因此在游戏设置里切到简体中文即可生效，无需改代码。

已用 Godot 4.6.1 实测：fork 与官方客户端的翻译行为**逐键一致，0 回归**（详见 `../VERIFY.md` 附录 B）。

## msgid 是什么，为什么重要

`OptimizedTranslation` 是**哈希索引**结构：Godot 查一条译文时，
先算 `fnv1a(msgid, 0)` 定位 bucket，再算 `fnv1a(msgid, func)` 得到元素 key。
也就是说 **CSV 的首列必须是 msgid 本身**，否则该行在运行时永远查不到。

因此：
- **已知 msgid** → 可以在 CSV 里直接编辑该行译文。
- **未知 msgid** → 只能给一个占位 key，该行的译文在运行时不会被查到。

## msgid 恢复情况

| 命名空间 | 总条数 | 已恢复 msgid | 覆盖率 | 运行时用到 | 运行时用到但 msgid 未知 |
|---|---:|---:|---:|---:|---:|
| housing_names | 1781 | 1781 | 100% | 1766 | **0** |
| descriptions | 2225 | 2213 | 99.5% | 1606 | **0** |
| achievements | 449 | 416 | 92.7% | 0 | **0** |
| quests | 1895 | 401 | 21.2% | 5 | **0** |
| translations | 4439 | 2592 | 58.4% | 1376 | **0** |
| misc | 1577 | 319 | 20.2% | 72 | **0** |
| crafting | 37 | 15 | 40.5% | 2 | **0** |
| npcs | 176 | 0 | 0% | 0 | **0** |
| **合计** | **12579** | **7737** | **61.5%** | **4827** | **0** |

> **关键结论**：客户端运行时真正查询的 4827 个键，msgid **100% 已知**。
> 因此汉化改写完全不需要依赖占位 key。

已确认并被哈希命中验证的命名模板：

- `name:piece.<key>`、`name:decoration.<key>`、`name:material.<key>`（housing_names）
- `description:ability.<key>.name` / `.description` / `.rank.<n>`（n 从 1 起，1-based）
- `description:item.<key>`、`description:resource.<key>`、`description:mob.<key>`（descriptions）
- `<questkey>:NAME|DESCRIPTION|TITLE|START_AREA|REWARD[_n]|OBJECTIVE[_n]`（quests）
- `<achievementkey>:NAME|DESCRIPTION`（achievements）
- `misc:<UPPER_KEY>`、`crafting:<UPPER_KEY>`、`enchant:<UPPER_KEY>`、`badges:<UPPER_KEY>`、`lessons:<UPPER_KEY>`、`<SECTION>_<UPPER_KEY>`（其余命名空间）

**未能恢复的部分**（misc 1258、translations 1847、quests 1494、npcs 176、achievements 33、crafting 22、descriptions 12）经穷举排查，其 msgid 空间不在客户端包内，特征为：

- NPC 对白、服务器下发文本（如 `"{{username}} needs to leave the house or instance first."`）；
- 由服务端/配置动态拼装的 UI 标签（如 `Snowcone ingredients`、`Crates`、`Bait kept`、`Leave party`、`Repair`）。

客户端 `Utils._o21becd7d()` 只对含 `:` 的字符串做 `tr()`，说明这类文本的 key 由服务端生成，客户端仅持有译文。

## msgid 判定器（oracle）

`messages.csv` 的 `bucket` 列 = bucket_table 中的起始下标，`hash` 列 = 元素 key。
Godot 的查找路径是可逆的：

```
h0   = fnv1a(msgid, seed 0)
p    = hash_table[h0 % S]
func = bucket_table[p + 1]
key  = fnv1a(msgid, seed func)
```

于是给定候选 msgid，可算出它落到哪个 bucket、得到什么 key；与记录值一致即**证明**正确。
这是一个**零误报**的原语：`_tools/msgid_oracle/verify_msgid_oracle.py` 在 7737 条已知 msgid 上误报 0 条。

回填脚本：`oracle_recover.py`（候选池反查）、`harvest_all_keys.py`（含上游仓库键池）、
`regen_fork_csv.py`（回填后重生成 `fork_ready.csv` 与 `fork_base/translations/<ns>.csv`）。

## 对未恢复条目的处理

`fork_ready.csv` 中未恢复 msgid 的行使用**稳定占位 key**：`<ns>_<bucket>_<hash>`。
该 key 稳定、可重复导入（相同条目每次导出结果一致）；由于这些行运行时从不被查询，
**占位 key 不影响任何行为**。拿到官方 CSV 后直接以官方 key 覆盖即可（英文值可作为匹配依据）。

## 重新生成

```bash
python3 ../_tools/export_final.py       # 首次全量导出
python3 _tools/msgid_oracle/oracle_recover.py # 用 oracle 回填 msgid
python3 _tools/msgid_oracle/regen_fork_csv.py # 重生成 fork_ready.csv 与 fork_base 的 CSV
```

依赖 `_tools/_archive/smaz.so`（由 Godot 4.6 `thirdparty/misc/smaz.c` 编译）解压 `OptimizedTranslation` 的 `strings` 段；`msgid_map.json` 为输入之一。
