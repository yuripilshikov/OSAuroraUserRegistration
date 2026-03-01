import QtQuick 2.0
import Sailfish.Silica 1.0

Page {
    //objectName: "mainPage"
    //allowedOrientations: Orientation.All

    property string login: ""
    property string phone: ""



    SilicaFlickable {
        id: flickable
        anchors.fill: parent
        contentWidth: column.width; contentHeight: column.height

        Column {
            id: column
            width: flickable.width
            spacing: Theme.paddingLarge

            Icon {
                source: "image://theme/icon-m-contact?" + Theme.highlightColor
                width: Theme.iconSizeExtraLarge
                height: width
            }

            Label {
                anchors.left: parent.left
                anchors.leftMargin: Theme.horizontalPageMargin
                text: "Добро пожаловать, " + login + "!"
            }

            Label {
                anchors.left: parent.left
                anchors.leftMargin: Theme.horizontalPageMargin
                text: "Телефон: " + phone

            }

            TextField {
                id: txtSurname
                label: "Введите фамилию"
                placeholderText: "фамилия"
                acceptableInput: text.length > 2
                EnterKey.enabled: !errorHighlight
                EnterKey.iconSource: "image://theme/icon-m-enter-next"
                EnterKey.onClicked: txtName.focus = true

                // ДЛЯ ОТЛАДКИ
                //text: "Фамилия"
            }

            TextField {
                id: txtName
                label: "Введите имя"
                placeholderText: "имя"
                acceptableInput: text.length > 2
                EnterKey.enabled: !errorHighlight
                EnterKey.iconSource: "image://theme/icon-m-enter-next"
                EnterKey.onClicked: txtPatronymic.focus = true

                // ДЛЯ ОТЛАДКИ
                //text: "Имя"
            }

            TextField {
                id: txtPatronymic
                label: "Введите отчество"
                placeholderText: "отчество"
                // не все его указывают, так что проверка отключена
                EnterKey.iconSource: "image://theme/icon-m-enter-next"
                EnterKey.onClicked: txtEmail.focus = true

                // ДЛЯ ОТЛАДКИ
                //text: "Отчество"
            }

            TextField {
                id: txtEmail
                label: "Введите электронную почту"
                placeholderText: "info@info.info"
                inputMethodHints: Qt.ImhEmailCharactersOnly
                EnterKey.enabled: !errorHighlight

                validator: RegExpValidator {
                    regExp: /^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$/
                }
                EnterKey.iconSource: "image://theme/icon-m-enter-next"
                EnterKey.onClicked: agreePersonalData.focus = true

                // ДЛЯ ОТЛАДКИ
                //text: "info@info.int"
            }

            IconTextSwitch {
                id: agreePersonalData
                icon.source: checked? "image://theme/icon-l-check" : "image://theme/icon-m-dismiss"
                text: checked? "Согласен" : "Не согласен"
                description: "Согласие на обработку\nперсональных данных"
            }

            IconTextSwitch {
                id: agreeMessages
                icon.source: checked? "image://theme/icon-l-check" : "image://theme/icon-m-dismiss"
                text: checked? "Согласен" : "Не согласен"
                description: "Согласие на рассылку"
            }

            ComboBox {
                id: comboDirection
                label: "Направление"

                menu: ContextMenu {
                    MenuItem { text: "Техническое" }
                    MenuItem { text: "Естественно-научное" }
                    MenuItem { text: "Гуманитарное" }
                    MenuItem { text: "Социально-экономическое" }
                    MenuItem { text: "Творческое" }
                }
            }

            ComboBox {
                id: comboGraduate
                label: "Образование"

                menu: ContextMenu {
                    MenuItem { text: "Общее" }
                    MenuItem { text: "Среднее профессиональное" }
                    MenuItem { text: "Высшее" }
                }
            }

            Label {
                anchors.left: parent.left
                anchors.leftMargin: Theme.horizontalPageMargin
                text: "Интересы"
                font.pixelSize: Theme.itemSizeSmall
            }

            ComboBox {
                id: comboLiterature
                label: "Предпочтения в литетатуре"

                menu: ContextMenu {
                    MenuItem { text: "Художественая" }
                    MenuItem { text: "Научно-популярная" }
                    MenuItem { text: "Научная" }
                }
            }

            ComboBox {
                id: comboMusic
                label: "Предпочтения в музыке"

                menu: ContextMenu {
                    MenuItem { text: "Оркестровая" }
                    MenuItem { text: "Lo-fi" }
                    MenuItem { text: "Саундтреки" }
                    MenuItem { text: "Предпочитаю подкасты" }
                }
            }

            ComboBox {
                id: comboPE
                label: "Физическая активность"

                menu: ContextMenu {
                    MenuItem { text: "Не моё" }
                    MenuItem { text: "Зарядка по утрам" }
                    MenuItem { text: "Спортзал" }
                    MenuItem { text: "Я мастер спорта!" }
                }
            }

            ValueButton {
                id: coffeePerDay
                property int count: 0                
                label: "☕"
                description: "Количество чашек кофе, выпиваемое в день?"
                value: count
                onClicked: {
                    coffeePerDay.count++                    
                }
            }

            TextArea {
                id: txtFavoriteBook
                label: "Любимая книга"
                placeholderText: "Физическая химия"
                wrapMode: TextEdit.WordWrap                
            }

            TextArea {
                id: txtFavoriteMovie
                label: "Любимый фильм"
                placeholderText: "Бриллиантовая рука"
                wrapMode: TextEdit.WordWrap
            }

            TextArea {
                id: txtAbout
                label: "О себе"
                placeholderText: "Пару слов о себе в произвольной форме"
                wrapMode: TextEdit.WordWrap

                // ДЛЯ ОТЛАДКИ
                //text: "Текстовая метка Screen brightness: отображается рядом со значением automatic. При нажатии на текстовой метке или значении появляется меню, описанное в свойстве menu. При этом выбранный пункт меню подсвечивается. При нажатии на пункт меню само меню закрывается, а значение свойства value будет заменено на выбранный пункт меню."
            }

            Button {

                width: parent.width
                text: "Посмотреть результат"

                onClicked: {
                    console.log(comboDirection.value)

                    //Возможно, этот момент переделаю
                    pageStack.push(Qt.resolvedUrl("ResultsPage.qml"), { "login": login
                                       , "phone": phone
                                       , "surname" : txtSurname.text
                                       , "name" : txtName.text
                                       , "patronymic": txtPatronymic.text
                                       , "email": txtEmail.text
                                       , "direction": comboDirection.value
                                       , "graduate": comboGraduate.value
                                       , "literature": comboLiterature.value
                                       , "music": comboMusic.value
                                       , "pe": comboPE.value
                                       , "coffee": coffeePerDay.count
                                       , "book": txtFavoriteBook.text
                                       , "movie": txtFavoriteMovie.text
                                       , "about": txtAbout.text
                                   })
                }
            }
        }
        VerticalScrollDecorator { }
    }
}
