import QtQuick 2.0;
import calamares.slideshow 1.0;

Presentation
{
    id: presentation

    Timer {
        interval: 12000
        running: true
        repeat: true
        onTriggered: presentation.goToNextSlide()
    }

    Slide {
        Image { id: b1; source: "slide1.png"; width: 560; height: 336; fillMode: Image.PreserveAspectFit; anchors.centerIn: parent }
        Text { anchors.horizontalCenter: b1.horizontalCenter; anchors.top: b1.bottom; width: 600; wrapMode: Text.WordWrap; horizontalAlignment: Text.Center
               text: "Bem-vindo ao moon.<br/>O resto da instalação é automático e leva alguns minutos." }
    }
    Slide {
        Image { id: b2; source: "slide2.png"; width: 560; height: 336; fillMode: Image.PreserveAspectFit; anchors.centerIn: parent }
        Text { anchors.horizontalCenter: b2.horizontalCenter; anchors.top: b2.bottom; width: 600; wrapMode: Text.WordWrap; horizontalAlignment: Text.Center
               text: "Loja de Apps: milhares de programas, e suporte a programas do Windows." }
    }
    Slide {
        Image { id: b3; source: "slide3.png"; width: 560; height: 336; fillMode: Image.PreserveAspectFit; anchors.centerIn: parent }
        Text { anchors.horizontalCenter: b3.horizontalCenter; anchors.top: b3.bottom; width: 600; wrapMode: Text.WordWrap; horizontalAlignment: Text.Center
               text: "Seeker, o gerenciador de arquivos do moon, e um Dock discreto que se esconde quando você não precisa dele." }
    }
    Slide {
        Image { id: b4; source: "slide4.png"; width: 560; height: 336; fillMode: Image.PreserveAspectFit; anchors.centerIn: parent }
        Text { anchors.horizontalCenter: b4.horizontalCenter; anchors.top: b4.bottom; width: 600; wrapMode: Text.WordWrap; horizontalAlignment: Text.Center
               text: "Segurança em primeiro lugar: firewall ligado e atualizações automáticas." }
    }
}
