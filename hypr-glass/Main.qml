import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Layouts 1.15

Rectangle {
    id: root
    width: 1920
    height: 1080

    // =========================
    // BACKGROUND
    // =========================
    Image {
        anchors.fill: parent
        source: "background.png"
        fillMode: Image.PreserveAspectCrop
    }

    Rectangle {
        anchors.fill: parent
        color: Qt.rgba(0, 0, 0, 0.45)
    }

    // neon glow blobs
    Rectangle {
        x: 200; y: 120
        width: 500; height: 500
        radius: 250
        color: "#b084cc22"
    }

    Rectangle {
        x: 900; y: 400
        width: 450; height: 450
        radius: 225
        color: "#f38ba822"
    }

    // =========================
    // LOGIN CARD
    // =========================
    Rectangle {
        id: card
        width: 420
        height: 420
        radius: 18
        anchors.centerIn: parent

        color: Qt.rgba(0.12, 0.12, 0.18, 0.85)
        border.color: "#b084cc55"
        border.width: 1

        ColumnLayout {
            anchors.fill: parent
            anchors.margins: 26
            spacing: 14

            // TITLE
            Text {
                text: "Welcome Back"
                color: "#f5e8d0"
                font.pixelSize: 26
                font.bold: true
                Layout.alignment: Qt.AlignHCenter
            }

            Text {
                text: "Sign in to continue"
                color: "#b084cc"
                font.pixelSize: 12
                Layout.alignment: Qt.AlignHCenter
            }

            // =========================
            // USERNAME (FIXED)
            // =========================
            TextField {
                id: username
                Layout.fillWidth: true
                height: 44

                placeholderText: "Username"
                color: "#ffffff"
                placeholderTextColor: "#888"

                background: Rectangle {
                    radius: 10
                    color: "#2a2a3a"
                    border.color: username.activeFocus ? "#b084cc" : "#444"
                }

                onAccepted: password.focus = true
            }

            // =========================
            // PASSWORD
            // =========================
            TextField {
                id: password
                Layout.fillWidth: true
                height: 44

                placeholderText: "Password"
                echoMode: TextInput.Password

                color: "#ffffff"
                placeholderTextColor: "#888"

                background: Rectangle {
                    radius: 10
                    color: "#2a2a3a"
                    border.color: password.activeFocus ? "#b084cc" : "#444"
                }

                Keys.onReturnPressed: doLogin()
            }

            // =========================
            // SESSION (FIXED - lastIndex ile)
            // =========================
            ComboBox {
                id: sessionCombo
                Layout.fillWidth: true
                height: 44

                model: sessionModel
                textRole: "name"

                // lastIndex son kullanılan session'ı otomatik seçer
                currentIndex: sessionModel.lastIndex >= 0 ? sessionModel.lastIndex : 0

                background: Rectangle {
                    radius: 10
                    color: "#2a2a3a"
                    border.color: sessionCombo.activeFocus ? "#b084cc" : "#444"
                }

                contentItem: Text {
                    text: sessionCombo.displayText
                    color: "#f5e8d0"
                    verticalAlignment: Text.AlignVCenter
                    leftPadding: 10
                }
            }

            // =========================
            // LOGIN BUTTON
            // =========================
            Rectangle {
                Layout.fillWidth: true
                height: 44
                radius: 10
                color: loginArea.pressed ? "#7a5aa0"
                      : loginArea.containsMouse ? "#9a6cbd"
                      : "#b084cc"

                Behavior on color {
                    ColorAnimation { duration: 150 }
                }

                Text {
                    anchors.centerIn: parent
                    text: "LOGIN"
                    color: "#0b0f1a"
                    font.bold: true
                }

                MouseArea {
                    id: loginArea
                    anchors.fill: parent
                    hoverEnabled: true
                    onClicked: doLogin()
                }
            }

            // =========================
            // ERROR
            // =========================
            Text {
                id: errorMsg
                Layout.fillWidth: true
                horizontalAlignment: Text.AlignHCenter
                color: "#f38ba8"
                font.pixelSize: 12
            }
        }
    }

    // =========================
    // POWER BUTTONS
    // =========================
    Row {
        anchors.bottom: parent.bottom
        anchors.right: parent.right
        anchors.margins: 30
        spacing: 10

        Rectangle {
            width: 44; height: 44; radius: 22
            color: rebootMouse.containsMouse ? "#ffffff22" : "#ffffff10"
            border.color: "#b084cc"

            Text {
                anchors.centerIn: parent
                text: "↺"
                color: "white"
                font.pixelSize: 20
            }

            MouseArea {
                id: rebootMouse
                anchors.fill: parent
                hoverEnabled: true
                onClicked: typeof sddm !== "undefined" && sddm.reboot()
            }
        }

        Rectangle {
            width: 44; height: 44; radius: 22
            color: shutdownMouse.containsMouse ? "#ff000022" : "#ffffff10"
            border.color: "#ff6b6b"

            Text {
                anchors.centerIn: parent
                text: "⏻"
                color: "white"
                font.pixelSize: 18
            }

            MouseArea {
                id: shutdownMouse
                anchors.fill: parent
                hoverEnabled: true
                onClicked: typeof sddm !== "undefined" && sddm.powerOff()
            }
        }
    }

    // =========================
    // LOGIN FUNCTION (FIXED)
    // =========================
    function doLogin() {
        if (username.text === "" || password.text === "") {
            errorMsg.text = "Please fill all fields"
            return
        }

        errorMsg.text = ""

        if (typeof sddm !== "undefined") {
            sddm.login(username.text, password.text, sessionCombo.currentIndex)
        }
    }

    // =========================
    // AUTO USER FIX (FIXED)
    // =========================
    Component.onCompleted: {
        // Önce lastUser dene, yoksa userModel'den ilk kullanıcıyı al
        if (typeof userModel !== "undefined") {
            var last = userModel.lastUser
            if (last && last !== "") {
                username.text = last
            } else if (userModel.count > 0) {
                username.text = userModel.data(userModel.index(0, 0), Qt.UserRole)
            }
        }

        // Session lastIndex'e göre seç
        if (typeof sessionModel !== "undefined" && sessionModel.lastIndex >= 0) {
            sessionCombo.currentIndex = sessionModel.lastIndex
        }

        password.focus = true
    }
}
