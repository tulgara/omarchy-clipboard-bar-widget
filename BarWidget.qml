import QtQuick
import qs.Commons
import qs.Ui

// Clipboard button on the bar. Clicking it toggles the omarchy.clipboard
// overlay panel (the same panel opened by SUPER + CTRL + V).
BarWidget {
  id: root
  moduleName: "solo.clipboard"

  implicitWidth: button.implicitWidth
  implicitHeight: button.implicitHeight

  WidgetButton {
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
