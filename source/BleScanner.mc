import Toybox.BluetoothLowEnergy;
import Toybox.Position;
import Toybox.Attention;
import Toybox.Lang;

// BLE Scanner module
// Passively scans for nearby BLE devices and correlates with GPS

class BleScanner extends BluetoothLowEnergy.BleDelegate {

    var _lastPosition as Position.Info?;
    var _detectedDevices as Dictionary;
    var _alertThreshold as Number = 3; // Alert after N re-detections

    function initialize() {
        BleDelegate.initialize();
        _detectedDevices = {};
        BluetoothLowEnergy.setDelegate(self);
    }

    function startScan() as Void {
        BluetoothLowEnergy.setScanState(BluetoothLowEnergy.SCAN_STATE_SCANNING);
    }

    function stopScan() as Void {
        BluetoothLowEnergy.setScanState(BluetoothLowEnergy.SCAN_STATE_OFF);
    }

    function updatePosition(info as Position.Info) as Void {
        _lastPosition = info;
    }

    // Called for each detected BLE advertisement
    function onScanResults(scanResults as BluetoothLowEnergy.Iterator) as Void {
        for (var result = scanResults.next(); result != null; result = scanResults.next()) {
            var mac = result.getAddress();
            var rssi = result.getRssi();
            processDevice(mac, rssi);
        }
    }

    function processDevice(mac as String, rssi as Number) as Void {
        var now = Time.now().value();
        var pos = (_lastPosition != null) ? _lastPosition.position : null;

        // TODO: log to property storage
        // TODO: check repeat detection → alert
        // TODO: export to CYT JSON format
    }

    // Vibration alert on repeat detection
    function triggerAlert() as Void {
        if (Attention has :vibrate) {
            Attention.vibrate([
                new Attention.VibeProfile(100, 500),
                new Attention.VibeProfile(0, 200),
                new Attention.VibeProfile(100, 500)
            ]);
        }
    }
}
