// SPDX-FileCopyrightText: 2026 Osman H. Romero
// SPDX-License-Identifier: GPL-2.0-or-later

import QtQuick
import QtTest
import "../package/contents/ui"

TestCase {
    name: "Components"
    width: 200
    height: 100
    visible: true
    when: windowShown

    Component {
        id: gaugeComponent
        RingGauge {}
    }
    Component {
        id: rowComponent
        SensorRow {
            width: 200
        }
    }

    function test_gauge_percent_text_data() {
        return [
            { tag: "no reading yet", value: undefined, expected: "-" },
            { tag: "zero is a reading", value: 0, expected: "0%" },
            { tag: "rounds down", value: 5.14, expected: "5%" },
            { tag: "rounds up", value: 99.5, expected: "100%" },
        ];
    }
    function test_gauge_percent_text(data) {
        const gauge = createTemporaryObject(gaugeComponent, this, { value: data.value });
        compare(findChild(gauge, "percentLabel").text, data.expected);
    }

    function test_row_shows_value() {
        const row = createTemporaryObject(rowComponent, this, { value: "15.9 GiB" });
        compare(findChild(row, "valueLabel").text, "15.9 GiB");
    }

    function test_row_shows_dash_without_value() {
        const row = createTemporaryObject(rowComponent, this, { label: "VRAM" });
        compare(findChild(row, "valueLabel").text, "-");
    }
}
