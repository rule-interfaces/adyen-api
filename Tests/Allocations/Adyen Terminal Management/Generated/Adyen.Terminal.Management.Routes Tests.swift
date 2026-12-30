#if (os(macOS) || os(Linux)) && !DEBUG
    import Adyen_Terminal_Management
    import Benchmark
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("AdyenTerminalManagementContracts.API.AssignTerminals.Run.route", expected: 2) { Benchmark.consume(AdyenTerminalManagementContracts.API.AssignTerminals.Run.route) }
            Self.record("AdyenTerminalManagementContracts.API.FindTerminal.Run.route", expected: 2) { Benchmark.consume(AdyenTerminalManagementContracts.API.FindTerminal.Run.route) }
            Self.record("AdyenTerminalManagementContracts.API.GetStoresUnderAccount.Run.route", expected: 3) {
                Benchmark.consume(AdyenTerminalManagementContracts.API.GetStoresUnderAccount.Run.route)
            }
            Self.record("AdyenTerminalManagementContracts.API.GetTerminalDetails.Run.route", expected: 3) { Benchmark.consume(AdyenTerminalManagementContracts.API.GetTerminalDetails.Run.route) }
            Self.record("AdyenTerminalManagementContracts.API.GetTerminalsUnderAccount.Run.route", expected: 3) {
                Benchmark.consume(AdyenTerminalManagementContracts.API.GetTerminalsUnderAccount.Run.route)
            }
        }
    }
#endif
