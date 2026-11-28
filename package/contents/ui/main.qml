import QtQuick
import QtQuick.Layouts
import org.kde.plasma.plasmoid
import org.kde.plasma.components as PlasmaComponents
import org.kde.kirigami as Kirigami
import org.kde.ksysguard.sensors as Sensors
import org.kde.plasma.core as PlasmaCore
import org.kde.quickcharts as Charts

PlasmoidItem {
    id: root
    preferredRepresentation: Plasmoid.formFactor === PlasmaCore.Types.Planar ? fullRepresentation : compactRepresentation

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
        updateRateLimit: 1000
    }

    fullRepresentation: Item {
        Layout.preferredWidth: Kirigami.Units.gridUnit * 12
        Layout.preferredHeight: content.implicitHeight + Kirigami.Units.largeSpacing * 2
        Layout.minimumWidth: Kirigami.Units.gridUnit * 10
        Layout.minimumHeight: content.implicitHeight + Kirigami.Units.largeSpacing * 2

        ColumnLayout {
            id: content
            anchors.fill: parent
            anchors.margins: Kirigami.Units.largeSpacing
            spacing: Kirigami.Units.smallSpacing

            Kirigami.Heading {
                Layout.fillWidth: true
                level: 3
                horizontalAlignment: Text.AlignHCenter
                text: "GPU Usage"
            }

            Item {
                Layout.alignment: Qt.AlignHCenter
                Layout.preferredWidth: Kirigami.Units.gridUnit * 6
                Layout.preferredHeight: Layout.preferredWidth

                Charts.PieChart {
                    anchors.fill: parent
                    fromAngle: -180
                    toAngle: 180
                    range {
                        from: 0
                        to: 100
                        automatic: false
                    }
                    thickness: Kirigami.Units.gridUnit * 0.5
                    smoothEnds: true
                    backgroundColor: Kirigami.ColorUtils.linearInterpolation(Kirigami.Theme.backgroundColor, Kirigami.Theme.textColor, 0.15)

                    valueSources: Charts.SingleValueSource {
                        value: usageSensor.value ?? 0
                    }
                    colorSource: Charts.SingleValueSource {
                        value: Kirigami.Theme.highlightColor
                    }
                }

                PlasmaComponents.Label {
                    anchors.centerIn: parent
                    text: usageSensor.formattedValue || "-"
                }
            }

            RowLayout {
                Layout.fillWidth: true
                PlasmaComponents.Label {
                    text: "Total Usage"
                    Layout.fillWidth: true
                }
                PlasmaComponents.Label {
                    text: usageSensor.formattedValue || "-"
                }
            }

            RowLayout {
                Layout.fillWidth: true
                PlasmaComponents.Label {
                    text: "VRAM Usage"
                    Layout.fillWidth: true
                }
                PlasmaComponents.Label {
                    text: usedVramSensor.formattedValue || "-"
                }
            }

            RowLayout {
                Layout.fillWidth: true
                PlasmaComponents.Label {
                    text: "VRAM Total"
                    Layout.fillWidth: true
                }
                PlasmaComponents.Label {
                    text: totalVramSensor.formattedValue || "-"
                }
            }
        }
    }
}
