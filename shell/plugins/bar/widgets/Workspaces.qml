import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Io
import Quickshell.Hyprland
import qs.Commons
import qs.Ui

BarWidget {
  id: root
  moduleName: "omarchy.workspaces"

  function workspaceById(id) {
    var values = Hyprland.workspaces.values
    for (var i = 0; i < values.length; i++) {
      if (values[i].id === id) return values[i]
    }

    return null
  }

  // Product surface is exactly workspaces 1-5. Ids 6+ only come from
  // Hyprland's gap-plug minting a replacement workspace; surfacing those here
  // is what made a "6th workspace" appear on the bar.
  function workspaceIds() {
    return [1, 2, 3, 4, 5]
  }

  // This bar lives on one monitor. Workspace switching and the focused
  // marker follow that monitor, not whichever output last held keyboard
  // focus — otherwise clicking "2" on the left screen warps the cursor to
  // the right screen whenever workspace 2 happens to live there.
  readonly property string screenName: {
    var w = root.QsWindow ? root.QsWindow.window : null
    return w && w.screen ? String(w.screen.name || "") : ""
  }

  // Hyprland socket2 事件流在 runtime dir 被 remount 时会断；
  // 轮询 monitors 作为兜底，按本 bar 所在显示器取 active workspace，
  // 保证点击后焦点能跟着走。
  property int polledFocusedId: 1
  Timer {
    interval: 400
    repeat: true
    running: true
    triggeredOnStart: true
    onTriggered: wsPoll.running = true
  }
  Process {
    id: wsPoll
    command: ["hyprctl", "-j", "monitors"]
    stdout: StdioCollector {
      waitForEnd: true
      onStreamFinished: {
        try {
          var list = JSON.parse(text || "[]")
          var name = root.screenName
          var fallback = 0
          for (var i = 0; i < list.length; i++) {
            var ws = list[i].activeWorkspace
            if (!ws || !ws.id) continue
            if (name && list[i].name === name) {
              root.polledFocusedId = ws.id
              return
            }
            if (!fallback) fallback = ws.id
          }
          if (fallback) root.polledFocusedId = fallback
        } catch (e) {}
      }
    }
  }

  function focusWorkspace(id) {
    if (!root.bar) return
    // Bring the workspace here first (move, not on_current_monitor's swap) so
    // the other workspaces on this monitor keep their windows instead of
    // trading places with the other screen. Then switch to it.
    var ws = String(id)
    var pre = ""

    // If the target is the other monitor's active and only workspace, the move
    // below leaves that monitor with none and Hyprland plugs the gap with a
    // brand-new numbered workspace (createNumbered). Park one of our empty
    // workspaces over there first so the gap is filled from existing stock and
    // no 6+ id is minted.
    var target = root.workspaceById(id)
    if (target && target.active && target.monitor && target.monitor.name && target.monitor.name !== root.screenName) {
      var values = Hyprland.workspaces.values
      var sibling = false
      var spare = null
      var spareFallback = null
      for (var i = 0; i < values.length; i++) {
        var w = values[i]
        if (!w || w.id === id || w.id <= 0) continue
        if (w.monitor && w.monitor.name === target.monitor.name) {
          sibling = true
          break
        }
        if (!w.active && w.toplevels.values.length === 0) {
          if (w.id <= 5 && !spare) spare = w
          else if (!spareFallback) spareFallback = w
        }
      }
      var donor = spare || spareFallback
      if (!sibling && donor)
        pre = "hyprctl dispatch " + Util.shellQuote("hl.dsp.workspace.move({ workspace = \"" + String(donor.id) + "\", monitor = \"" + target.monitor.name + "\" })") + " >/dev/null; "
    }

    root.bar.run(pre + "hyprctl dispatch " + Util.shellQuote("hl.dsp.workspace.move({ workspace = \"" + ws + "\", monitor = \"current\" })") + " >/dev/null; hyprctl dispatch " + Util.shellQuote("hl.dsp.focus({ workspace = \"" + ws + "\" })"))
  }

  readonly property real trailingGap: root.vertical ? 0 : Style.spaceReal(1.5)

  implicitWidth: grid.implicitWidth + trailingGap
  implicitHeight: grid.implicitHeight

  GridLayout {
    id: grid
    anchors.fill: parent
    anchors.rightMargin: root.trailingGap
    columns: root.vertical ? 1 : root.workspaceIds().length
    columnSpacing: root.vertical ? 0 : Style.space(1)
    rowSpacing: root.vertical ? Style.space(2) : 0

    Repeater {
      model: root.workspaceIds()

      WidgetButton {
        required property int modelData

        readonly property var workspace: root.workspaceById(modelData)
        readonly property bool occupied: workspace !== null && workspace.toplevels.values.length > 0
        readonly property bool focused: root.polledFocusedId === modelData

        bar: root.bar
        text: focused ? "\uDB85\uDCFB" : (modelData === 10 ? "0" : String(modelData))
        opacity: occupied || focused ? 1 : 0.5
        horizontalMargin: 6
        verticalPadding: 6
        fixedWidth: root.vertical ? root.barSize : Style.space(20)
        fixedHeight: root.barSize
        onPressed: function() { root.focusWorkspace(modelData) }
      }
    }
  }
}
