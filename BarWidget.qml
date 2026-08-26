import QtQuick
import Quickshell
import qs.Ui

BarWidget {
  id: root
  moduleName: "foco.clock"

  property string screen: "setup"
  property int selectedDuration: 25
  property int breakDuration: 5
  property bool dndEnabled: false
  property int timeRemaining: 25 * 60
  property bool isRunning: false
  property bool isWorkMode: true

  readonly property bool opened: panelLoader.item ? panelLoader.item.opened === true : false

  function open() { if (panelLoader.item) panelLoader.item.open() }
  function close() { if (panelLoader.item) panelLoader.item.close() }
  function toggle() { if (panelLoader.item) panelLoader.item.toggle() }

  function injectPanel() {
    if (!panelLoader.item) return
    panelLoader.item.bar = root.bar
    panelLoader.item.anchorItem = button
    panelLoader.item.hostWidget = root
  }

  function notify(title, message) {
    Quickshell.execDetached(["notify-send", "-a", "Modo Foco", title, message])
  }

  function playSound() {
    Quickshell.execDetached(["paplay", "/usr/share/sounds/freedesktop/stereo/complete.oga"])
  }

  function startSession() {
    root.timeRemaining = root.selectedDuration * 60
    root.isWorkMode = true
    root.isRunning = true
    root.screen = "running"

    if (root.dndEnabled) {
      Quickshell.execDetached(["omarchy", "toggle", "dnd"])
    }
  }

  function endSession() {
    root.isRunning = false
    root.screen = "setup"
    root.timeRemaining = root.selectedDuration * 60

    if (root.dndEnabled) {
      Quickshell.execDetached(["omarchy", "toggle", "dnd"])
    }
  }

  implicitWidth: button.implicitWidth
  implicitHeight: button.implicitHeight
  onBarChanged: injectPanel()

  Timer {
    interval: 1000
    repeat: true
    running: root.isRunning
    onTriggered: {
      if (root.timeRemaining > 0) {
        root.timeRemaining -= 1
      } else {
        root.playSound()
        if (root.isWorkMode) {
          root.notify("Sessão de foco concluída", "Hora da pausa (" + root.breakDuration + " min).")
          root.isWorkMode = false
          root.timeRemaining = root.breakDuration * 60
        } else {
          root.notify("Pausa encerrada", "Sessão finalizada.")
          root.endSession()
        }
      }
    }
  }

  function formatTime(s) {
    var m = Math.floor(s / 60), sec = s % 60
    return (m < 10 ? "0" : "") + m + ":" + (sec < 10 ? "0" : "") + sec
  }

  Loader {
    id: panelLoader
    active: true
    source: Qt.resolvedUrl("Panel.qml")
    visible: false
    onLoaded: { root.injectPanel(); Qt.callLater(root.injectPanel) }
  }

  WidgetButton {
    id: button
    anchors.fill: parent
    bar: root.bar
    text: root.isRunning ? ("🍅 " + root.formatTime(root.timeRemaining)) : "🍅"
    tooltipText: "Modo Foco"
    onPressed: function(buttonCode) {
      if (buttonCode === Qt.LeftButton) root.toggle()
    }
  }
}
