import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Platforms.Onboarding {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShowPages: Hashable, Sendable, JSON.Coded {
        @Named("bankDetailsSummaryPage")
        public var bankDetailsSummaryPage: Bool?
        @Named("bankVerificationPage")
        public var bankVerificationPage: Bool?
        @Named("businessDetailsSummaryPage")
        public var businessDetailsSummaryPage: Bool?
        @Named("checksOverviewPage")
        public var checksOverviewPage: Bool?
        @Named("individualDetailsSummaryPage")
        public var individualDetailsSummaryPage: Bool?
        @Named("legalArrangementsDetailsSummaryPage")
        public var legalArrangementsDetailsSummaryPage: Bool?
        @Named("manualBankAccountPage")
        public var manualBankAccountPage: Bool?
        @Named("shareholderDetailsSummaryPage")
        public var shareholderDetailsSummaryPage: Bool?
        @Named("welcomePage")
        public var welcomePage: Bool?

        public init(
            bankDetailsSummaryPage: Bool? = nil,
            bankVerificationPage: Bool? = nil,
            businessDetailsSummaryPage: Bool? = nil,
            checksOverviewPage: Bool? = nil,
            individualDetailsSummaryPage: Bool? = nil,
            legalArrangementsDetailsSummaryPage: Bool? = nil,
            manualBankAccountPage: Bool? = nil,
            shareholderDetailsSummaryPage: Bool? = nil,
            welcomePage: Bool? = nil
        ) {
            self.bankDetailsSummaryPage = bankDetailsSummaryPage
            self.bankVerificationPage = bankVerificationPage
            self.businessDetailsSummaryPage = businessDetailsSummaryPage
            self.checksOverviewPage = checksOverviewPage
            self.individualDetailsSummaryPage = individualDetailsSummaryPage
            self.legalArrangementsDetailsSummaryPage = legalArrangementsDetailsSummaryPage
            self.manualBankAccountPage = manualBankAccountPage
            self.shareholderDetailsSummaryPage = shareholderDetailsSummaryPage
            self.welcomePage = welcomePage
        }
    }
}
