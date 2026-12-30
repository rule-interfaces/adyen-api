import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Legal.Entity {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CheckTaxElectronicDeliveryConsentResponse: Hashable, Sendable, JSON.Coded {
        @Named("US1099k")
        public var us1099k: Bool?

        public init(us1099k: Bool? = nil) {
            self.us1099k = us1099k
        }
    }
}
