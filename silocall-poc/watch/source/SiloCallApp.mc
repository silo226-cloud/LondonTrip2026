import Toybox.Application;
import Toybox.WatchUi;

// Change to your server's public HTTPS address (see README)
const SERVER_URL = "https://YOUR-TUNNEL.trycloudflare.com";

class SiloCallApp extends Application.AppBase {
    function initialize() {
        AppBase.initialize();
    }

    function getInitialView() {
        var view = new SiloCallView();
        return [view, new SiloCallDelegate(view)];
    }
}
