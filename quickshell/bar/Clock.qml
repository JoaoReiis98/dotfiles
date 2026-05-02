import Quickshell.Io
import QtQuick

Text {
	id: clock
	color: "#ffffff"
	font.pixelSize: 16

	Process {
		id: dateProc
		command: ["bash", "-c", "LC_TIME=C date '+%B %d, %H:%M'"]
		running: true

		stdout: StdioCollector {
			onStreamFinished: clock.text = this.text
		}
	}

	Timer {
		interval: 1000
		running: true
		repeat: true
		onTriggered: dateProc.running = true
	}
}