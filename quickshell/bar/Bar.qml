import Quickshell
import QtQuick

Variants {
	model: Quickshell.screens

	PanelWindow {
		required property var modelData
		screen: modelData

		anchors {
			top: true
			left: true
			right: true
		}

		implicitHeight: 40
		color: "#B2000000"

		Workspaces {
			anchors.left: parent.left
			anchors.verticalCenter: parent.verticalCenter
			anchors.leftMargin: 5
		}

		Clock {
			anchors.centerIn: parent
		}

		Row {
			anchors.right: parent.right
			anchors.verticalCenter: parent.verticalCenter
			anchors.rightMargin: 10
			spacing: 15 

			// System {}
			// Pulseaudio {}
			// Bluetooth {}
			Battery {}
		}
	}
}
