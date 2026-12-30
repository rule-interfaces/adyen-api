import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Bin.Lookup {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ThreeDS2CardRangeDetail: Hashable, Sendable, JSON.Coded {
        @Named("acsInfoInd")
        public var acsInfoInd: [String]?
        @Named("brandCode")
        public var brandCode: String?
        @Named("endRange")
        public var endRange: String?
        @Named("startRange")
        public var startRange: String?
        @Named("threeDS2Versions")
        public var threeDs2Versions: [String]?
        @Named("threeDSMethodURL")
        public var threeDsMethodUrl: String?

        public init(acsInfoInd: [String]? = nil, brandCode: String? = nil, endRange: String? = nil, startRange: String? = nil, threeDs2Versions: [String]? = nil, threeDsMethodUrl: String? = nil) {
            self.acsInfoInd = acsInfoInd
            self.brandCode = brandCode
            self.endRange = endRange
            self.startRange = startRange
            self.threeDs2Versions = threeDs2Versions
            self.threeDsMethodUrl = threeDsMethodUrl
        }
    }
}
