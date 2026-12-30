import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Platforms.Onboarding {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CollectInformation: Hashable, Sendable, JSON.Coded {
        @Named("bankDetails")
        public var bankDetails: Bool?
        @Named("businessDetails")
        public var businessDetails: Bool?
        @Named("individualDetails")
        public var individualDetails: Bool?
        @Named("legalArrangementDetails")
        public var legalArrangementDetails: Bool?
        @Named("pciQuestionnaire")
        public var pciQuestionnaire: Bool?
        @Named("shareholderDetails")
        public var shareholderDetails: Bool?

        public init(
            bankDetails: Bool? = nil,
            businessDetails: Bool? = nil,
            individualDetails: Bool? = nil,
            legalArrangementDetails: Bool? = nil,
            pciQuestionnaire: Bool? = nil,
            shareholderDetails: Bool? = nil
        ) {
            self.bankDetails = bankDetails
            self.businessDetails = businessDetails
            self.individualDetails = individualDetails
            self.legalArrangementDetails = legalArrangementDetails
            self.pciQuestionnaire = pciQuestionnaire
            self.shareholderDetails = shareholderDetails
        }
    }
}
