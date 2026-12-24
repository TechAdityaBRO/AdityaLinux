#pragma once
#include <QWidget>

class QFrame;
class QLabel;
class QPushButton;
class QKeyEvent;

class DesktopWindow final : public QWidget
{
public:
    explicit DesktopWindow(QWidget *parent = nullptr);

protected:
    void paintEvent(QPaintEvent *event) override;
    void keyPressEvent(QKeyEvent *event) override;

private:
    QLabel *clockLabel_ = nullptr;
    QLabel *dateLabel_ = nullptr;
    QLabel *headlineLabel_ = nullptr;
    QLabel *eyebrowLabel_ = nullptr;
    QPushButton *languageButton_ = nullptr;
    QFrame *launcherPanel_ = nullptr;
    QFrame *quickPanel_ = nullptr;
    bool sanskritMode_ = false;

    void updateClock();
    void toggleLauncher();
    void toggleQuickPanel();
    void applyLanguage();
    void showPrototypeNotice(const QString &feature);
};
