#include "widget.h"
#include "ui_widget.h"
#include <opencv2/opencv.hpp>
#include <QVBoxLayout>

Widget::Widget(QWidget *parent)
    : QWidget(parent)
    , ui(new Ui::Widget)
{
    ui->setupUi(this);
    imageLabel = new QLabel(this);
    imageLabel->setAlignment(Qt::AlignCenter);
    QVBoxLayout *layout = new QVBoxLayout(this);
    layout->addWidget(imageLabel);
    setLayout(layout);

    cv::Mat mat(300, 500, CV_8UC3, cv::Scalar(50, 100, 200));
    cv::putText(mat, "WildPointer", cv::Point(20, 160), cv::FONT_HERSHEY_SIMPLEX, 1.2, cv::Scalar(255, 255, 255), 2);
    cv::Mat rgb;
    cv::cvtColor(mat, rgb, cv::COLOR_BGR2RGB);
    image = QImage(rgb.data, rgb.cols, rgb.rows, rgb.step, QImage::Format_RGB888).copy();
    imageLabel->setPixmap(QPixmap::fromImage(image));
}

Widget::~Widget()
{
    delete ui;
}
