import Adyen_Devices
import Testing

@Suite struct `Adyen.Devices.Example Tests` {}

extension `Adyen.Devices.Example Tests` {
    @Test
    func `the examples of Devices are read and written`() throws {
        #expect(
            try Example.keeps(
                Adyen.Devices.ListDevicesResponse.self,
                ##"{"_links":{"first":{"href":"https://management-test.adyen.com/v1/devices?storeIds=ST00000000000000000000000"},"next":{"href":"https://management-test.adyen.com/v1/devices?storeIds=ST00000000000000000000000&cursor=EXAMPLE_CURSOR_TOKEN"},"self":{"href":"https://management-test.adyen.com/v1/devices?storeIds=ST00000000000000000000000"}},"devices":[{"assignment":{"companyId":"ADYEN_COMPANY_ACCOUNT","merchantId":"ADYEN_MERCHANT_ACCOUNT","status":"deployed","storeId":"ST00000000000000000000000"},"firmwareVersion":"3.1.23.51","id":"NYC1-1649370025","model":"NYC1","serialNumber":"1649370025","type":"terminal"},{"assignment":{"companyId":"ADYEN_COMPANY_ACCOUNT","merchantId":"ADYEN_MERCHANT_ACCOUNT","status":"deployed","storeId":"ST00000000000000000000000"},"connectivity":{"cellular":{"iccid":"00000000000000000000","ipAddress":"192.0.2.1","macAddress":"02:00:00:00:00:00"}},"firmwareVersion":"3.1.23.51","id":"AMS1-000158774920233","model":"AMS1","serialNumber":"000158774920233","type":"terminal"},{"assignment":{"companyId":"ADYEN_COMPANY_ACCOUNT","merchantId":"ADYEN_MERCHANT_ACCOUNT","storeId":"ST00000000000000000000000"},"id":"7F2A1CDB-5E04-4B9A-A1E6-2C9D4F880B13.412","integration":{"expiresAt":"2027-02-25T00:00:00Z","status":"installed","type":"adyenPaymentsApp","version":"iOS 3.20.0"},"model":"iPhone16,1","osStatus":"supported","osVersion":"27.0","platform":"apple","type":"softpos"},{"assignment":{"companyId":"ADYEN_COMPANY_ACCOUNT","merchantId":"ADYEN_MERCHANT_ACCOUNT","storeId":"ST00000000000000000000000"},"id":"C4E90B77-21AD-4F3C-9E55-8B7612DA0E96.277","integration":{"expiresAt":"2026-04-25T00:00:00Z","status":"expired","version":"iOS 3.12.0"},"model":"iPad16,5","osStatus":"supported","osVersion":"18.5","platform":"apple","type":"softpos"},{"assignment":{"companyId":"ADYEN_COMPANY_ACCOUNT","merchantId":"ADYEN_MERCHANT_ACCOUNT","storeId":"ST00000000000000000000000"},"id":"E1B74206-8F3D-49CA-A2B5-0D6C8E415F72","integration":{"expiresAt":"2026-11-22T00:00:00Z","status":"expiring","type":"merchantApp","version":"Android 2.17.0"},"model":"AC2003","osStatus":"minimum","osVersion":"12","platform":"android","type":"softpos"}]}"##
            ),
            "Devices|list-devices-200"
        )
    }
}
