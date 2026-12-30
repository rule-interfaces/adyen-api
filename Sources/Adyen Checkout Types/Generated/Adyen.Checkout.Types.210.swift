import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentMethodUPIApps: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        @Named("appIdentifierInfo")
        public var appIdentifierInfo: Adyen.Checkout.AppIdentifierInfo?

        public init(id: String, name: String, appIdentifierInfo: Adyen.Checkout.AppIdentifierInfo? = nil) {
            self.id = id
            self.name = name
            self.appIdentifierInfo = appIdentifierInfo
        }
    }
}
