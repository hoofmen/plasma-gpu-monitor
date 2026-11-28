import QtQuick
import QtQuick.Layouts
import org.kde.plasma.plasmoid
import org.kde.plasma.components as PlasmaComponents
import org.kde.kirigami as Kirigami
import org.kde.ksysguard.sensors as Sensors
import org.kde.plasma.core as PlasmaCore

PlasmoidItem {
    id: root

    preferredRepresentation: Plasmoid.formFactor === PlasmaCore.Types.Planar
        ? fullRepresentation
        : compactRepresentation

    fullRepresentation: Item {
        Layout.preferredWidth: Kirigami.Units.gridUnit * 12
        Layout.preferredHeight: content.implicitHeight + Kirigami.Units.largeSpacing * 2
        Layout.minimumWidth: Kirigami.Units.gridUnit * 10
        Layout.minimumHeight: content.implicitHeight + Kirigami.Units.largeSpacing * 2

        Sensors.Sensor {
            id: usageSensor
            sensorId: "gpu/gpu0/usage"
            updateRateLimit: 1000 
        }

        Sensors.Sensor {
            id: usedVramSensor
            sensorId: "gpu/gpu0/usedVram"
            updateRateLimit: 1000 
        }

        Sensors.Sensor {
            id: totalVramSensor
            sensorId: "gpu/gpu0/totalVram"
        }

        ColumnLayout {
            id: content
            anchors.fill: parent
            anchors.margins: Kirigami.Units.largeSpacing
            spacing: Kirigami.Units.smallSpacing

            Kirigami.Heading {
                Layout.fillWidth: true
                level:3
                horizontalAlignment: Text.AlignHCenter
                text: "GPU Usage"
            }

            RowLayout {
                Layout.fillWidth: true
                PlasmaComponents.Label { text: "Total Usage"; Layout.fillWidth: true }
                PlasmaComponents.Label { text: usageSensor.formattedValue || "-" }
            }

            RowLayout {
                Layout.fillWidth: true
                PlasmaComponents.Label { text: "VRAM Usage"; Layout.fillWidth: true }
                PlasmaComponents.Label { text: usedVramSensor.formattedValue || "-" }
            }

            RowLayout {
                Layout.fillWidth: true
                PlasmaComponents.Label { text: "VRAM Total"; Layout.fillWidth: true }
                PlasmaComponents.Label { text: totalVramSensor.formattedValue || "-" }
            }
        }        
    }
}