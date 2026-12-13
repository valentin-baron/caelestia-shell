pragma Singleton

import Quickshell
import Quickshell.Io

// Whether the firmware lists a Windows Boot Manager entry, so the "Reboot to Windows" buttons only
// exist where there is something to reboot into (the laptop has none). Checked once per shell start;
// the entry only changes across reboots/reinstalls.
Singleton {
    id: root

    property bool available

    Process {
        running: true
        command: ["efibootmgr"]
        stdout: StdioCollector {
            onStreamFinished: root.available = /^Boot[0-9A-Fa-f]{4}\*?\s+Windows Boot Manager\t/m.test(text)
        }
    }
}
