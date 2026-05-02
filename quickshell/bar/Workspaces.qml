import Quickshell.Hyprland
import QtQuick

Row {
	id: workspaces

	Repeater {
		model: Hyprland.workspaces

		Text {
			required property var modelData
			text: modelData.name || modelData.id
			color: modelData.focused ? "#ffffff" : "#808080"
			font.bold: modelData.focused
			font.pixelSize: 16
			leftPadding: 10
			rightPadding: 10

			MouseArea {
				anchors.fill: parent
				onClicked: modelData.activate()
			}
		}
	}
}
