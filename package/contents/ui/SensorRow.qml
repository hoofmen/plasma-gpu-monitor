// SPDX-FileCopyrightText: 2026 Osman H. Romero
// SPDX-License-Identifier: GPL-2.0-or-later

import QtQuick
import QtQuick.Layouts
import org.kde.plasma.components as PlasmaComponents
import org.kde.kirigami as Kirigami

RowLayout {
    id: row

    property string label
    property string value
    property color swatchColor: "transparent"

    Layout.fillWidth: true
    spacing: Kirigami.Units.smallSpacing

    Rectangle {
        objectName: "swatch"
        visible: row.swatchColor.a > 0
        Layout.preferredWidth: Kirigami.Units.smallSpacing
        Layout.fillHeight: true
        color: row.swatchColor
    }

    PlasmaComponents.Label {
        Layout.fillWidth: true
        text: row.label
        elide: Text.ElideRight
    }

    PlasmaComponents.Label {
        objectName: "valueLabel"
        text: row.value || "-"
    }
}
