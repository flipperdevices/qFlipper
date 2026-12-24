import QtQuick 2.15
import QtQuick.Window 2.15

import QFlipper 1.0

import "components"

Window {
    id: root
    visible: true

    readonly property bool phoneMode: App.phoneMode

    flags: root.phoneMode ? Qt.Window :
                            Qt.Window | Qt.FramelessWindowHint | Qt.NoDropShadowWindowHint
    title: Qt.application.displayName

    width: root.phoneMode ? Screen.desktopAvailableWidth :
                            mainWindow.baseWidth + mainWindow.shadowSize * 2
    height: root.phoneMode ? Screen.desktopAvailableHeight :
                             mainWindow.baseHeight + mainWindow.shadowSize * 2

    // QWINDOWSIZE_MAX: leave min/max unconstrained in phone mode
    minimumWidth: root.phoneMode ? 0 : mainWindow.baseWidth + mainWindow.shadowSize * 2
    minimumHeight: root.phoneMode ? 0 : mainWindow.baseHeight + mainWindow.shadowSize * 2

    maximumWidth: root.phoneMode ? 16777215 : minimumWidth
    maximumHeight: root.phoneMode ? 16777215 : minimumHeight

    color: root.phoneMode ? "black" : "transparent"

    MainWindow {
        id: mainWindow

        onExpandStarted: {
            if(root.phoneMode) {
                return;
            }

            root.maximumHeight = baseHeight + logHeight + shadowSize * 2;
            root.height = root.maximumHeight;
        }

        onExpandFinished: {
            if(root.phoneMode) {
                return;
            }

            root.minimumHeight = root.maximumHeight;
        }

        onCollapseStarted: {
            if(root.phoneMode) {
                return;
            }

            root.minimumHeight = baseHeight + shadowSize * 2;
        }

        onCollapseFinished: {
            if(root.phoneMode) {
                return;
            }

            root.height = root.minimumHeight;
            root.maximumHeight = root.minimumHeight;
        }

        onResizeStarted: {
            if(root.phoneMode) {
                return;
            }

            root.maximumHeight = root.Screen.height - root.y;
            root.height = root.maximumHeight;
        }

        onResizeFinished: {
            if(root.phoneMode) {
                return;
            }

            root.height = mainWindow.height + mainWindow.shadowSize * 2;
            root.maximumHeight = root.height;
            root.minimumHeight = root.height;
        }
    }

    Component.onCompleted: {
        App.messageReceived.connect(root.alert);
        mainWindow.controls.minimizeRequested.connect(root.showMinimized);
        mainWindow.controls.closeRequested.connect(Qt.quit);
    }
}
