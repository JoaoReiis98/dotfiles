import Quickshell.Io
import QtQuick

Text {
	id: pulseaudio
	color: "#ffffff"
	font.pixelSize: 16

	property bool muted: false

	text: muted ? "󰕿" : "󰕾"

	Process {
		id: paProc
		command: ["bash", "-c", "pactl get-sink-mute @DEFAULT_SINK@ 2>/dev/null | grep -q 'yes' && echo muted || echo on"]
		running: true

		stdout: StdioCollector {
			onStreamFinished: pulseaudio.muted = (this.text.trim() === "muted")
		}
	}

	Timer {
		interval: 3000
		running: true
		repeat: true
		onTriggered: paProc.running = true
	}

	MouseArea {
		anchors.fill: parent
		hoverEnabled: true
		cursorShape: Qt.PointingHandCursor
		onClicked: paLauncher.running = true
	}

	Process {
		id: paLauncher
		running: false
		command: ["bash", "-c", "ghostty --confirm-close-surface=false --class=ghostty.wiremix -e wiremix"]
	}
}
