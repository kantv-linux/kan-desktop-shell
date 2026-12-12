

<p align="center">
  <a href="/README.md">English</a> |
  <strong>简体中文</strong> 
</p>

在分析/调研了GNOME, KDE, [Xfce](https://www.xfce.org/), [LXQt](https://lxqt-project.org/), [Noctalia](https://noctalia.dev/), [Dux Shell](https://duxlabs.dev/), [Pop!_OS COSMIC](https://system76.com/cosmic), [Deepin DDE](https://www.deepin.org/zh/dde/), and [Omarchy desktop shell](https://github.com/omacom/omarchy), we have selected [Omarchy desktop shell](https://github.com/omacom/omarchy) 等不同Linux 桌面后,  我们最终选择了[Omarchy desktop shell](https://github.com/omacom/omarchy) 作为 当前 Kan-Linux的默认桌面(DDE的确漂亮美观,但是非常不容易裁剪,尤其是在Qt之上又做了一层DTK,从软件工程的角度而言,这或并非最佳实践:本身Qt就是跨平台的高性能UI框架,在上面再做一层DTK或会带来更多bug,大大提高桌面的复杂度同时降低桌面的稳定性).

主要原因如下:

- 有品味

- 与传统发行版的桌面截然不同的用户体验

- 易于裁剪(高度可裁剪)

主要风险:

- 与quickshell 高度绑定, 上游quickshell自2026-10-22日以来已经停止更新 (可能因为quickshell核心作者已经是Omarchy Linux核心成员),因而无法得到与Omarchy Linux完全一致的UX体验(非常典型的例子:两个发行版的核心组件之一都是Hyprland 与quickshell,但是Kan-Linux中存在多显示器场景下的焦点问题).


Omarchy desktop shell的UI/UX设计对传统Linux桌面是很好的启发:到底什么样的交互设计才是更好的交互设计?传统桌面发行版千篇一律的风格尤其是高度模仿Windows的UI/UX风格就一定好吗?


本项目为完全开源项目,便于在Kan-Linux中修改,测试.

欢迎C++, Rust, UI/UX专家加入本项目,借鉴Omarchy desktop shell的设计理念,打造自有知识产权的kan-desktop-shell.

## 致谢
- 感谢 [Omarchy Desktop Shell](https://github.com/omacom/omarchy) 带来的启发
- 感谢全体 Linux 社区（各个专业技术组织与各种复杂的技术栈）

## 许可证
本项目采用 MIT 许可证。

## 商标声明
本项目可能包含第三方商标或标识，第三方商标的使用需遵守其各自的相关规定。

