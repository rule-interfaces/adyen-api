#if (os(macOS) || os(Linux)) && !DEBUG
    import Adyen_Recurring
    import Benchmark
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("AdyenRecurringContracts.API.CreatePermit.Run.route", expected: 2) { Benchmark.consume(AdyenRecurringContracts.API.CreatePermit.Run.route) }
            Self.record("AdyenRecurringContracts.API.Disable.Run.route", expected: 2) { Benchmark.consume(AdyenRecurringContracts.API.Disable.Run.route) }
            Self.record("AdyenRecurringContracts.API.DisablePermit.Run.route", expected: 2) { Benchmark.consume(AdyenRecurringContracts.API.DisablePermit.Run.route) }
            Self.record("AdyenRecurringContracts.API.ListRecurringDetails.Run.route", expected: 3) { Benchmark.consume(AdyenRecurringContracts.API.ListRecurringDetails.Run.route) }
            Self.record("AdyenRecurringContracts.API.NotifyShopper.Run.route", expected: 2) { Benchmark.consume(AdyenRecurringContracts.API.NotifyShopper.Run.route) }
            Self.record("AdyenRecurringContracts.API.ScheduleAccountUpdater.Run.route", expected: 3) { Benchmark.consume(AdyenRecurringContracts.API.ScheduleAccountUpdater.Run.route) }
        }
    }
#endif
