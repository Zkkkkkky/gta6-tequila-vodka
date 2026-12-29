# GTA VI · Tequila 与 VODKA 使用说明

这份仓库保存两套 Windows 版兼容层的 **1440p 画质、启动参数和键鼠预设**，方便重装或换机后恢复。已有安装可以直接启动。刚克隆仓库的用户需要另备兼容层发行包和自己的游戏文件。

## 让 AI 助手准备环境

在克隆后的仓库根目录打开支持读取本地文件的 AI 助手，把下面这段话发给它。

> 先读根目录的 AGENTS.md、README.md 和 scripts/Restore-Preset.ps1。请用中文帮我准备 Windows 运行环境。先只读检查现有文件和配置，区分游戏本体、兼容层安装目录和仓库预设。列出已具备的条件、缺失项和下一步。只询问无法从本机确定的信息。找到可用安装后，先用 -WhatIf 预览，告诉我会改哪些文件。保留现有键位和存档，等我确认后再应用预设。

**刚克隆时**，`Tequila-0.7.2\` 只有中文启动脚本和便携标记，`VODKA-0.9.2\` 可能完全不存在。先按下文准备游戏和任意一套兼容层，无需同时安装两套。

## 准备游戏本体

- 已有 Xbox Series 版游戏文件时，优先使用本地副本。没有本地副本时，可参考仓库维护者提供的 [游戏本体获取页面（PTrip）](https://ptrip.net/zh-cn/bt/e37c7b91146a316e15bfb28c81b3420f4527d587/)。这是第三方链接，仓库未核验页面内容、文件完整性或版本。请仅使用有权使用的副本。
- 将完整游戏目录放在仓库和兼容层安装目录之外。找到包含 `game_scarlett_master.exe` 的那一层，选作启动器的游戏目录。例如文件位于 `D:\Games\GTAVI\game\game_scarlett_master.exe` 时，选择 `D:\Games\GTAVI\game`。
- `paths.gameDir` 指向游戏目录。`-InstallDir` 指向包含启动器和运行核心的兼容层目录。两个路径用途不同。

## 选择兼容层

| 项目 | Tequila 0.8.1 | VODKA 0.9.2 |
| --- | --- | --- |
| 本机目录 | `Tequila-0.7.2\`（升级后保留旧名） | `VODKA-0.9.2\` |
| 启动入口 | `启动龙舌兰.cmd` | `vodka-launcher.exe` |
| DLSS 模式 | 原生分辨率 | 质量 |
| 光线重建 | 开启 Beer RR | 关闭 |
| 神经渲染比例 | 100% | 75% |
| 绘制距离 | 80% | 50% |
| 人群与车流密度 | 各 75% | 各 40% |

两套预设均选用 Series X、2560×1440、硬件光追和 DLSS 3× 帧生成。120 FPS 是设置值，实际帧率取决于硬件和场景。设备不支持相关功能时，先在启动器中关闭神经渲染和帧生成。

Tequila 0.8.1 的运行日志显示它会忽略 `path_tracing`、`standalone_rtao` 和 `sharper_textures`。仓库预设已省略这三项，原安装中的文件保持不变。

## 在原电脑上启动

关闭另一套程序，双击表中的入口。Tequila 的中文启动脚本会将语言设为简体中文，并把临时文件、WebView、缓存和数据放到当前安装目录。VODKA 可在启动器中单独设置游戏语言。确认游戏路径和运行库状态后点击 **Play**。游戏内按 **F10** 调整画质或按键。

两个启动器可以指向同一份游戏文件。它们分别使用各自的 `data\7952987A\saves\` 和 `cache\`，切换时进度不会自动同步。迁移前请另行备份两边的存档。

## 在新电脑上准备

1. 准备 Windows 10/11 x64、支持 AVX2 的处理器、Git 和 PowerShell 7。两套预设面向 NVIDIA RTX 显卡，建议至少 8 GB 显存。另请核对所选版本对 DirectX 12、显卡及驱动的要求。

   本仓库公开可读，无需登录 GitHub 即可克隆和拉取更新。普通访客可以在本地修改，不能直接推送到本仓库。首次使用时在目标父目录执行以下命令。已经克隆的用户直接进入仓库根目录。

   ```powershell
   git clone https://github.com/Zkkkkkky/gta6-tequila-vodka.git
   Set-Location .\gta6-tequila-vodka
   ```

2. 按需准备一套或两套程序。可从 [Tequila 0.8.1 发行页](https://github.com/recompdev/tequila/releases/tag/v0.8.1) 获取 `tequila-win64.zip`，对照同版 `SHA256SUMS.txt` 校验。VODKA 请保留已有的 0.9.2 发行包，本次核对时其 GitHub 发行接口返回 HTTP 451，无法确认下载可用性。
3. 将程序分别解压到独立目录，保留启动器、主程序、`shader-replace\`、`scripts\` 和许可证。下面的命令沿用上表的目录名，也可以传入其他安装路径。Tequila 请把仓库中同目录的 `启动龙舌兰.cmd` 和空文件 `tequila-portable.txt` 放在启动器旁，并创建 `temp\`。VODKA 新安装请在首次启动前于启动器旁新建空文件 `vodka-portable.txt`。
4. 打开启动器，选好本机游戏目录。将运行核心指向同一安装目录的 `tequila.exe` 或 `vodka.exe`，把数据和缓存分别设为该目录下的 `data\` 和 `cache\`。在 **Runtimes** 页面检查并安装所需组件，保存后关闭程序。确认启动器旁已生成 `launcher-config.json`。

## 恢复前检查

在仓库根目录打开 PowerShell 7，替换示例路径。可从已有的 `launcher-config.json` 中读取 `paths.gameDir`。下例检查 Tequila，使用 VODKA 时将前两行改为 `$name = 'vodka'` 和对应的安装目录。

```powershell
$name = 'tequila'
$install = '.\Tequila-0.7.2'
$game = 'D:\Games\GTAVI\game'
Test-Path -LiteralPath (Join-Path $game 'game_scarlett_master.exe') -PathType Leaf
foreach ($item in "$name-launcher.exe", "$name.exe", 'shader-replace', 'launcher-config.json') {
    [pscustomobject]@{ Item = $item; Found = Test-Path -LiteralPath (Join-Path $install $item) }
}
```

第一行结果为 `False` 时先核对游戏目录。缺少程序或着色器时检查发行包和解压层级。仅缺 `launcher-config.json` 时先完成启动器首次配置。文件存在只表示找到了路径，仍需在启动器检查运行库。

## 恢复预设

关闭游戏和启动器，在仓库根目录打开 **PowerShell 7**。先运行对应的预览命令，检查目标目录。预览不会写入文件，也不会验证游戏目录、程序版本或运行库。

```powershell
.\scripts\Restore-Preset.ps1 -InstallDir .\Tequila-0.7.2 -WhatIf
.\scripts\Restore-Preset.ps1 -InstallDir .\VODKA-0.9.2 -WhatIf
```

确认后去掉 `-WhatIf`。以下示例分别展示保留当前按键和一并恢复按键的用法。

```powershell
.\scripts\Restore-Preset.ps1 -InstallDir .\Tequila-0.7.2
.\scripts\Restore-Preset.ps1 -InstallDir .\VODKA-0.9.2 -IncludeBindings
```

脚本根据程序文件选择 [Tequila 预设](presets/tequila) 或 [VODKA 预设](presets/vodka)，执行以下操作。

- 把已有目标文件按原目录结构备份到安装目录的 `backups\preset-日期时间\`。
- 将 `launch.json` 中的字段合并到启动器的 `launch`，保留原有路径和其他配置。请勿把 `launch.json` 当作整份启动器配置导入。
- 替换 `data\7952987A\settings.ini`。传入 `-IncludeBindings` 时还会替换 `data\bindings.ini`。脚本不会写入存档。

**验证结果**　记录脚本输出的备份目录，重新打开启动器确认游戏路径和分辨率。进入游戏后按 **F10** 核对画质。仅做过 `-WhatIf` 时应报告“预览通过”，尚未写入配置或验证游戏启动。

**回退时**，关闭程序，把脚本打印的备份目录中的文件按相对路径复制回安装目录。若某个文件此前不存在，备份中也没有它，可将新建的文件先移出再启动。

## 排查与维护

- 提示 `paths.dataDir`、`paths.larpExe` 或 `paths.bindings` 不匹配时，请在启动器里核对路径。使用外部数据目录时，保留自己的目录布局并手动对照预设修改。
- 在任一安装目录运行 `.\scripts\get-runtimes.ps1 -Components D3D12 -WhatIf` 可预览运行库检查。启动异常时查看该目录的 `logs\launcher.log`。首次准备着色器可能耗时较长。
- 仓库只跟踪审核过的文件。调好参数后，将需要保留的数值更新至对应的 `presets\` 目录，提交前运行 `git diff` 检查。不要提交完整的启动器配置、游戏文件、程序二进制、驱动组件、存档、日志、缓存或备份。
