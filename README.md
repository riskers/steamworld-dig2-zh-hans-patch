# SteamWorld Dig 2 - Simplified Chinese Language Patch (简体中文汉化补丁)

为《SteamWorld Dig 2》(SteamPC 版) 添加完整简体中文翻译的非官方粉丝汉化补丁。
全部游戏文本（主线、支线、对话、物品、成就提示等）均已翻译，并内置了重新渲染的 CJK 位图字体，无需任何系统字体或额外依赖。

## 下载

📥 **[前往 Releases 页面下载最新版](https://github.com/riskers/steamworld-dig2-zh-hans-patch/releases/latest)** —— 下载 zip，解压后双击安装脚本即可。

## 截图

| 主菜单 | 存档界面 |
|:---:|:---:|
| ![主菜单](screenshots/menu.png) | ![存档界面](screenshots/save.png) |

通关结算（全流程通玩无缺字）：

![通关结算](screenshots/end.png)

游戏内对白（补丁内置的 CJK 位图字体渲染，无系统字体依赖）：

![游戏内对白](screenshots/dialogue.png)

## 环境要求

- Steam 版 SteamWorld Dig 2（Windows / macOS 通用）
- 补丁基于 Steam buildid **2103185** 制作；其他版本请先备份、出错可用卸载脚本还原

## 安装（macOS）

1. 双击 `install.command`
   - 若提示找不到游戏，把游戏目录（包含 `SteamWorld Dig 2.app` 的文件夹）拖入终端窗口回车
   - 若提示「无法打开，因为无法验证开发者」：右键 `install.command` → 打开，或在终端执行
     `xattr -d com.apple.quarantine install.command` 后再双击
2. 看到「安装完成」后启动游戏即可

> 如果游戏从未运行过、脚本没能写入配置文件，请在游戏内 **选项 → 语言** 选择 中文；
> 或手动编辑 `~/Library/Application Support/SteamWorld Dig 2/<数字>/settings.xml`，
> 把 `Language.Custom` 的 `Value` 改为 `zh-Hans`。

## 安装（Windows）

1. 双击 `install.bat`；找不到游戏时把游戏根目录拖到窗口里回车
2. 启动游戏，在 **Options → Language** 选择 中文（脚本会自动尝试写入配置；没写上就按上面手动改）

> ⚠️ Windows 流程**未经实机验证**（本补丁只在 macOS 上完整验证过）。如安装失败，可手动把 `patch/` 下的文件复制进游戏的 `Bundle` 目录，或提 issue。

## 安装后是中文但想换回来 / 设置里找不到中文

- 游戏内：**选项 → 语言** 切换
- 手动改配置：找到 `settings.xml`（macOS 在 `~/Library/Application Support/SteamWorld Dig 2/`，Windows 一般在 `%APPDATA%\SteamWorld Dig 2\`），把

```xml
<Setting Key="Language.Custom" Value="zh-Hans" />
```

的 `Value` 改成 `""`（恢复默认英文）。

## 卸载

- macOS：双击 `uninstall.command`
- Windows：双击 `uninstall.bat`

脚本会把首次安装时备份的原版文件还原，并删除新增的中文语言文件。游戏本体文件不被修改，Steam 校验完整性也不会报错。

## 补丁内容

| 文件 | 说明 |
| --- | --- |
| `patch/Language/zh-Hans.csv` | 全部 UI 与文本翻译（约 1050 条） |
| `patch/Language/zh-Hans_conversations.csv` | 全部对话翻译（约 1360 条） |
| `patch/Definitions/languages.xml` | 注册 zh-Hans 语言（在原版 6 语言基础上追加） |
| `patch/Fonts/*.fnt, *.png` | 重建的 17 套位图字体及图集（每套新增 2017 个汉字/符号字形） |

原理：游戏引擎按 `Language/<语言名>.csv` 加载翻译、按 `Fonts/` 加载位图字体，**不做任何代码修改**，仅替换/新增数据文件。因游戏字体是纯位图字体（无系统字体回退），汉化必须重建字体图集，本补丁的 CJK 字形由 macOS 系统字体 Hiragino Sans GB 渲染生成。

## 已知限制

- 个别留空/占位字符串保持英文（如开发调试字体 `vectron_message`、片尾原版职员表）
- 若游戏后续更新导致文本结构变化，需等补丁更新

## 制作说明

本补丁全程由 AI（Claude Code）完成：文本翻译、CJK 字体重建、安装/卸载脚本、打包，均无人工修改。耗时约 **1.5 小时**，消耗约 **3200 万 token**。补丁在 **macOS 上已实机验证**（主菜单、对白、存档界面均正常）；**Windows 流程未经实机验证**。

## 免责声明

本补丁为爱好者制作的非官方模组，与 Image & Form / Thunderful 无关。
分发的文件仅包含本项目自行制作的翻译文本与位图字体，不含任何游戏原始程序或资源文件。
字体渲染自 Hiragino Sans GB（Apple/Fontworks 版权所有），仅以位图形式随补丁分发，如有侵权请联系删除。
使用风险自负；请购买正版游戏。

---

*Patch v1.0 · 2026-12-19 · for Steam build 2103185 (appid 571310)*
