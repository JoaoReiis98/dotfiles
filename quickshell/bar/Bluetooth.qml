import Quickshell.Io
import QtQuick

Text {
	id: bluetooth
	color: "#ffffff"
	font.pixelSize: 16

	property string state: "disabled"

	text: state === "connected" ? "" : state === "enabled" ? "" : "󰂲"

	Process {
		id: btProc
		command: ["bash", "-c", "powered=$(bluetoothctl show | grep 'Powered: yes'); connected=$(bluetoothctl devices Connected | head -1); if [ -n \"$connected\" ]; then echo connected; elif [ -n \"$powered\" ]; then echo enabled; else echo disabled; fi"]
		running: true

		stdout: StdioCollector {
			onStreamFinished: bluetooth.state = this.text.trim()
		}
	}

	Timer {
		interval: 5000
		running: true
		repeat: true
		onTriggered: btProc.running = true
	}

	MouseArea {
		anchors.fill: parent
		hoverEnabled: true
		cursorShape: Qt.PointingHandCursor
		onClicked: btLauncher.running = true
	}

	Process {
		id: btLauncher
		running: false
		command: ["bash", "-c", "ghostty -e bluetui >/dev/null 2>&1 &"]
	}
}