#!/bin/bash

# NOTE
# Resuming from screen lock is different thatn resuming from Suspend
# Lock/unlock trigger lives on org.kde.kglobalaccel.Component,member=globalShortcutReleased
# The other trigger for resuming from suspension lives in PowerManagement
dbus-monitor --session \
    "type='signal',interface='org.kde.kglobalaccel.Component',member='globalShortcutReleased'" \
    "type='signal',interface='org.kde.Solid.PowerManagement.Actions.SuspendSession',member='resumingFromSuspend'" | \
while read -r line; do
    if echo "$line" | grep -q "Lock Session"; then
        /home/cedar/bin/set-razer-dpi.sh "Session Unlock"
    else
        # Ultimately assuming here that if we're not pinging the Unlock signal
        # then we're resuming from Suspend
        /home/cedar/bin/set-razer-dpi.sh "Resume from Suspend"
    fi
done
