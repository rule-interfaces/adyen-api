import Adyen_Cloud_Device
import Testing

@Suite struct `Adyen.Cloud.Device.Example Tests` {}

extension `Adyen.Cloud.Device.Example Tests` {
    @Test
    func `the examples of Cloud.Device are read and written`() throws {
        #expect(
            try Example.keeps(
                Adyen.Cloud.Device.ConnectedDevicesResponse.self,
                ##"{"uniqueDeviceIds":["S1F2-000158215131748","S1F2-000158215131749","S1F2-000158215131750","M400-401972710","M400-401972715","M400-401972720"]}"##
            ),
            "Cloud.Device|connected-devices-for-merchant-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Cloud.Device.DeviceStatusResponse.self,
                ##"{"deviceId":"AMS1-000168242800763","status":"ONLINE"}"##
            ),
            "Cloud.Device|connected-device-status-200"
        )
    }
}
