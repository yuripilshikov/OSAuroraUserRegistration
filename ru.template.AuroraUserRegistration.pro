TARGET = ru.template.AuroraUserRegistration

CONFIG += \
    auroraapp

PKGCONFIG += \

SOURCES += \
    src/main.cpp \

HEADERS += \

DISTFILES += \
    qml/pages/AccountPage.qml \
    rpm/ru.template.AuroraUserRegistration.spec \

AURORAAPP_ICONS = 86x86 108x108 128x128 172x172

CONFIG += auroraapp_i18n

TRANSLATIONS += \
    translations/ru.template.AuroraUserRegistration.ts \
    translations/ru.template.AuroraUserRegistration-ru.ts \
