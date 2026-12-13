pragma ComponentBehavior: Bound

import QtQuick
import QtQuick.Layouts
import Quickshell
import Caelestia.Config
import Caelestia.Services
import qs.components
import qs.components.controls
import qs.services
import qs.utils

// The session actions as a bar popout, so they open next to the power button (bottom left)
// instead of in the session drawer on the far right edge. Same commands as the drawer.
ColumnLayout {
    id: root

    spacing: Tokens.spacing.small

    function exec(command: list<string>): void {
        if (!SessionManager.exec(command))
            Quickshell.execDetached(command);
    }

    Action {
        text: qsTr("Shut down")
        icon: Config.session.icons.shutdown
        command: Config.session.commands.shutdown
        inactiveColour: Colours.palette.m3errorContainer
        inactiveOnColour: Colours.palette.m3onErrorContainer
    }

    Action {
        text: qsTr("Reboot")
        icon: Config.session.icons.reboot
        command: Config.session.commands.reboot
    }

    Action {
        text: qsTr("Reboot to Windows")
        visible: WindowsBoot.available
        icon: "desktop_windows"
        command: [`${Paths.home}/.local/bin/reboot-to-windows`]
    }

    Action {
        text: qsTr("Hibernate")
        icon: Config.session.icons.hibernate
        command: Config.session.commands.hibernate
    }

    Action {
        text: qsTr("Log out")
        icon: Config.session.icons.logout
        command: Config.session.commands.logout
    }

    component Action: IconTextButton {
        required property list<string> command

        Layout.fillWidth: true
        inactiveColour: Colours.tPalette.m3surfaceContainer
        inactiveOnColour: Colours.palette.m3onSurface
        verticalPadding: Tokens.padding.small
        onClicked: root.exec(command)
    }
}
