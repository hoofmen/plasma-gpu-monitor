import QtQuick
import QtQuick.Layouts
import org.kde.plasma.plasmoid
import org.kde.plasma.components as PlasmaComponents
import org.kde.kirigami as Kirigami
import org.kde.ksysguard.sensors as Sensors

PlasmoidItem {
    id: root

    preferredRepresentation: fullRepresentation

    fullRepresentation: Item {
        Layout.preferredWidth: Kirigami.Units.gridUnit * 10
        Layout.preferredHeight: Kirigami.Units.gridUnit * 5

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

        ColumnLayout {
            anchors.centerIn: parent
            
            PlasmaComponents.Label {
                Layout.alignment:  Qt.AlignHCenter
                text: usageSensor.formattedValue || "-"
            }

            PlasmaComponents.Label {
                Layout.alignment:  Qt.AlignHCenter
                text: usedVramSensor.formattedValue || "-"
            }
        }

        
    }
}