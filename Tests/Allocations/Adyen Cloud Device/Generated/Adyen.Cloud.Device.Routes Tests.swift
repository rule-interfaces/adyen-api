#if (os(macOS) || os(Linux)) && !DEBUG
    import Adyen_Cloud_Device
    import Benchmark
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("AdyenCloudDeviceContracts.API.Merchants.ConnectedDevices.List.route", expected: 3) { Benchmark.consume(AdyenCloudDeviceContracts.API.Merchants.ConnectedDevices.List.route) }
            Self.record("AdyenCloudDeviceContracts.API.Merchants.Devices.Status.Get.route", expected: 4) { Benchmark.consume(AdyenCloudDeviceContracts.API.Merchants.Devices.Status.Get.route) }
            Self.record("AdyenCloudDeviceContracts.API.Merchants.Devices.Async.route", expected: 4) { Benchmark.consume(AdyenCloudDeviceContracts.API.Merchants.Devices.Async.route) }
            Self.record("AdyenCloudDeviceContracts.API.Merchants.Devices.Sync.route", expected: 4) { Benchmark.consume(AdyenCloudDeviceContracts.API.Merchants.Devices.Sync.route) }
        }
    }
#endif
