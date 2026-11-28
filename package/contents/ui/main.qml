// SPDX-FileCopyrightText: 2026 Osman H. Romero
// SPDX-License-Identifier: GPL-2.0-or-later

pragma ComponentBehavior: Bound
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
    readonly property string gpu: "gpu/gpu" + Plasmoid.configuration.gpuIndex // qmllint disable missing-property
    readonly property color vramColor: Qt.hsla((Kirigami.Theme.highlightColor.hslHue + 0.5) % 1, Kirigami.Theme.highlightColor.hslSaturation, Kirigami.Theme.highlightColor.hslLightness, 1)
    preferredRepresentation: Plasmoid.formFactor === PlasmaCore.Types.Planar ? fullRepresentation : compactRepresentation

    Sensors.Sensor {
        id: usageSensor
        sensorId: root.gpu + "/usage"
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
                text: i18n("GPU") // qmllint disable unqualified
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

            SensorRow {
                label: i18n("Total Usage") // qmllint disable unqualified
                value: usageSensor.formattedValue
                swatchColor: Kirigami.Theme.highlightColor
            }
            UsageBar {
                Layout.topMargin: Kirigami.Units.largeSpacing
                fraction: totalVramSensor.value > 0 ? usedVramSensor.value / totalVramSensor.value : 0
                barColor: root.vramColor
            }
            SensorRow {
                label: i18n("VRAM Used") // qmllint disable unqualified
                value: usedVramSensor.formattedValue
                swatchColor: root.vramColor
            }
            SensorRow {
                label: i18n("VRAM Total") // qmllint disable unqualified
                value: totalVramSensor.formattedValue
            }
            Kirigami.Separator {
                Layout.fillWidth: true
                Layout.topMargin: Kirigami.Units.smallSpacing
            }
            SensorRow {
                label: i18n("Temperature") // qmllint disable unqualified
                value: temperatureSensor.formattedValue
            }
        }
    }
}
