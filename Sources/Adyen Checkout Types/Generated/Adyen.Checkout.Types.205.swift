import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UPIPaymentMethod: Hashable, Sendable, JSON.Coded {
        public var type: String
        @Named("virtualPaymentAddress")
        public var virtualPaymentAddress: String?

        public init(type: String, virtualPaymentAddress: String? = nil) {
            self.type = type
            self.virtualPaymentAddress = virtualPaymentAddress
        }
    }
}
