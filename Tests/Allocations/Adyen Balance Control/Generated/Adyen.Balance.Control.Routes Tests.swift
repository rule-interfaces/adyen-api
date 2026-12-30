#if (os(macOS) || os(Linux)) && !DEBUG
    import Adyen_Balance_Control
    import Benchmark
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("AdyenBalanceControlContracts.API.BalanceOverview.Companies.Balances.List.route", expected: 3) {
                Benchmark.consume(AdyenBalanceControlContracts.API.BalanceOverview.Companies.Balances.List.route)
            }
            Self.record("AdyenBalanceControlContracts.API.BalanceOverview.Merchants.Balances.List.route", expected: 3) {
                Benchmark.consume(AdyenBalanceControlContracts.API.BalanceOverview.Merchants.Balances.List.route)
            }
            Self.record("AdyenBalanceControlContracts.API.BalanceTransfers.Create.route", expected: 3) { Benchmark.consume(AdyenBalanceControlContracts.API.BalanceTransfers.Create.route) }
        }
    }
#endif
