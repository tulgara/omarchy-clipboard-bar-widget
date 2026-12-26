import QtQuick
import qs.Ui

// Clipboard button on the bar. Clicking it toggles the omarchy.clipboard
// overlay panel (the same panel opened by SUPER + CTRL + V).
//
// Uses BarIconButton so the widget renders cleanly on both horizontal and
// vertical bars: on a vertical bar it takes a fixed height slot and flexes
// its width; on a horizontal bar it takes a fixed width slot and flexes its
// height. The md-clipboard glyph is drawn as an optical icon by BarIconButton.
BarWidget {
  id: root
  moduleName: "solo.clipboard"

  implicitWidth: button.implicitWidth
  implicitHeight: button.implicitHeight

  BarIconButton {
    id: button
    anchors.fill: parent
    bar: root.bar
    text: "󰅇"
    tooltipText: "Clipboard history"
    onPressed: function() {
      if (root.bar) root.bar.run("omarchy-shell shell toggle omarchy.clipboard")
    }
  }
}
