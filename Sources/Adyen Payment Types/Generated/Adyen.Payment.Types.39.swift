import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Payment {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ThreeDS1Result: Hashable, Sendable, JSON.Coded {
        public var cavv: String?
        @Named("cavvAlgorithm")
        public var cavvAlgorithm: String?
        public var eci: String?
        @Named("threeDAuthenticatedResponse")
        public var threeDAuthenticatedResponse: String?
        @Named("threeDOfferedResponse")
        public var threeDOfferedResponse: String?
        public var xid: String?

        public init(cavv: String? = nil, cavvAlgorithm: String? = nil, eci: String? = nil, threeDAuthenticatedResponse: String? = nil, threeDOfferedResponse: String? = nil, xid: String? = nil) {
            self.cavv = cavv
            self.cavvAlgorithm = cavvAlgorithm
            self.eci = eci
            self.threeDAuthenticatedResponse = threeDAuthenticatedResponse
            self.threeDOfferedResponse = threeDOfferedResponse
            self.xid = xid
        }
    }
}

extension Adyen.Payment.ThreeDS1Result: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "cavv": cavv.map { _ in "hidden" } as Any,
                "cavvAlgorithm": cavvAlgorithm as Any,
                "eci": eci as Any,
                "threeDAuthenticatedResponse": threeDAuthenticatedResponse as Any,
                "threeDOfferedResponse": threeDOfferedResponse as Any,
                "xid": xid as Any,
            ],
            displayStyle: .struct
        )
    }
}
