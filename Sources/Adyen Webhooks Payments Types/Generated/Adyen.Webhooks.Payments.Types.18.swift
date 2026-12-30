import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Payments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BankAccountInfo: Hashable, Sendable, JSON.Coded {
        public var address: Adyen.Webhooks.Payments.Address?
        public var iban: String?
        @Named("ownerName")
        public var ownerName: Adyen.Webhooks.Payments.Name?

        public init(address: Adyen.Webhooks.Payments.Address? = nil, iban: String? = nil, ownerName: Adyen.Webhooks.Payments.Name? = nil) {
            self.address = address
            self.iban = iban
            self.ownerName = ownerName
        }
    }
}
