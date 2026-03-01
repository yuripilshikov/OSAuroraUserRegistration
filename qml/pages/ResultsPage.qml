import QtQuick 2.0
import Sailfish.Silica 1.0


Page {
    property string login: ""
    property string phone: ""
    property string surname: ""
    property string name: ""
    property string patronymic: ""
    property string email: ""
    property string direction: ""
    property string graduate: ""
    property string literature: ""
    property string music: ""
    property string pe: ""
    property string coffee: ""
    property string book: ""
    property string movie: ""
    property string about: ""

    SilicaFlickable {
        id: flickable
        anchors.fill: parent

        Text {
            textFormat: Text.RichText
            wrapMode: TextEdit.WordWrap
            anchors.centerIn: parent
            width: parent.width - 2 * Theme.horizontalPageMargin

            text: "<h1>Анкета</h1>Пользователь %3 %4 %5 (логин <b>%1</b>)<ul><li>Телефон: %2</li><li>e-mail: %6</li><li>Направление: %7</li><li>Образование: %8</li><li>Любимая книга: %13</li><li>Любимый фильм: %14</li><li>Литература: %9</li><li>Музыка: %10</li><li>Физкультура: %11</li><li>Кофе: %12 чашек в день </li></ul><br><br><b>О себе:</b> %15"
            .arg(login)
            .arg(phone)
            .arg(surname)
            .arg(name)
            .arg(patronymic) // 5
            .arg(email)
            .arg(direction)
            .arg(graduate)
            .arg(literature)
            .arg(music) // 10
            .arg(pe)
            .arg(coffee)
            .arg(book)
            .arg(movie)
            .arg(about) // 15
        }
    }
}
