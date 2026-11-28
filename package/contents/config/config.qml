// SPDX-FileCopyrightText: 2026 Osman H. Romero
// SPDX-License-Identifier: GPL-2.0-or-later

import org.kde.plasma.configuration

ConfigModel {
    ConfigCategory {
        name: i18n("General") // qmllint disable unqualified
        icon: "configure"
        source: "configGeneral.qml"
    }
}