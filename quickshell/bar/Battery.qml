import Quickshell.Io
import QtQuick

Text {
	id: battery
	color: "#ffffff"
	font.pixelSize: 16

	property int percentage: 0
	property bool charging: false

	text: percentage + "% " + (charging ? "󱐋" : "󰁹")

	Process {
		id: batCapacity
		command: ["bash", "-c", "cat /sys/class/power_supply/BAT0/capacity"]
		running: true

		stdout: StdioCollector {
			onStreamFinished: battery.percentage = parseInt(this.text)
		}
	}

	Process {
		id: batStatus
		command: ["bash", "-c", "cat /sys/class/power_supply/BAT0/status"]
		running: true

		stdout: StdioCollector {
			onStreamFinished: battery.charging = (this.text.trim() === "Charging")
		}
	}

	Timer {
		interval: 5000
		running: true
		repeat: true
		onTriggered: {
			batCapacity.running = true
			batStatus.running = true
		}
	}
}