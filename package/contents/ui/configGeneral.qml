// SPDX-FileCopyrightText: 2026 Osman H. Romero
// SPDX-License-Identifier: GPL-2.0-or-later

import QtQuick
import QtQuick.Controls as QQC2
import org.kde.kirigami as Kirigami
import org.kde.kcmutils as KCM
import org.kde.ksysguard.sensors as Sensors

KCM.SimpleKCM {
    id: page

    property int cfg_gpuIndex
    property int cfg_gpuIndexDefault

    // One probe per possible GPU; only the ones that exist become Ready.
    Instantiator {
        id: probes
        model: 8
        delegate: Sensors.Sensor {
            required property int index
            sensorId: "gpu/gpu" + index + "/name"
        }
    }

    readonly property var gpus: {
        const found = []
        for (let i = 0; i < probes.count; i++) {
            const probe = probes.objectAt(i) as Sensors.Sensor
            if (probe && probe.status === Sensors.Sensor.Ready) {
                found.push({ value: i, text: probe.formattedValue })
            }
        }
        return found
    }

    Kirigami.FormLayout {
        QQC2.ComboBox {
            id: gpuCombo
            Kirigami.FormData.label: i18n("GPU:") // qmllint disable unqualified
            model: page.gpus
            textRole: "text"
            valueRole: "value"
            enabled: count > 0
            displayText: count > 0 ? currentText : i18n("No GPU detected") // qmllint disable unqualified
            currentIndex: page.gpus.findIndex(gpu => gpu.value === page.cfg_gpuIndex)
            onActivated: page.cfg_gpuIndex = currentValue
        }
    }
}