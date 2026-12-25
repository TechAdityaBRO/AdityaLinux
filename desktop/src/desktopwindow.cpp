#include "desktopwindow.h"

#include <QDateTime>
#include <QFrame>
#include <QHBoxLayout>
#include <QKeyEvent>
#include <QLabel>
#include <QLineEdit>
#include <QMessageBox>
#include <QPainter>
#include <QPushButton>
#include <QSizePolicy>
#include <QTimer>
#include <QVBoxLayout>
#include <QList>
#include <QPair>
#include <QStringList>

namespace {
QLabel *makeLabel(const QString &text, const QString &style = QString())
{
    auto *label = new QLabel(text);
    label->setStyleSheet(style);
    return label;
}

QPushButton *makeButton(const QString &text, const QString &kind = "quiet")
{
    auto *button = new QPushButton(text);
    button->setCursor(Qt::PointingHandCursor);
    button->setMinimumHeight(42);
    if (kind == "primary") {
        button->setStyleSheet(
            "QPushButton { color:#fff; background:#b51f32; border:1px solid #e34b5d;"
            " border-radius:12px; padding:0 18px; font-weight:700; }"
            "QPushButton:hover { background:#d12a40; }"
            "QPushButton:pressed { background:#8e1728; }");
    } else {
        button->setStyleSheet(
            "QPushButton { color:#e6e8ed; background:#202630; border:1px solid #3a424e;"
            " border-radius:12px; padding:0 16px; }"
            "QPushButton:hover { background:#303946; border-color:#697586; }"
            "QPushButton:pressed { background:#151a21; }");
    }
    return button;
}

QFrame *makePanel()
{
    auto *panel = new QFrame;
    panel->setObjectName("panel");
    panel->setStyleSheet(
        "QFrame#panel { background:rgba(13,16,22,238);"
        " border:1px solid #39414d; border-radius:20px; }");
    return panel;
}

QLabel *sectionLabel(const QString &text)
{
    return makeLabel(text,
        "color:#aab3c0; font-size:10px; font-weight:800; letter-spacing:2px;");
}
} // namespace

