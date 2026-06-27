# Menubar Countdown 交接说明

## 当前定位

这是一个 macOS 菜单栏普通倒计时 App，目标是“小而美”：只做倒计时，不做番茄钟，不含广告、账号、订阅或付费功能。

当前安装名称为 `Menubar Countdown.app`，源码工程名称仍是 `MenubarTimer`。

## 已实现行为

- 菜单栏空闲时显示沙漏图标。
- 倒计时时在菜单栏显示剩余时间，格式为 `HH:MM:SS`。
- 倒计时运行时菜单提供：
  - `暂停` / `继续`
  - `停止`
  - `设置…`
  - `退出`
- 打开设置窗口不会影响当前倒计时。
- 在设置里点击 `Start` 才会用新的时间替换当前倒计时。
- 从菜单栏点击 `设置…` 时会尝试把设置窗口拉到当前空间并置顶。
- 倒计时结束时会播放系统提示音并发送 macOS 通知。

## 休眠行为

- 仅熄屏或锁屏但 Mac 仍保持唤醒时：倒计时继续，结束提醒正常。
- 合盖或系统真正睡眠时：App 被系统挂起，睡眠期间不会提醒。
- 唤醒后：App 根据真实墙钟时间检查是否已过期；如果已过期，会归零并立即提醒。
- 当前版本不会阻止 Mac 进入睡眠。

## 关键文件

- `MenubarTimer/MenubarTimerApp.swift`
  - App 入口
  - 菜单栏内容
  - 设置窗口打开和置顶逻辑
- `MenubarTimer/CountdownTimer.swift`
  - 倒计时状态
  - 暂停、继续、停止
  - 使用结束时间计算剩余秒数
- `MenubarTimer/SettingsView.swift`
  - 小时、分钟、秒设置窗口
- `MenubarTimer/ExpirationNotifier.swift`
  - 通知权限
  - 到点提示音和系统通知
- `script/build_and_run.sh`
  - 本地编译、打包、签名、运行脚本
- `script/make_icns.py`
  - 生成 `AppIcon.icns`

## 本地构建

```sh
./script/build_and_run.sh --verify
```

输出 App 位于：

```text
dist/MenubarTimer.app
```

## 本地安装

```sh
cp -R dist/MenubarTimer.app "/Applications/Menubar Countdown.app"
open "/Applications/Menubar Countdown.app"
```

如果启动台不显示或图标没刷新：

```sh
/System/Library/Frameworks/CoreServices.framework/Frameworks/LaunchServices.framework/Support/lsregister -f "/Applications/Menubar Countdown.app"
killall Dock
```

## 已知限制

- 当前为本机 ad-hoc 签名，不适合作为正式分发包。
- 没有阻止睡眠，因此合盖睡眠期间不会到点提醒。
- UI 部分仍有英文，例如设置窗口标题和按钮；菜单项已按用户习惯改为中文。
- 源码来自 ZIP 快照，不保留完整上游 Git 历史。

## 后续建议

1. 如果要正式公开发布，补 Developer ID 签名和 notarization。
2. 如果希望合盖也能提醒，需要设计防睡眠策略；这会改变省电行为，不建议默认开启。
3. 可以把设置窗口文本完整中文化。
4. 可以增加“开机启动”选项。
