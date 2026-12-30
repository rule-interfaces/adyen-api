#if (os(macOS) || os(Linux)) && !DEBUG
    import Adyen_Document_Collector
    import Benchmark
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("AdyenDocumentCollectorContracts.API.CrossBorderInvoices.Create.route", expected: 3) {
                Benchmark.consume(AdyenDocumentCollectorContracts.API.CrossBorderInvoices.Create.route)
            }
        }
    }
#endif