DesktopWindow::DesktopWindow(QWidget *parent) : QWidget(parent)
{
    setWindowTitle("Aditya Desktop");
    setMinimumSize(980, 640);
    setWindowState(Qt::WindowFullScreen);
    setAttribute(Qt::WA_OpaquePaintEvent);
    setStyleSheet(
        "QWidget { color:#f1f3f6; font-family:'Noto Sans','DejaVu Sans'; }"
        "QLineEdit { color:#f4f5f7; background:#171c24; border:1px solid #454e5b;"
        " border-radius:12px; padding:12px 14px; selection-background-color:#b51f32; }");

    auto *root = new QVBoxLayout(this);
    root->setContentsMargins(34, 24, 34, 22);
    root->setSpacing(18);

    // Top status rail
    auto *top = makePanel();
    auto *topLayout = new QHBoxLayout(top);
    topLayout->setContentsMargins(18, 12, 18, 12);
    topLayout->setSpacing(12);

    auto *mark = makeLabel("A",
        "color:white; background:#b51f32; border-radius:10px;"
        " font-size:20px; font-weight:900; min-width:38px; min-height:38px;"
        " qproperty-alignment:AlignCenter;");
    auto *brandStack = new QVBoxLayout;
    brandStack->setSpacing(1);
    brandStack->addWidget(makeLabel("ADITYA",
        "font-size:13px; font-weight:900; letter-spacing:3px;"));
    brandStack->addWidget(makeLabel("LINUX DESKTOP",
        "color:#8e98a7; font-size:9px; font-weight:700; letter-spacing:2px;"));

    topLayout->addWidget(mark);
    topLayout->addLayout(brandStack);
    topLayout->addStretch();
    dateLabel_ = makeLabel("", "color:#9da7b5; font-size:11px;");
    clockLabel_ = makeLabel("", "font-size:15px; font-weight:800; letter-spacing:1px;");
    topLayout->addWidget(dateLabel_);
    topLayout->addSpacing(12);
    topLayout->addWidget(clockLabel_);

    languageButton_ = makeButton("EN  /  संस्कृत");
    languageButton_->setMinimumWidth(132);
    connect(languageButton_, &QPushButton::clicked, this, [this] {
        sanskritMode_ = !sanskritMode_;
        applyLanguage();
    });
    auto *quickButton = makeButton("◈  QUICK SETTINGS");
    connect(quickButton, &QPushButton::clicked, this, [this] { toggleQuickPanel(); });
    topLayout->addSpacing(12);
    topLayout->addWidget(languageButton_);
    topLayout->addWidget(quickButton);
    root->addWidget(top);

    // Main desktop canvas
    auto *body = new QHBoxLayout;
    body->setSpacing(18);
    auto *hero = new QVBoxLayout;
    hero->setContentsMargins(8, 28, 12, 10);
    hero->setSpacing(15);

    eyebrowLabel_ = sectionLabel("A NEW KIND OF PERSONAL COMPUTER");
    headlineLabel_ = makeLabel("OWN YOUR\nMACHINE.");
    headlineLabel_->setStyleSheet(
        "font-size:52px; font-weight:900; letter-spacing:1px;");
    headlineLabel_->setWordWrap(true);
    hero->addWidget(eyebrowLabel_);
    hero->addWidget(headlineLabel_);
    hero->addWidget(makeLabel(
        "A focused, powerful Linux experience. Built from the ground up, "
        "with a desktop that belongs to you.",
        "color:#aeb7c3; font-size:15px;"));
    hero->addSpacing(12);

    auto *ctaRow = new QHBoxLayout;
    auto *launchButton = makeButton("✦  OPEN LAUNCHER", "primary");
    connect(launchButton, &QPushButton::clicked, this, [this] { toggleLauncher(); });
    auto *terminalButton = makeButton(">_  TERMINAL");
    connect(terminalButton, &QPushButton::clicked, this,
            [this] { showPrototypeNotice("Terminal"); });
    ctaRow->addWidget(launchButton);
    ctaRow->addWidget(terminalButton);
    ctaRow->addStretch();
    hero->addLayout(ctaRow);
    hero->addStretch();

    auto *manifesto = makePanel();
    auto *manifestoLayout = new QVBoxLayout(manifesto);
    manifestoLayout->setContentsMargins(18, 16, 18, 16);
    manifestoLayout->addWidget(sectionLabel("THE ADITYA PRINCIPLE"));
    manifestoLayout->addWidget(makeLabel(
        "Fast by design. Yours by default.\nNo clutter. No compromises.",
        "font-size:14px; font-weight:700;"));
    hero->addWidget(manifesto);

    auto *right = new QVBoxLayout;
    right->setContentsMargins(0, 26, 0, 10);
    right->setSpacing(14);

    auto *systemCard = makePanel();
    auto *systemLayout = new QVBoxLayout(systemCard);
    systemLayout->setContentsMargins(20, 20, 20, 20);
    systemLayout->setSpacing(12);
    systemLayout->addWidget(sectionLabel("SYSTEM SNAPSHOT"));
    systemLayout->addWidget(makeLabel("ADITYA / SESSION 01",
        "font-size:19px; font-weight:900;"));
    systemLayout->addWidget(makeLabel("Desktop preview • local session",
        "color:#929dac; font-size:11px;"));

    const QStringList stats = {
        "BASE SYSTEM", "ARCH LINUX",
        "DISPLAY", "WAYLAND-READY UI",
        "DESIGN", "STEEL / CRIMSON"
    };
    for (qsizetype i = 0; i < stats.size(); i += 2) {
        auto *line = new QHBoxLayout;
        line->addWidget(makeLabel(stats.at(i),
            "color:#8d98a7; font-size:10px; font-weight:800; letter-spacing:1px;"));
        line->addStretch();
        line->addWidget(makeLabel(stats.at(i + 1),
            "color:#e7eaf0; font-size:11px; font-weight:700;"));
        systemLayout->addLayout(line);
    }
    auto *divider = new QFrame;
    divider->setFrameShape(QFrame::HLine);
    divider->setStyleSheet("color:#343c47;");
    systemLayout->addWidget(divider);
    systemLayout->addWidget(makeLabel("●  UI PROTOTYPE  •  NOT A FULL DESKTOP SESSION",
        "color:#e4a7ad; font-size:9px; font-weight:800; letter-spacing:1px;"));
    right->addWidget(systemCard);

    auto *quickCard = makePanel();
    auto *quickCardLayout = new QVBoxLayout(quickCard);
    quickCardLayout->setContentsMargins(20, 18, 20, 18);
    quickCardLayout->addWidget(sectionLabel("YOUR WORKSPACE"));
    quickCardLayout->addWidget(makeLabel("A clean starting point.",
        "font-size:16px; font-weight:800;"));
    quickCardLayout->addWidget(makeLabel(
        "Launcher, files, settings and system tools will live here.",
        "color:#9da7b5; font-size:11px;"));
    auto *settingsButton = makeButton("OPEN CONTROL CENTER");
    connect(settingsButton, &QPushButton::clicked, this,
            [this] { showPrototypeNotice("Control Center"); });
    quickCardLayout->addWidget(settingsButton);
    right->addWidget(quickCard);
    right->addStretch();

    body->addLayout(hero, 3);
    body->addLayout(right, 2);
    root->addLayout(body, 1);

    // Expandable launcher panel
    launcherPanel_ = makePanel();
    auto *launcherLayout = new QVBoxLayout(launcherPanel_);
    launcherLayout->setContentsMargins(18, 16, 18, 16);
    auto *launcherHeader = new QHBoxLayout;
    launcherHeader->addWidget(makeLabel("APPLICATION LAUNCHER",
        "font-size:11px; font-weight:900; letter-spacing:2px;"));
    launcherHeader->addStretch();
    auto *closeLauncher = makeButton("CLOSE");
    connect(closeLauncher, &QPushButton::clicked, launcherPanel_, &QFrame::hide);
    launcherHeader->addWidget(closeLauncher);
    launcherLayout->addLayout(launcherHeader);
    auto *search = new QLineEdit;
    search->setPlaceholderText("⌕   Search apps and settings…");
    search->setClearButtonEnabled(true);
    launcherLayout->addWidget(search);
    auto *apps = new QHBoxLayout;
    const QList<QPair<QString, QString>> appItems = {
        {"▣  FILES", "File Manager"},
        {"⌘  TERMINAL", "Terminal"},
        {"⚙  SETTINGS", "Settings"},
        {"अ  संस्कृत", "Sanskrit REPL"}
    };
    QList<QPair<QPushButton *, QString>> appTiles;
    for (const auto &item : appItems) {
        auto *tile = makeButton(item.first);
        tile->setMinimumHeight(64);
        tile->setSizePolicy(QSizePolicy::Expanding, QSizePolicy::Preferred);
        connect(tile, &QPushButton::clicked, this,
                [this, name = item.second] { showPrototypeNotice(name); });
        apps->addWidget(tile);
        appTiles.append({tile, item.second});
    }
    connect(search, &QLineEdit::textChanged, this,
            [appTiles](const QString &query) {
                for (const auto &entry : appTiles)
                    entry.first->setVisible(entry.second.contains(query, Qt::CaseInsensitive));
            });
    launcherLayout->addLayout(apps);
    launcherLayout->addWidget(makeLabel("FAVOURITES  ·  YOUR WORKSPACE",
        "color:#8994a4; font-size:9px; font-weight:800; letter-spacing:2px;"));
    launcherPanel_->hide();
    root->addWidget(launcherPanel_);

    // Quick settings panel
    quickPanel_ = makePanel();
    auto *quickLayout = new QHBoxLayout(quickPanel_);
    quickLayout->setContentsMargins(18, 14, 18, 14);
    quickLayout->addWidget(sectionLabel("QUICK CONTROLS"));
    quickLayout->addWidget(makeLabel("Network  •  Audio  •  Display  •  Power",
        "color:#c4cbd4; font-size:12px;"));
    quickLayout->addStretch();
    auto *closeQuick = makeButton("DONE", "primary");
    connect(closeQuick, &QPushButton::clicked, quickPanel_, &QFrame::hide);
    quickLayout->addWidget(closeQuick);
    quickPanel_->hide();
    root->addWidget(quickPanel_);

    // Bottom dock
    auto *dock = makePanel();
    auto *dockLayout = new QHBoxLayout(dock);
    dockLayout->setContentsMargins(14, 10, 14, 10);
    dockLayout->setSpacing(8);
    dockLayout->addStretch();
    const QList<QPair<QString, QString>> dockItems = {
        {"◈", "Launcher"}, {"▣", "Files"}, {">_", "Terminal"},
        {"⚙", "Settings"}, {"?", "About"}
    };
    for (const auto &item : dockItems) {
        auto *tile = makeButton(item.first + "  " + item.second);
        tile->setMinimumWidth(104);
        connect(tile, &QPushButton::clicked, this,
                [this, name = item.second] {
                    if (name == "Launcher") toggleLauncher();
                    else showPrototypeNotice(name);
                });
        dockLayout->addWidget(tile);
    }
    dockLayout->addStretch();
    root->addWidget(dock);

    auto *timer = new QTimer(this);
    connect(timer, &QTimer::timeout, this, [this] { updateClock(); });
    timer->start(1000);
    updateClock();
}

