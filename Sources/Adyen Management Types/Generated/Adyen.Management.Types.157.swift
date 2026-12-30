import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateMerchantResponse: Hashable, Sendable, JSON.Coded {
        @Named("businessLineId")
        public var businessLineId: String?
        @Named("companyId")
        public var companyId: String?
        public var description: String?
        public var id: String?
        @Named("legalEntityId")
        public var legalEntityId: String?
        @Named("pricingPlan")
        public var pricingPlan: String?
        public var reference: String?

        public init(
            businessLineId: String? = nil,
            companyId: String? = nil,
            description: String? = nil,
            id: String? = nil,
            legalEntityId: String? = nil,
            pricingPlan: String? = nil,
            reference: String? = nil
        ) {
            self.businessLineId = businessLineId
            self.companyId = companyId
            self.description = description
            self.id = id
            self.legalEntityId = legalEntityId
            self.pricingPlan = pricingPlan
            self.reference = reference
        }
    }
}
