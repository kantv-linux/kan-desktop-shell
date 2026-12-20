<p align="center">
  <strong>English</strong> |
  <a href="/docs/README.zh-CN.md">中文</a>
</p>

# Kan-Desktop-Shell

## Overview

Kan-Desktop-Shell(or kan-desktop-shell, or KDS) is the desktop shell of Kan-Linux.


After evaluating and researching various Linux desktop environments including GNOME, KDE, [Xfce](https://www.xfce.org/), [LXQt](https://lxqt-project.org/), [Noctalia](https://noctalia.dev/), [Dux Shell](https://duxlabs.dev/), [Pop!_OS COSMIC](https://system76.com/cosmic), [Deepin DDE](https://www.deepin.org/zh/dde/), and [Omarchy desktop shell](https://github.com/omacom/omarchy), we have selected a highly customized Omarchy desktop shell as the default desktop shell for the current Kan-Linux release, named KDS, or Kan-Desktop-Shell.



```mermaid

graph TD
    KanLinux["Kan-Linux"] --> KDS["KDS <br> (Kan-Desktop-Shell)"]
    KDS --> Hyprland["Hyprland<br/>Wayland Compositor"]
    KDS --> Quickshell["Quickshell"]
    Quickshell --> QtQuick["Qt Quick"]
    QtQuick --> Qt["Qt"]


Hyprland[<a href="https://github.com/kan-linux/Hyprland"         style="text-decoration:none;">Hyprland</a>    </span>];

Quickshell[<a href="https://github.com/kan-linux/quickshell"         style="text-decoration:none;"> QuickShell </a>   </span>];


```
    
The primary reasons for this choice are as follows:
- Tasteful desktop shell
- A user experience that stands apart from desktops on conventional Linux distributions
- Highly flexible and easy to trim down

Key risks:
- Tightly coupled to Quickshell. Upstream Quickshell has not received updates since 2026-10-22, likely because its core developer is a key member of the Omarchy-Linux team. Consequently, we cannot guarantee a UX experience identical to Omarchy-Linux.

The UI/UX design of Omarchy desktop shell offers valuable inspiration for traditional Linux desktops: what constitutes better interaction design? Is the conventional, Windows-like UI/UX adopted by most classic Linux distributions inherently superior?

This repo is fully open source(what you see here is what's running in Kan-Linux), allowing straightforward modification and testing within Kan-Linux.

We welcome C++, Rust and UI/UX specialists to join us.
We are interested in exploring alternative native implementations of kan-desktop-shell, inspired by the design philosophy of Omarchy desktop shell:
- kan-desktop-shell is currently a maintained downstream fork of Omarchy desktop shell.
- Over the long term, we may consider a fresh implementation in C++ or Rust. This would let us move away from the upstream codebase while keeping our preferred minimal workflow.
- Until then, this fork remains our stable desktop solution for Kan-Linux, maintained under the MIT license.

## Screenshots

<!-- desktop -->
#### desktop
<img width="1920" height="1080" alt="screenshot-2026-12-12_14-37-51-103" src="https://github.com/user-attachments/assets/ea2ba971-f689-4d41-b0a2-8c540dbfd6ca" />


<!-- apps -->
#### Built-in apps and links

Built-in apps / links
<img width="1916" height="1028" alt="screenshot-2026-12-12_16-21-05-674" src="https://github.com/user-attachments/assets/5eba9703-48b5-4bff-ba50-526a3335444f" />


After [install Google chrome via Kan-Agent](https://github.com/kan-linux/kan/discussions/52)(based on [linger](https://github.com/simplexai-labs/linger) + [llama.cpp](https://github.com/ggml-org/llama.cpp))

<img width="1920" height="1080" alt="screenshot-2026-12-12_16-54-19-383" src="https://github.com/user-attachments/assets/df52e67b-a3e5-4461-9c11-eacbacfc26ea" />


<!-- menu -->
#### desktop menu

<img width="1920" height="1080" alt="screenshot-2026-12-12_16-13-52-938" src="https://github.com/user-attachments/assets/6b1ab27f-ee3e-4edf-88f5-8d90e27f496d" />

<!-- about -->

<img width="1920" height="1080" alt="screenshot-2026-12-13_09-00-13-617" src="https://github.com/user-attachments/assets/97ec6b14-fa4f-4693-8b0e-475088613732" />


## Branches

- master
  https://github.com/kan-linux/kan-desktop-shell/tree/master, the default branch

- quattro
  https://github.com/kan-linux/kan-desktop-shell/tree/quattro, track Omarchy desktop shell's quattro branch

- i18n-sync
  https://github.com/kan-linux/kan-desktop-shell/tree/i18n-sync, backup branch(refer to https://github.com/kantv-linux/kan-desktop-shell/pull/1)

- kan-v0.3.2
  https://github.com/kan-linux/kan-desktop-shell/tree/kan-v0.3.2, the released branch in Kan-Linux v0.3.2
  
- kan-v0.3.3
  https://github.com/kan-linux/kan-desktop-shell/tree/kan-v0.3.3, the released branch in Kan-Linux v0.3.3

- kan-v0.3.4
  https://github.com/kan-linux/kan-desktop-shell/tree/kan-v0.3.4, the released branch in Kan-Linux v0.3.4

- kan-v0.3.5
  https://github.com/kan-linux/kan-desktop-shell/tree/kan-v0.3.5, the released branch in Kan-Linux v0.3.5

- kan-v0.3.6
  https://github.com/kan-linux/kan-desktop-shell/tree/kan-v0.3.6, the released branch in Kan-Linux v0.3.6

## Acknowledgements
- Thanks to [Omarchy's desktop shell](https://github.com/omacom/omarchy)
- Thanks to the entire Linux community(various tech orgs, such as Redhat(RHEL/Fedora/QEMU), SPI(Debian), Linux Foundation, Linaro, Canonical(Ubuntu), System76(Pop!_OS), UnionTech(Deepin/UOS)... and tech stacks)


## Trademarks
This project may include trademarks or logos belonging to third parties. Use of any third-party trademarks is governed by their respective policies.
  
  
## License

Omarchy desktop shell is a tasteful Linux desktop shell by DHH. Read more at [omarchy.org](https://omarchy.org).Omarchy desktop shell is released under the [MIT License](https://github.com/kan-linux/kan-desktop-shell/blob/master/LICENSE.omarchyshell). 

KDS(Kan-Desktop-Shell) is released under the [MIT License](https://github.com/kan-linux/kan-desktop-shell/blob/master/LICENSE.md). 

