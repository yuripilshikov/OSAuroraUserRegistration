import QtQuick 2.0
import Sailfish.Silica 1.0

Dialog {
    id: errorMessageDialog

    DialogHeader {
        acceptText: "OK"
    }

    TextArea {
        anchors.centerIn: parent
        readOnly: true // чтобы никто не отредактировал
        wrapMode: TextEdit.WordWrap
        text: "Проверьте, пожалуйста, корректность ввода:\n\n* Телефон: должен начинаться с '+', далее 11 цифр.\n* Логин: должен содержать хотя бы 2 символа."
    }

    onAccepted: {
        pageStack.pop()
    }
}
