import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Bin.Lookup {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ThreeDSAvailabilityResponse: Hashable, Sendable, JSON.Coded {
        @Named("binDetails")
        public var binDetails: Adyen.Bin.Lookup.BinDetail?
        @Named("dsPublicKeys")
        public var dsPublicKeys: [Adyen.Bin.Lookup.DSPublicKeyDetail]?
        @Named("threeDS1Supported")
        public var threeDs1Supported: Bool?
        @Named("threeDS2CardRangeDetails")
        public var threeDs2CardRangeDetails: [Adyen.Bin.Lookup.ThreeDS2CardRangeDetail]?
        @Named("threeDS2supported")
        public var threeDs2supported: Bool?

        public init(
            binDetails: Adyen.Bin.Lookup.BinDetail? = nil,
            dsPublicKeys: [Adyen.Bin.Lookup.DSPublicKeyDetail]? = nil,
            threeDs1Supported: Bool? = nil,
            threeDs2CardRangeDetails: [Adyen.Bin.Lookup.ThreeDS2CardRangeDetail]? = nil,
            threeDs2supported: Bool? = nil
        ) {
            self.binDetails = binDetails
            self.dsPublicKeys = dsPublicKeys
            self.threeDs1Supported = threeDs1Supported
            self.threeDs2CardRangeDetails = threeDs2CardRangeDetails
            self.threeDs2supported = threeDs2supported
        }
    }
}
