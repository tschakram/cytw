import Toybox.Application;
import Toybox.BluetoothLowEnergy;
import Toybox.Position;
import Toybox.WatchUi;

// Chasing Your Tail Watch (CYTW)
// Passive BLE scanner with GPS correlation for counter-surveillance
// Part of the Chasing Your Tail NG ecosystem

class CYTWApp extends Application.AppBase {

    var _scanner as BleScanner?;

    function initialize() {
        AppBase.initialize();
    }

    function onStart(state as Dictionary?) as Void {
        // Start GPS
        Position.enableLocationEvents(Position.LOCATION_CONTINUOUS, method(:onPosition));

        // Start BLE scanner
        _scanner = new BleScanner();
        _scanner.startScan();
    }

    function onStop(state as Dictionary?) as Void {
        Position.enableLocationEvents(Position.LOCATION_DISABLE, null);
        if (_scanner != null) {
            _scanner.stopScan();
        }
    }

    function getInitialView() as [Views] or [Views, InputDelegates] {
        return [new CYTWView(), new CYTWInputDelegate()];
    }

    // GPS position callback
    function onPosition(info as Position.Info) as Void {
        if (_scanner != null) {
            _scanner.updatePosition(info);
        }
    }
}

function getApp() as CYTWApp {
    return Application.getApp() as CYTWApp;
}
