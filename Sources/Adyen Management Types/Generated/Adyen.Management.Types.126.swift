import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AffirmUpdateInfo: Hashable, Sendable, JSON.Coded {
        @Named("pricePlan")
        public var pricePlan: String?

        public init(pricePlan: String? = nil) {
            self.pricePlan = pricePlan
        }
    }
}
