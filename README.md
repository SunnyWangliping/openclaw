# Windows 开发环境快速检查

你遇到的报错：

> `-File 形式参数的实际参数“.\check-dev-env.ps1”不存在`

说明 PowerShell 在**当前目录**没有找到这个脚本文件。请按下面步骤操作。

## 1) 先确认脚本文件在当前目录

在 PowerShell 执行：

```powershell
Get-ChildItem .\check-dev-env.ps1
```

- 如果能看到文件信息，再执行第 2 步。
- 如果提示找不到文件，说明你当前目录不对，或文件尚未下载到本地。

## 2) 推荐运行方式（更稳妥）

```powershell
& ".\check-dev-env.ps1"
```

如果系统限制脚本执行，再用：

```powershell
powershell -ExecutionPolicy Bypass -File ".\check-dev-env.ps1"
```

## 3) 也可以使用 CMD 启动器（避免手敲参数）

仓库里提供了 `check-dev-env.cmd`，在 PowerShell 或 CMD 里都可以执行：

```powershell
.\check-dev-env.cmd
```

## 脚本会检查什么

- git
- python / py
- node / npm
- pnpm
- winget/choco/scoop（可选包管理器）

如果缺失，会给出对应安装建议。
