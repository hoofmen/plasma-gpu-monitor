// SPDX-FileCopyrightText: 2026 Osman H. Romero
// SPDX-License-Identifier: GPL-2.0-or-later

import QtQuick
import QtQuick.Layouts
import org.kde.kirigami as Kirigami

Rectangle {
    id: bar

    property real fraction: 0
    property color barColor: Kirigami.Theme.highlightColor

    Layout.fillWidth: true
    implicitHeight: Kirigami.Units.smallSpacing * 2
    radius: height / 2
    color: Kirigami.ColorUtils.linearInterpolation(Kirigami.Theme.backgroundColor, Kirigami.Theme.textColor, 0.15)

    Rectangle {
        objectName: "fill"
        width: parent.width * Math.max(0, Math.min(1, bar.fraction))
        height: parent.height
        radius: parent.radius
        color: bar.barColor
    }
}