void DesktopWindow::paintEvent(QPaintEvent *event)
{
    Q_UNUSED(event);
    QPainter painter(this);
    painter.setRenderHint(QPainter::Antialiasing);
    QLinearGradient background(0, 0, width(), height());
    background.setColorAt(0.0, QColor("#10131b"));
    background.setColorAt(0.48, QColor("#1b202b"));
    background.setColorAt(1.0, QColor("#090b12"));
    painter.fillRect(rect(), background);

    // Soft blueprint grid keeps the industrial identity without visual noise.
    painter.setPen(QPen(QColor(211, 220, 235, 9), 1));
    constexpr int grid = 38;
    for (int x = 0; x < width(); x += grid)
        painter.drawLine(x, 0, x, height());
    for (int y = 0; y < height(); y += grid)
        painter.drawLine(0, y, width(), y);

    QRadialGradient crimson(QPointF(width() * 0.79, height() * 0.28), width() * 0.52);
    crimson.setColorAt(0.0, QColor(190, 32, 62, 76));
    crimson.setColorAt(0.58, QColor(108, 37, 91, 25));
    crimson.setColorAt(1.0, QColor(108, 37, 91, 0));
    painter.fillRect(rect(), crimson);

    QRadialGradient violet(QPointF(width() * 0.18, height() * 0.82), width() * 0.42);
    violet.setColorAt(0.0, QColor(81, 69, 142, 32));
    violet.setColorAt(1.0, QColor(81, 69, 142, 0));
    painter.fillRect(rect(), violet);

    // Original orbital signature motif.
    painter.save();
    painter.translate(QPointF(width() * 0.82, height() * 0.48));
    painter.rotate(-18);
    painter.setBrush(Qt::NoBrush);
    painter.setPen(QPen(QColor(224, 75, 97, 42), 2));
    painter.drawEllipse(QRectF(-190, -190, 380, 380));
    painter.setPen(QPen(QColor(224, 75, 97, 25), 1));
    painter.drawEllipse(QRectF(-228, -112, 456, 224));
    painter.setPen(QPen(QColor(224, 75, 97, 32), 2));
    painter.drawArc(QRectF(-155, -155, 310, 310), 25 * 16, 105 * 16);
    painter.restore();

    const QList<QPointF> sparks = {
        {0.69 * width(), 0.16 * height()}, {0.92 * width(), 0.22 * height()},
        {0.74 * width(), 0.76 * height()}, {0.96 * width(), 0.67 * height()},
        {0.58 * width(), 0.52 * height()}, {0.15 * width(), 0.24 * height()}
    };
    painter.setPen(Qt::NoPen);
    painter.setBrush(QColor(244, 190, 198, 95));
    for (const auto &point : sparks)
        painter.drawEllipse(point, 2.0, 2.0);
}

