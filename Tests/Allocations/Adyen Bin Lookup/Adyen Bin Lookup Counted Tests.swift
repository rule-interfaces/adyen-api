#if (os(macOS) || os(Linux)) && !DEBUG
    import Adyen
    import Adyen_Bin_Lookup
    import Adyen_Bin_Lookup_Types
    import Benchmark
    import Testing

    extension Allocations {
        @Test
        func `The mirror of AdyenBinLookupContracts.API.GetCostEstimate.RequestValues.CallAsFunction, which hides a secret`() {
            let value1: Swift.String = "a"
            let value3: Swift.Int64 = 1
            let value4: Adyen.Bin.Lookup.Amount = Adyen.Bin.Lookup.Amount(currency: value1, value: value3)
            let value6: AdyenBinLookupContracts.API.GetCostEstimate.RequestValues.CallAsFunction = AdyenBinLookupContracts.API.GetCostEstimate.RequestValues.CallAsFunction(
                amount: value4,
                merchantAccount: value1
            )
            Self.record("AdyenBinLookupContracts.API.GetCostEstimate.RequestValues.CallAsFunction.customMirror", expected: 6) {
                Benchmark.consume(value6.customMirror)
            }
        }
    }
#endif
