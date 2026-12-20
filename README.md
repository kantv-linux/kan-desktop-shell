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

## Why we maintain standalone repo

- The upstream Omarchy desktop shell is too heavy and too noise.
- The upstream Omarchy desktop shell is tightly coupled to Quickshell. Upstream Quickshell has not received updates since 2026-10-22, likely because its core developer is a key member of the Omarchy-Linux team. Consequently, we cannot guarantee a UX experience identical to Omarchy-Linux.

- We **respect the work of upstream Omarchy desktop shell and its contributors**. Some of our patches have been verified effective by community members or Omarchy bot, yet they were not merged upstream. Beyond individual PR outcomes, **our priorities for engineering quality, release cadence, and integration with our desktop stack** differ from the upstream direction.

By maintaining Kan-Desktop-Shell(or KDS) as a standalone open-source project:

- We can merge validated fixes, stability improvements and feature changes that fit Kan‑Linux, without waiting for upstream review decisions.
- We own our engineering workflow, CI standards and code organization, **aligning with the practices of [llama.cpp](https://github.com/ggml-org/llama.cpp)** and **learning from its engineering workflow**, so we can steadily improve maintainability and quality over time.
- We welcome external contributors to collaborate here, forming a community around our shared goals.

This is **NOT** a rejection of upstream. We may still send suitable patches to upstream projects when it makes sense for both sides.

This is fully open source and community driven. It is **NOT** affiliated with the original Omarchy desktop shell project.

Kan-Desktop-Shell(or KDS) is fully open source(what you see here is what's running in Kan-Linux), allowing straightforward modification and testing within Kan-Linux.




The UI/UX design of Omarchy desktop shell offers valuable inspiration for traditional Linux desktops: what constitutes better interaction design? Is the conventional, Windows-like UI/UX adopted by most classic Linux distributions inherently superior?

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

Omarchy desktop shell is a tasteful Linux desktop shell by DHH. Read more at [omarchy.org](https://omarchy.org).Omarchy desktop shell is released under the [MIT License](https://github.com/omacom/omarchy/blob/quattro/LICENSE). 

Original code from Omarchy desktop shell is licensed under the [MIT License](https://github.com/omacom/omarchy/blob/quattro/LICENSE). New contributions to Kan‑Desktop-Shell(KDS) are licensed under [MIT License](https://github.com/kan-linux/kan-land/blob/master/LICENSE.md).

