#if (os(macOS) || os(Linux)) && !DEBUG
    import Adyen_Devices
    import Benchmark
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("AdyenDevicesContracts.API.Devices.List.route", expected: 2) { Benchmark.consume(AdyenDevicesContracts.API.Devices.List.route) }
        }
    }
#endif
