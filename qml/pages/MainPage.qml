import QtQuick 2.0
import Sailfish.Silica 1.0

Page {
    objectName: "mainPage"
    allowedOrientations: Orientation.All

    PageHeader {
        objectName: "pageHeader"
        title: qsTr("UserLogin")        
    }

    Column {
        spacing: Theme.paddingLarge
        width: parent.width - 2 * Theme.horizontalPageMargin

        Icon {
            source: "image://theme/icon-m-contact?" + Theme.highlightColor
            width: Theme.iconSizeExtraLarge
            height: width
        }

        anchors.centerIn: parent

        // Row {
        //     Icon {
        //         id: icoPhone
        //         source: "image://theme/icon-m-answer?" + Theme.highlightColor
        //         //width: Theme.iconSizeMedium
        //     }
            TextField {
                id: txtPhone
                label: "Input phone"
                placeholderText: "+71233213221"

                //property var regExp: new RegExp(/^\+[0-9]{11}$/)
                //acceptableInput: regExp.test(text)

                validator: RegExpValidator {
                    regExp: /^\+[0-9]{11}$/
                }

                inputMethodHints: Qt.ImhFormattedNumbersOnly
                EnterKey.enabled: !errorHighlight
                EnterKey.iconSource: "image://theme/icon-m-enter-next"
                EnterKey.onClicked: txtLogin.focus = true

                // ДЛЯ ОТЛАДКИ
                text: "+79523890885"
            }
        //}

        // Row {
        //     Icon {
        //         id: icoLogin
        //         source: "image://theme/icon-m-contact?" + Theme.highlightColor
        //         //width: Theme.iconSizeMedium
        //     }
            TextField {
                id: txtLogin
                label: "Input login"
                placeholderText: "Login"
                inputMethodHints: Qt.ImhNoPredictiveText
                EnterKey.enabled: !errorHighlight

                validator: RegExpValidator {
                    regExp: /^[a-zA-Z0-9]+$/
                }

                EnterKey.onClicked: {
                    // переход на страницу логина
                    if(txtPhone.text.length > 0 && txtLogin.text.length > 0 && !txtPhone.errorHighlight && !txtLogin.errorHighlight){
                        pageStack.push(Qt.resolvedUrl("AccountPage.qml"), { "login": txtLogin.text, "phone": txtPhone.text })
                    }
                    else {
                        pageStack.push(Qt.resolvedUrl("ErrorMessageDialog.qml"))
                    }
                }

                // ДЛЯ ОТЛАДКИ
                text: "Yuri"
            }
        //}
    }
}
