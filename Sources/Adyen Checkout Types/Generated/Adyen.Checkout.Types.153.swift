import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MerchantDevice: Hashable, Sendable, JSON.Coded {
        public var os: String?
        @Named("osVersion")
        public var osVersion: String?
        public var reference: String?

        public init(os: String? = nil, osVersion: String? = nil, reference: String? = nil) {
            self.os = os
            self.osVersion = osVersion
            self.reference = reference
        }
    }
}
