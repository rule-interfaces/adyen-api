#if (os(macOS) || os(Linux)) && !DEBUG
    import Adyen_Raise_Disputes
    import Benchmark
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("AdyenRaiseDisputesContracts.API.Disputes.Attachments.List.route", expected: 3) { Benchmark.consume(AdyenRaiseDisputesContracts.API.Disputes.Attachments.List.route) }
            Self.record("AdyenRaiseDisputesContracts.API.Disputes.Attachments.Create.route", expected: 3) { Benchmark.consume(AdyenRaiseDisputesContracts.API.Disputes.Attachments.Create.route) }
            Self.record("AdyenRaiseDisputesContracts.API.Disputes.Attachments.Get.route", expected: 3) { Benchmark.consume(AdyenRaiseDisputesContracts.API.Disputes.Attachments.Get.route) }
            Self.record("AdyenRaiseDisputesContracts.API.Disputes.Attachments.Delete.route", expected: 3) { Benchmark.consume(AdyenRaiseDisputesContracts.API.Disputes.Attachments.Delete.route) }
            Self.record("AdyenRaiseDisputesContracts.API.Disputes.List.route", expected: 2) { Benchmark.consume(AdyenRaiseDisputesContracts.API.Disputes.List.route) }
            Self.record("AdyenRaiseDisputesContracts.API.Disputes.Create.route", expected: 2) { Benchmark.consume(AdyenRaiseDisputesContracts.API.Disputes.Create.route) }
            Self.record("AdyenRaiseDisputesContracts.API.Disputes.Get.route", expected: 2) { Benchmark.consume(AdyenRaiseDisputesContracts.API.Disputes.Get.route) }
            Self.record("AdyenRaiseDisputesContracts.API.Disputes.Update.route", expected: 2) { Benchmark.consume(AdyenRaiseDisputesContracts.API.Disputes.Update.route) }
        }
    }
#endif
