import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AffirmInfo: Hashable, Sendable, JSON.Coded {
        @Named("supportEmail")
        public var supportEmail: String
        @Named("pricePlan")
        public var pricePlan: String?

        public init(supportEmail: String, pricePlan: String? = nil) {
            self.supportEmail = supportEmail
            self.pricePlan = pricePlan
        }
    }
}
