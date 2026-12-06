import Toybox.Communications;
import Toybox.System;
import Toybox.WatchUi;

class SiloCallDelegate extends WatchUi.BehaviorDelegate {
    var view;
    var startedAt = 0;
    var count = 0;

    function initialize(v) {
        BehaviorDelegate.initialize();
        view = v;
    }

    // START / tap: send one ping to the server
    function onSelect() {
        count++;
        startedAt = System.getTimer();
        view.setLines(["Ping #" + count, "sending..."]);

        var params = {
            "n" => count,
            "phone" => System.getDeviceSettings().phoneConnected ? "1" : "0"
        };
        var options = {
            :method => Communications.HTTP_REQUEST_METHOD_GET,
            :responseType => Communications.HTTP_RESPONSE_CONTENT_TYPE_JSON
        };
        Communications.makeWebRequest(SERVER_URL + "/ping", params, options, method(:onResponse));
        return true;
    }

    function onResponse(code, data) {
        var ms = System.getTimer() - startedAt;
        if (code == 200) {
            view.setLines(["Ping #" + count + " OK", ms + " ms"]);
        } else {
            // -104 = no phone/BLE link, i.e. LTE was not used
            view.setLines(["Ping #" + count + " FAIL", "code " + code, ms + " ms"]);
        }
    }
}
