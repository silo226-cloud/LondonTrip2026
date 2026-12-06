import Toybox.Graphics;
import Toybox.System;
import Toybox.WatchUi;

class SiloCallView extends WatchUi.View {
    var lines = ["SiloCall POC", "Press START", "to ping server"];

    function initialize() {
        View.initialize();
    }

    function setLines(newLines) {
        lines = newLines;
        WatchUi.requestUpdate();
    }

    function onUpdate(dc) {
        dc.setColor(Graphics.COLOR_BLACK, Graphics.COLOR_BLACK);
        dc.clear();
        dc.setColor(Graphics.COLOR_WHITE, Graphics.COLOR_TRANSPARENT);

        var phone = System.getDeviceSettings().phoneConnected ? "Phone: CONNECTED" : "Phone: off";
        var all = [phone].addAll(lines);
        var lineH = dc.getFontHeight(Graphics.FONT_SMALL);
        var y = (dc.getHeight() - lineH * all.size()) / 2;
        for (var i = 0; i < all.size(); i++) {
            dc.drawText(dc.getWidth() / 2, y + i * lineH, Graphics.FONT_SMALL,
                all[i], Graphics.TEXT_JUSTIFY_CENTER);
        }
    }
}
