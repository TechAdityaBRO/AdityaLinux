#include "desktopwindow.h"

#include <QApplication>
#include <QFont>

int main(int argc, char *argv[])
{
    QApplication app(argc, argv);
    QCoreApplication::setApplicationName("Aditya Desktop");
    QCoreApplication::setOrganizationName("Aditya Linux");

    QFont font("Noto Sans");
    font.setStyleHint(QFont::SansSerif);
    app.setFont(font);

    DesktopWindow desktop;
    desktop.show();
    return app.exec();
}
