import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpiResponse: Hashable, Sendable, JSON.Coded {
        @Named("issuerId")
        public var issuerId: String?
        @Named("transToken")
        public var transToken: String?

        public init(issuerId: String? = nil, transToken: String? = nil) {
            self.issuerId = issuerId
            self.transToken = transToken
        }
    }
}

extension Adyen.Checkout.OpiResponse: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "issuerId": issuerId as Any,
                "transToken": transToken.map { _ in "hidden" } as Any,
            ],
            displayStyle: .struct
        )
    }
}