void DesktopWindow::keyPressEvent(QKeyEvent *event)
{
    if (event->key() == Qt::Key_Escape) {
        if (launcherPanel_->isVisible())
            launcherPanel_->hide();
        else if (quickPanel_->isVisible())
            quickPanel_->hide();
        else
            showNormal();
        return;
    }
    QWidget::keyPressEvent(event);
}

void DesktopWindow::updateClock()
{
    const auto now = QDateTime::currentDateTime();
    clockLabel_->setText(now.toString("hh:mm"));
    dateLabel_->setText(now.toString("ddd, dd MMM"));
}

void DesktopWindow::toggleLauncher()
{
    const bool show = !launcherPanel_->isVisible();
    quickPanel_->hide();
    launcherPanel_->setVisible(show);
}

void DesktopWindow::toggleQuickPanel()
{
    const bool show = !quickPanel_->isVisible();
    launcherPanel_->hide();
    quickPanel_->setVisible(show);
}

void DesktopWindow::applyLanguage()
{
    if (sanskritMode_) {
        languageButton_->setText("संस्कृत  /  EN");
        eyebrowLabel_->setText("नवीनः सङ्गणकानुभवः");
        headlineLabel_->setText("स्वयम्\nअधिपतिः।");
    } else {
        languageButton_->setText("EN  /  संस्कृत");
        eyebrowLabel_->setText("A NEW KIND OF PERSONAL COMPUTER");
        headlineLabel_->setText("OWN YOUR\nMACHINE.");
    }
}

void DesktopWindow::showPrototypeNotice(const QString &feature)
{
    QMessageBox::information(this, feature,
        feature + " is part of the Aditya Desktop UI prototype. "
        "Native application and system-service integration comes next.");
}
