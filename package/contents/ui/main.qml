// SPDX-FileCopyrightText: 2026 Osman H. Romero
// SPDX-License-Identifier: GPL-2.0-or-later

pragma ComponentBehavior: Bound
import QtQuick
import QtQuick.Layouts
import org.kde.plasma.plasmoid
import org.kde.kirigami as Kirigami
import org.kde.ksysguard.sensors as Sensors
import org.kde.plasma.core as PlasmaCore

PlasmoidItem {
    id: root
    readonly property string gpu: "gpu/gpu" + Plasmoid.configuration.gpuIndex // qmllint disable missing-property
    readonly property color vramColor: Qt.hsla((Kirigami.Theme.highlightColor.hslHue + 0.5) % 1, Kirigami.Theme.highlightColor.hslSaturation, Kirigami.Theme.highlightColor.hslLightness, 1)
    preferredRepresentation: Plasmoid.formFactor === PlasmaCore.Types.Planar ? fullRepresentation : compactRepresentation

    Sensors.Sensor {
        id: usageSensor
        sensorId: root.gpu + "/usage"
        updateRateLimit: 1000
    }

    Sensors.Sensor {
        id: usedPercentSensor
        sensorId: root.gpu + "/usedPercent"
        updateRateLimit: 1000
    }

    Sensors.Sensor {
        id: usedVramSensor
        sensorId: root.gpu + "/usedVram"
        updateRateLimit: 1000
    }

    Sensors.Sensor {
        id: totalVramSensor
        sensorId: root.gpu + "/totalVram"
        updateRateLimit: 1000
    }

    Sensors.Sensor {
        id: temperatureSensor
        sensorId: root.gpu + "/temperature"
        updateRateLimit: 1000
    }

    // GPUs publish power as "power1", "power" or both. Prefer "power1": on
    // some AMD cards "power" also exists but always reads 0 W.
    Sensors.Sensor {
        id: power1Sensor
        sensorId: root.gpu + "/power1"
        updateRateLimit: 1000
    }

    Sensors.Sensor {
        id: powerSensor
        sensorId: root.gpu + "/power"
        updateRateLimit: 1000
    }

    fullRepresentation: Item {
        Layout.preferredWidth: Kirigami.Units.gridUnit * 12
        Layout.preferredHeight: content.implicitHeight + Kirigami.Units.largeSpacing * 2
        Layout.minimumWidth: Kirigami.Units.gridUnit * 10
        Layout.minimumHeight: content.implicitHeight + Kirigami.Units.largeSpacing * 2

        ColumnLayout {
            id: content
            anchors.top: parent.top
            anchors.left: parent.left
            anchors.right: parent.right
            anchors.margins: Kirigami.Units.largeSpacing
            spacing: Kirigami.Units.smallSpacing

            Kirigami.Heading {
                Layout.fillWidth: true
                level: 3
                horizontalAlignment: Text.AlignHCenter
                text: i18n("GPU") // qmllint disable unqualified
            }

            RowLayout {
                Layout.alignment: Qt.AlignHCenter
                Layout.bottomMargin: Kirigami.Units.smallSpacing
                spacing: Kirigami.Units.largeSpacing * 2

                RingGauge {
                    label: i18n("Usage") // qmllint disable unqualified
                    value: usageSensor.value
                }
                RingGauge {
                    label: i18n("VRAM") // qmllint disable unqualified
                    value: usedPercentSensor.value
                    ringColor: root.vramColor
                }
            }

            SensorRow {
                label: i18n("VRAM") // qmllint disable unqualified
                value: totalVramSensor.value > 0 ? usedVramSensor.formattedValue + " / " + totalVramSensor.formattedValue : ""
            }
            SensorRow {
                label: i18n("Temperature") // qmllint disable unqualified
                value: temperatureSensor.formattedValue
            }
            SensorRow {
                label: i18n("Power") // qmllint disable unqualified
                value: power1Sensor.status === Sensors.Sensor.Ready ? power1Sensor.formattedValue : powerSensor.formattedValue
            }
        }
    }
}
