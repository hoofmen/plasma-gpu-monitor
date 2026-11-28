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
        id: barComponent
        UsageBar {
            width: 200
        }
    }
    Component {
        id: rowComponent
        SensorRow {
            width: 200
        }
    }

    function test_bar_fill_follows_fraction() {
        const bar = createTemporaryObject(barComponent, this, {
            fraction: 0.25
        });
        compare(findChild(bar, "fill").width, 50);
    }

    function test_bar_fill_is_clamped_data() {
        return [
            {
                tag: "negative",
                fraction: -1,
                expected: 0
            },
            {
                tag: "over 100%",
                fraction: 2,
                expected: 200
            },
        ];
    }
    function test_bar_fill_is_clamped(data) {
        const bar = createTemporaryObject(barComponent, this, {
            fraction: data.fraction
        });
        compare(findChild(bar, "fill").width, data.expected);
    }

    function test_row_shows_dash_without_value() {
        const row = createTemporaryObject(rowComponent, this, {
            label: "VRAM"
        });
        compare(findChild(row, "valueLabel").text, "-");
    }

    function test_row_swatch_hidden_by_default() {
        const row = createTemporaryObject(rowComponent, this);
        verify(!findChild(row, "swatch").visible);
    }

    function test_row_swatch_shown_with_color() {
        const row = createTemporaryObject(rowComponent, this, {
            swatchColor: "red"
        });
        verify(findChild(row, "swatch").visible);
    }
}
