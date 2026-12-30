public import Adyen_Bin_Lookup_Types

extension Adyen.Bin.Lookup {
    public struct Path: Sendable {
        package let contract: AdyenBinLookupContracts.API

        public init(_ api: AdyenBinLookupContracts.API) { contract = api }
    }
}
