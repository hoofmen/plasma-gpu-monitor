// SPDX-FileCopyrightText: 2026 Osman H. Romero
// SPDX-License-Identifier: GPL-2.0-or-later

import QtQuick
import QtQuick.Layouts
import org.kde.plasma.components as PlasmaComponents
import org.kde.kirigami as Kirigami
import org.kde.quickcharts as Charts

ColumnLayout {
    id: gauge

    property string label
    property var value // percentage 0-100, undefined until the first reading
    property color ringColor: Kirigami.Theme.highlightColor

    spacing: Kirigami.Units.smallSpacing

    Item {
        Layout.alignment: Qt.AlignHCenter
        Layout.preferredWidth: Kirigami.Units.gridUnit * 4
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
            thickness: Kirigami.Units.gridUnit * 0.4
            smoothEnds: true
            backgroundColor: Kirigami.ColorUtils.linearInterpolation(Kirigami.Theme.backgroundColor, Kirigami.Theme.textColor, 0.15)

            valueSources: Charts.SingleValueSource {
                value: gauge.value ?? 0
            }
            colorSource: Charts.SingleValueSource {
                value: gauge.ringColor
            }
        }

        PlasmaComponents.Label {
            objectName: "percentLabel"
            anchors.centerIn: parent
            text: gauge.value === undefined ? "-" : Math.round(gauge.value) + "%"
        }
    }

    PlasmaComponents.Label {
        Layout.alignment: Qt.AlignHCenter
        text: gauge.label
    }
}
