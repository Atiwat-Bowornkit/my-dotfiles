import QtQuick
import qs.modules.lock
import qs.modules.lock.center

Rectangle {
    id: root

    required property var lock
    readonly property var pam: lock.pam
    readonly property bool busy: pam.passwd.active || pam.howdy.active

    radius: height / 2
    color: Glass.pill
    border.width: 1
    border.color: Glass.glassBorder

    focus: true
    onActiveFocusChanged: {
        if (!activeFocus)
            forceActiveFocus();
    }

    Keys.onPressed: event => {
        if (root.lock.unlocking)
            return;
        root.pam.handleKey(event);
    }

    // Shake on failed attempt, bump on typing
    Connections {
        function onBufferChanged(): void {
            if (root.pam.buffer)
                bump.restart();
        }

        function onStateChanged(): void {
            if (root.pam.state === Pam.Failed || root.pam.state === Pam.MaxTries)
                shake.restart();
        }

        target: root.pam
    }

    SequentialAnimation {
        id: shake

        loops: 2

        NumberAnimation {
            target: shift
            property: "x"
            to: -10
            duration: 50
        }
        NumberAnimation {
            target: shift
            property: "x"
            to: 10
            duration: 80
        }
        NumberAnimation {
            target: shift
            property: "x"
            to: 0
            duration: 50
        }
    }

    transform: Translate {
        id: shift
    }

    SequentialAnimation {
        id: bump

        NumberAnimation {
            target: root
            property: "scale"
            to: 1.03
            duration: 60
            easing.type: Easing.OutQuad
        }
        NumberAnimation {
            target: root
            property: "scale"
            to: 1
            duration: 180
            easing.type: Easing.OutBack
        }
    }

    MouseArea {
        anchors.fill: parent
        cursorShape: Qt.IBeamCursor
        onClicked: root.forceActiveFocus()
    }

    GlassText {
        anchors.left: parent.left
        anchors.leftMargin: 26
        anchors.right: button.left
        anchors.rightMargin: 12
        anchors.verticalCenter: parent.verticalCenter

        elide: Text.ElideLeft
        size: root.pam.buffer ? 20 : 15
        color: root.pam.buffer ? Glass.ink : Glass.inkSoft
        font.letterSpacing: root.pam.buffer ? 3 : 0
        text: {
            if (root.pam.buffer)
                return "•".repeat(root.pam.buffer.length);
            if (root.pam.passwd.active)
                return qsTr("Checking...");
            if (root.pam.howdy.active)
                return qsTr("Scanning face...");
            if (root.pam.state === Pam.MaxTries)
                return qsTr("Max tries reached");
            if (root.pam.fprint.active)
                return qsTr("Password or fingerprint...");
            return qsTr("Password...");
        }
    }

    Rectangle {
        id: button

        anchors.right: parent.right
        anchors.rightMargin: 4
        anchors.verticalCenter: parent.verticalCenter
        width: root.height - 8
        height: width
        radius: width / 2
        color: mouse.pressed ? Glass.softSlate : Glass.dark
        scale: mouse.containsMouse ? 1.06 : 1

        Behavior on scale {
            NumberAnimation {
                duration: 150
            }
        }

        GlassIcon {
            id: icon

            anchors.centerIn: parent
            color: "white"
            size: 22
            text: {
                if (root.busy)
                    return "progress_activity";
                if (root.pam.buffer)
                    return "arrow_forward";
                if (root.pam.fprint.active)
                    return "fingerprint";
                if (root.pam.howdy.canAttempt)
                    return "face";
                return "lock";
            }

            RotationAnimation on rotation {
                running: root.busy
                loops: Animation.Infinite
                from: 0
                to: 360
                duration: 900
                onRunningChanged: if (!running)
                    icon.rotation = 0
            }
        }

        MouseArea {
            id: mouse

            anchors.fill: parent
            hoverEnabled: true
            cursorShape: Qt.PointingHandCursor
            onClicked: {
                if (root.pam.buffer && !root.busy)
                    root.pam.passwd.start();
                root.forceActiveFocus();
            }
        }
    }

    // Reuse the stock message logic, render it in our own style
    StateMessage {
        id: stateMsg

        visible: false
        pam: root.pam
    }

    GlassText {
        anchors.top: parent.bottom
        anchors.topMargin: 8
        anchors.horizontalCenter: parent.horizontalCenter
        width: parent.width + 60
        horizontalAlignment: Text.AlignHCenter
        elide: Text.ElideRight
        text: stateMsg.msg || stateMsg.stateMsg.replace("\n", " · ")
        color: stateMsg.msg ? Glass.error : Glass.inkSoft
        size: 12
        weight: Font.Medium
        opacity: text ? 1 : 0

        Behavior on opacity {
            NumberAnimation {
                duration: 200
            }
        }
    }
}
