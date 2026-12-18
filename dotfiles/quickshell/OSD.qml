pragma ComponentBehavior: Bound

import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Io

Scope {
  id: root

  property string kind: "volume"
  property int level: 0
  property bool muted: false
  property bool active: false
  property bool windowVisible: false

  function reveal(): void {
    root.windowVisible = true;
    root.active = true;
    dismissTimer.restart();
    fadeTimer.stop();
  }

  function showVolume(value: int, isMuted: bool): void {
    root.kind = "volume";
    root.level = Math.max(0, Math.min(100, value));
    root.muted = isMuted;
    root.reveal();
  }

  function showBrightness(value: int): void {
    root.kind = "brightness";
    root.level = Math.max(0, Math.min(100, value));
    root.muted = false;
    root.reveal();
  }

  IpcHandler {
    target: "osd"

    function showVolume(value: int, isMuted: bool): void {
      root.showVolume(value, isMuted);
    }

    function showBrightness(value: int): void {
      root.showBrightness(value);
    }
  }

  Timer {
    id: dismissTimer
    interval: 1750
    repeat: false

    onTriggered: {
      root.active = false;
      fadeTimer.restart();
    }
  }

  Timer {
    id: fadeTimer
    interval: 190
    repeat: false

    onTriggered: root.windowVisible = false
  }

  Variants {
    model: Quickshell.screens

    delegate: PanelWindow {
      required property var modelData

      screen: modelData
      visible: root.windowVisible
      color: "transparent"
      aboveWindows: true
      exclusiveZone: 0
      implicitHeight: 104

      anchors {
        left: true
        right: true
        bottom: true
      }

      // The panel spans the width of the monitor to center the OSD.
      // Its input region is inverted so mouse clicks pass through it.
      mask: Region {
        item: fullWindowRegion
        intersection: Intersection.Xor
      }

      Item {
        id: fullWindowRegion
        anchors.fill: parent
      }

      Item {
        anchors.fill: parent

        Rectangle {
          id: card

          width: 304
          height: 72
          radius: 12
          color: "#f71e1e2e"
          border.width: 1
          border.color: "#45475a"

          x: (parent.width - width) / 2
          y: parent.height - height - (root.active ? 18 : 8)

          opacity: root.active ? 1 : 0

          Behavior on opacity {
            NumberAnimation {
              duration: 160
              easing.type: Easing.OutCubic
            }
          }

          Behavior on y {
            NumberAnimation {
              duration: 190
              easing.type: Easing.OutCubic
            }
          }

          RowLayout {
            anchors.fill: parent
            anchors.margins: 13
            spacing: 12

            Rectangle {
              Layout.preferredWidth: 40
              Layout.preferredHeight: 40
              radius: 10
              color: "#313244"

              Text {
                anchors.centerIn: parent
                color: "#cba6f7"
                font.family: "FiraMono Nerd Font Mono"
                font.pixelSize: 21
                text: root.kind === "brightness"
                  ? "󰃠"
                  : root.muted
                    ? "󰖁"
                    : root.level <= 30
                      ? "󰖀"
                      : "󰕾"
              }
            }

            ColumnLayout {
              Layout.fillWidth: true
              spacing: 7

              RowLayout {
                Layout.fillWidth: true
                spacing: 8

                Text {
                  Layout.fillWidth: true
                  color: "#a6adc8"
                  font.family: "sans-serif"
                  font.pixelSize: 11
                  font.weight: Font.Bold
                  font.letterSpacing: 0.6
                  text: root.kind === "brightness" ? "BRIGHTNESS" : "VOLUME"
                }

                Text {
                  color: "#cdd6f4"
                  font.family: "sans-serif"
                  font.pixelSize: 14
                  font.weight: Font.DemiBold
                  text: root.kind === "volume" && root.muted
                    ? "MUTED"
                    : `${root.level}%`
                }
              }

              Rectangle {
                id: track

                Layout.fillWidth: true
                Layout.preferredHeight: 6
                radius: 3
                color: "#313244"

                Rectangle {
                  height: parent.height
                  width: parent.width * (
                    root.kind === "volume" && root.muted
                      ? 0
                      : Math.min(root.level, 100) / 100
                  )
                  radius: parent.radius
                  color: "#cba6f7"

                  Behavior on width {
                    NumberAnimation {
                      duration: 130
                      easing.type: Easing.OutCubic
                    }
                  }
                }
              }
            }
          }
        }
      }
    }
  }
}
