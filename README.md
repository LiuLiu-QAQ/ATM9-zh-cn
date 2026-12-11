# ATM9-zh-cn — All the Mods 9 (1.1.1) 完整中文汉化

> **当前版本**：`v1.1`  
> **适用版本**：Minecraft `1.20.1` / Forge `47.4.0` / All the Mods 9 `1.1.1`  
> **更新日志**：详见 [CHANGELOG.md](./CHANGELOG.md)

---

## 简介

本项目为 **All the Mods 9 (1.1.1)** 整合包的静态简体中文汉化合集，包含 FTB Quests 完整任务书汉化、440+ 模组语言键覆盖、帕秋莉手册汉化以及资源蜜蜂运行期汉化 Mod。**无需安装 `I18nUpdateMod`**。

### 包含内容

| 目录 / 文件 | 说明 |
| --- | --- |
| `config/ftbquests/quests/` | 1.1.1 原版任务书结构（67 个章节、9 个章节组、76 个奖励表），保留全部任务 ID、奖励、依赖与布局，文本全面汉化与校对 |
| `kubejs/assets/` | ATM9 自定义 KubeJS、GTCEu、Productive Bees 简体中文语言文件 |
| `mods/productivebees-zh_cn-1.0.1-mc1.20.1-forge.jar` | 资源蜜蜂专属汉化 Mod（含基因样本运行期 tooltip 拦截与导览书汉化） |
| `resourcepacks/ATM9-1.1.1-完整汉化-1.20.1.zip` | 静态汉化资源包（`pack_format: 15`，合并 CFPA 社区汉化、模组内置中文、ATM9 补汉与帕秋莉手册） |
| `安装.ps1` | Windows 一键安装脚本（自动备份 `options.txt`、设置简体中文并置顶汉化资源包） |
| `SHA256SUMS.txt` | 全部 153 个文件的 SHA-256 完整性校验清单 |

---

## 安装方式

### 方式一：一键脚本安装（Windows 推荐）

1. 完全关闭游戏。
2. 下载本仓库（或 Release 压缩包）并解压。
3. 在解压目录打开 PowerShell，运行：

```powershell
.\安装.ps1 -InstancePath "你的 ATM9 1.1.1 实例目录路径"
```

脚本会自动完成以下操作：
- 备份原有 `options.txt`（生成 `options.txt.bak-时间戳`）；
- 复制合并 `config`、`kubejs`、`mods`、`resourcepacks` 到实例目录；
- 自动将游戏语言设为 `zh_cn`，并将 `ATM9-1.1.1-完整汉化-1.20.1.zip` 置于资源包列表**最高优先级（最上方）**。

### 方式二：手动安装

1. 完全关闭游戏。
2. 将本目录中的 `config`、`kubejs`、`mods`、`resourcepacks` 复制到 ATM9 1.1.1 实例目录，选择合并/覆盖同名文件。
3. 启动游戏，进入 **选项 -> 语言**，选择 **简体中文（中国大陆）**。
4. 进入 **选项 -> 资源包**，启用 `ATM9-1.1.1-完整汉化-1.20.1.zip`，并务必将其拖动到**已选资源包的最上方**（高于原版、模组资源及其他汉化资源包）。
5. 如果实例中装有 `mods/I18nUpdateMod.jar`，建议移除，避免自动汉化资源包覆盖本包的静态译文。

---

## 常见问题

- **为什么游戏内部分物品（如 `GregStar`）或提示（如 `Click to view recipe(s)`）仍显示英文？**  
  请在 **选项 -> 资源包** 中确认 `ATM9-1.1.1-完整汉化-1.20.1.zip` 已启用且位于已选列表**最上方**；如果使用旧版脚本安装过，请使用 `v1.1` 的 `安装.ps1` 重新运行或手动置顶。
- **支持哪些版本？**  
  本包基于 ATM9 `1.1.1`（MC 1.20.1 / Forge 47.4.0）制作与校验，其他小版本可能存在少量任务 ID 或新增词条差异。

---

## 来源与授权声明

- **CFPA 社区汉化**：[CFPAOrg/Minecraft-Mod-Language-Package](https://github.com/CFPAOrg/Minecraft-Mod-Language-Package)（CC BY-NC-SA 4.0）
- **ATM9 社区补汉**：ATM9 1.1.0/1.1.1 社区汉化补丁（柠娜 / 汉化补丁分享站）
- **资源蜜蜂汉化**：[chiba233/ProductiveBees_zh-cn](https://github.com/chiba233/ProductiveBees_zh-cn) v1.0.1（译文版权归原作者所有）
- **模组内置中文**：各模组自带 `zh_cn` 语言文件，版权归原模组作者/译者所有

> 本整合包汉化为非官方玩家汉化，仅用于个人游玩与测试。ATM9 原版任务书及 KubeJS 脚本遵循 All the Mods 团队的 All Rights Reserved 协议，请勿用于任何未经授权的公开整合包再分发。
