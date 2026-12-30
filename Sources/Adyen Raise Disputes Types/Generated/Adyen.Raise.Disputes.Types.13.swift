import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Raise.Disputes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PatchableFraudInfo: Hashable, Sendable, JSON.Coded {
        @Named("cardDoesNotBelongToCardholder")
        public var cardDoesNotBelongToCardholder: Bool?
        @Named("cardWasCounterfeited")
        public var cardWasCounterfeited: Bool?
        @Named("descriptionOfIssue")
        public var descriptionOfIssue: String?
        @Named("reportOnly")
        public var reportOnly: Bool?

        public init(cardDoesNotBelongToCardholder: Bool? = nil, cardWasCounterfeited: Bool? = nil, descriptionOfIssue: String? = nil, reportOnly: Bool? = nil) {
            self.cardDoesNotBelongToCardholder = cardDoesNotBelongToCardholder
            self.cardWasCounterfeited = cardWasCounterfeited
            self.descriptionOfIssue = descriptionOfIssue
            self.reportOnly = reportOnly
        }
    }
}
