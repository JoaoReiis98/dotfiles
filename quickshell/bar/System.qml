import Quickshell.Io
import QtQuick

Text {
	id: system
	color: "#ffffff"
	font.pixelSize: 16

	text: "󰍛"

	MouseArea {
		anchors.fill: parent
		hoverEnabled: true
		cursorShape: Qt.PointingHandCursor
		onClicked: sysLauncher.running = true
	}

	Process {
		id: sysLauncher
		running: false
		command: ["bash", "-c", "ghostty --confirm-close-surface=false --class=ghostty.btop -e btop"]
	}
}
