import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Bin.Lookup {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MerchantDetails: Hashable, Sendable, JSON.Coded {
        @Named("countryCode")
        public var countryCode: String?
        @Named("enrolledIn3DSecure")
        public var enrolledIn3DSecure: Bool?
        public var mcc: String?

        public init(countryCode: String? = nil, enrolledIn3DSecure: Bool? = nil, mcc: String? = nil) {
            self.countryCode = countryCode
            self.enrolledIn3DSecure = enrolledIn3DSecure
            self.mcc = mcc
        }
    }
}
