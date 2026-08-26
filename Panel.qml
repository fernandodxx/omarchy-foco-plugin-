import QtQuick
import QtQuick.Layouts
import Quickshell
import qs.Commons
import qs.Ui

Panel {
  id: root
  moduleName: "foco.clock"
  manageIpc: false

  property var anchorItem: null
  property var hostWidget: null

  function open() { root.controller.show() }
  function close() { root.controller.hide() }

  readonly property int pad: Style.space(18)

  KeyboardPanel {
    id: panel
    anchorItem: root.anchorItem
    owner: root.hostWidget || root
    bar: root.bar
    open: root.opened
    focusTarget: keyCatcher
    
    readonly property int squareSize: Style.space(320)

    contentWidth: panel.fittedContentWidth(squareSize)
    contentHeight: panel.fittedContentHeight(Math.max(
      (root.hostWidget && root.hostWidget.screen === "setup"
        ? setupContent.implicitHeight
        : runningContent.implicitHeight) + root.pad * 2,
      squareSize
    ))

    PanelKeyCatcher {
      id: keyCatcher
      anchors.fill: parent
      onCloseRequested: root.close()

      Item {
        anchors.fill: parent
        anchors.margins: root.pad

        ColumnLayout {
          id: setupContent
          anchors.fill: parent
          spacing: Style.space(20)
          visible: root.hostWidget && root.hostWidget.screen === "setup"

          Text {
            text: "Modo Foco"
            color: Color.popups.text
            font.pixelSize: Style.font.display
            font.bold: true
            Layout.alignment: Qt.AlignHCenter
          }

          Text {
            text: "Escolha a duração da sessão"
            color: Color.popups.text
            opacity: 0.55
            font.pixelSize: Style.font.caption
            Layout.alignment: Qt.AlignHCenter
          }

          RowLayout {
            Layout.fillWidth: true
            spacing: Style.space(8)

            Text {
              text: "Tempo personalizado"
              color: Color.popups.text
              opacity: 0.85
              font.pixelSize: Style.font.body
              Layout.fillWidth: true
            }

            Rectangle {
              Layout.preferredWidth: 52
              Layout.preferredHeight: 28
              color: "transparent"
              border.color: Color.popups.border
              border.width: 1

              TextInput {
                id: customTimeInput
                anchors.fill: parent
                anchors.margins: 4
                color: Color.popups.text
                font.pixelSize: Style.font.body
                horizontalAlignment: TextInput.AlignHCenter
                verticalAlignment: TextInput.AlignVCenter
                validator: IntValidator { bottom: 1; top: 180 }
                selectByMouse: true

                onTextChanged: {
                  var n = parseInt(text, 10)
                  if (!isNaN(n) && n > 0 && root.hostWidget) {
                    root.hostWidget.selectedDuration = n
                  }
                }
                onAccepted: focus = false
              }
            }

            Text {
              text: "min"
              color: Color.popups.text
              opacity: 0.5
              font.pixelSize: Style.font.caption
            }
          }

          RowLayout {
            Layout.fillWidth: true
            spacing: Style.space(8)

            Repeater {
              model: [15, 25, 30]
              delegate: Rectangle {
                property int minutes: modelData
                property bool selected: root.hostWidget && root.hostWidget.selectedDuration === minutes
                Layout.fillWidth: true
                Layout.preferredHeight: 28
                color: "transparent"
                border.color: Color.popups.border
                border.width: selected ? 2 : 1

                Text {
                  anchors.centerIn: parent
                  text: minutes + " min"
                  color: Color.popups.text
                  opacity: selected ? 1.0 : 0.6
                  font.pixelSize: Style.font.caption
                  font.bold: selected
                }

                MouseArea {
                  anchors.fill: parent
                  onClicked: if (root.hostWidget) root.hostWidget.selectedDuration = minutes
                }
              }
            }
          }

          RowLayout {
            Layout.fillWidth: true
            spacing: Style.space(8)

            Text {
              text: "Intervalo (pausa)"
              color: Color.popups.text
              opacity: 0.85
              font.pixelSize: Style.font.body
              Layout.fillWidth: true
            }

            Rectangle {
              Layout.preferredWidth: 52
              Layout.preferredHeight: 28
              color: "transparent"
              border.color: Color.popups.border
              border.width: 1

              TextInput {
                id: breakTimeInput
                anchors.fill: parent
                anchors.margins: 4
                color: Color.popups.text
                font.pixelSize: Style.font.body
                horizontalAlignment: TextInput.AlignHCenter
                verticalAlignment: TextInput.AlignVCenter
                validator: IntValidator { bottom: 1; top: 60 }
                selectByMouse: true
                text: root.hostWidget ? String(root.hostWidget.breakDuration) : "5"

                onTextChanged: {
                  var n = parseInt(text, 10)
                  if (!isNaN(n) && n > 0 && root.hostWidget) {
                    root.hostWidget.breakDuration = n
                  }
                }
                onAccepted: focus = false
              }
            }

            Text {
              text: "min"
              color: Color.popups.text
              opacity: 0.5
              font.pixelSize: Style.font.caption
            }
          }

          RowLayout {
            Layout.fillWidth: true
            spacing: Style.space(8)

            Text {
              text: "Não perturbe durante a sessão"
              color: Color.popups.text
              opacity: 0.85
              font.pixelSize: Style.font.body
              Layout.fillWidth: true
              wrapMode: Text.WordWrap
            }

            Rectangle {
              width: 36
              height: 18
              radius: 9
              color: "transparent"
              border.color: Color.popups.border
              border.width: 1

              Rectangle {
                width: 12
                height: 12
                radius: 6
                color: (root.hostWidget && root.hostWidget.dndEnabled) ? Color.popups.text : Color.popups.border
                y: 2
                x: (root.hostWidget && root.hostWidget.dndEnabled) ? parent.width - width - 2 : 2
                Behavior on x { NumberAnimation { duration: 120 } }
              }

              MouseArea {
                anchors.fill: parent
                onClicked: if (root.hostWidget) root.hostWidget.dndEnabled = !root.hostWidget.dndEnabled
              }
            }
          }

          Rectangle {
            Layout.fillWidth: true
            Layout.preferredHeight: 32
            Layout.topMargin: Style.space(4)
            color: "transparent"
            border.color: Color.popups.text
            border.width: 1

            Text {
              anchors.centerIn: parent
              text: "Iniciar"
              color: Color.popups.text
              font.pixelSize: Style.font.body
              font.bold: true
            }

            MouseArea {
              anchors.fill: parent
              onClicked: if (root.hostWidget) root.hostWidget.startSession()
            }
          }
        }

        ColumnLayout {
          id: runningContent
          anchors.fill: parent
          spacing: Style.space(12)
          visible: root.hostWidget && root.hostWidget.screen === "running"

          Text {
            Layout.alignment: Qt.AlignHCenter
            text: root.hostWidget && root.hostWidget.isWorkMode ? "Modo Foco" : "Pausa curta"
            color: Color.popups.text
            opacity: 0.7
            font.pixelSize: Style.font.body
          }

          Item {
            Layout.alignment: Qt.AlignHCenter
            Layout.preferredWidth: 110
            Layout.preferredHeight: 110

            Canvas {
              id: ring
              anchors.fill: parent

              property real progress: {
                if (!root.hostWidget) return 0
                var total = root.hostWidget.isWorkMode
                            ? root.hostWidget.selectedDuration * 60
                            : root.hostWidget.breakDuration * 60
                return total > 0 ? 1 - (root.hostWidget.timeRemaining / total) : 0
              }

              onProgressChanged: requestPaint()
              Connections {
                target: root.hostWidget
                function onTimeRemainingChanged() { ring.requestPaint() }
              }

              onPaint: {
                var ctx = getContext("2d")
                ctx.reset()
                var cx = width / 2, cy = height / 2
                var radius = Math.min(width, height) / 2 - 5
                var startAngle = -Math.PI / 2

                ctx.beginPath()
                ctx.lineWidth = 3
                ctx.strokeStyle = Color.popups.border
                ctx.arc(cx, cy, radius, 0, Math.PI * 2)
                ctx.stroke()

                ctx.beginPath()
                ctx.lineWidth = 3
                ctx.lineCap = "round"
                ctx.strokeStyle = Color.accent
                ctx.arc(cx, cy, radius, startAngle, startAngle + progress * Math.PI * 2)
                ctx.stroke()
              }
            }

            Text {
              anchors.centerIn: parent
              text: root.hostWidget ? root.hostWidget.formatTime(root.hostWidget.timeRemaining) : "00:00"
              color: Color.popups.text
              font.pixelSize: Style.font.title
              font.bold: true
            }
          }

          Rectangle {
            Layout.alignment: Qt.AlignHCenter
            width: 30
            height: 30
            radius: 15
            color: "transparent"
            border.color: Color.popups.text
            border.width: 1

            Text {
              anchors.centerIn: parent
              text: root.hostWidget && root.hostWidget.isRunning ? "⏸" : "▶"
              color: Color.popups.text
              font.pixelSize: Style.font.caption
            }

            MouseArea {
              anchors.fill: parent
              onClicked: if (root.hostWidget) root.hostWidget.isRunning = !root.hostWidget.isRunning
            }
          }

          Text {
            Layout.alignment: Qt.AlignHCenter
            text: "Encerrar sessão"
            color: Color.popups.text
            opacity: 0.5
            font.pixelSize: Style.font.caption

            MouseArea {
              anchors.fill: parent
              onClicked: if (root.hostWidget) root.hostWidget.endSession()
            }
          }
        }
      }
    }
  }
}
