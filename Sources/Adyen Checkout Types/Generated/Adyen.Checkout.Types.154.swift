import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShopperInteractionDevice: Hashable, Sendable, JSON.Coded {
        public var locale: String?
        public var os: String?
        @Named("osVersion")
        public var osVersion: String?

        public init(locale: String? = nil, os: String? = nil, osVersion: String? = nil) {
            self.locale = locale
            self.os = os
            self.osVersion = osVersion
        }
    }
}
