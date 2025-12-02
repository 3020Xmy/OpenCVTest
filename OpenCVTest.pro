QT       += core gui

greaterThan(QT_MAJOR_VERSION, 4): QT += widgets

CONFIG += c++17

# You can make your code fail to compile if it uses deprecated APIs.
# In order to do so, uncomment the following line.
#DEFINES += QT_DISABLE_DEPRECATED_BEFORE=0x060000    # disables all the APIs deprecated before Qt 6.0.0

SOURCES += \
    main.cpp \
    widget.cpp

HEADERS += \
    widget.h

FORMS += \
    widget.ui

# Default rules for deployment.
qnx: target.path = /tmp/$${TARGET}/bin
else: unix:!android: target.path = /opt/$${TARGET}/bin
!isEmpty(target.path): INSTALLS += target
OPENCV_INC = E:/SummaryLib/OpenCVBuild/install/include
OPENCV_BIN = E:/SummaryLib/OpenCVBuild/install/x64/vc17/bin
OPENCV_LIBDIR = E:/SummaryLib/OpenCVBuild/install/x64/vc17/lib
!exists($$OPENCV_INC) {
    OPENCV_INC = E:/SummaryLib/OpenCV4.12.0_MSVC_Win/opencv/build/include
    OPENCV_BIN = E:/SummaryLib/OpenCV4.12.0_MSVC_Win/opencv/build/x64/vc16/bin
    OPENCV_LIBDIR = E:/SummaryLib/OpenCV4.12.0_MSVC_Win/opencv/build/x64/vc16/lib
}
INCLUDEPATH += $$OPENCV_INC
win32-msvc:LIBS += -L$$OPENCV_LIBDIR
win32-msvc:CONFIG(release, debug|release): LIBS += -lopencv_world4120
win32-msvc:CONFIG(debug, debug|release): LIBS += -lopencv_world4120d
win32-msvc:CONFIG(release, debug|release): QMAKE_POST_LINK += $$quote(cmd /c if exist "$$OPENCV_BIN\opencv_world4120.dll" copy /Y "$$OPENCV_BIN\opencv_world4120.dll" "$$OUT_PWD\\")
win32-msvc:CONFIG(debug, debug|release): QMAKE_POST_LINK += $$quote(cmd /c if exist "$$OPENCV_BIN\opencv_world4120d.dll" copy /Y "$$OPENCV_BIN\opencv_world4120d.dll" "$$OUT_PWD\\")
