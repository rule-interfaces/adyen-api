public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Adyen.Webhooks.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BankScoreSignalTriggeredData: Hashable, Sendable, JSON.Coded {
        @Named("accountHolder")
        public var accountHolder: Adyen.Webhooks.Configuration.ResourceReference?
        @Named("accountHolderStatus")
        public var accountHolderStatus: String?
        @Named("automatedActions")
        public var automatedActions: [String]?
        @Named("balancePlatform")
        public var balancePlatform: String?
        @Named("creationDate")
        public var creationDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var id: String?
        @Named("riskScore")
        public var riskScore: Int32?
        @Named("scoreSignalsTriggered")
        public var scoreSignalsTriggered: [String]?
        @Named("signalSourceTypes")
        public var signalSourceTypes: [String]?

        public init(
            accountHolder: Adyen.Webhooks.Configuration.ResourceReference? = nil,
            accountHolderStatus: String? = nil,
            automatedActions: [String]? = nil,
            balancePlatform: String? = nil,
            creationDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            id: String? = nil,
            riskScore: Int32? = nil,
            scoreSignalsTriggered: [String]? = nil,
            signalSourceTypes: [String]? = nil
        ) {
            self.accountHolder = accountHolder
            self.accountHolderStatus = accountHolderStatus
            self.automatedActions = automatedActions
            self.balancePlatform = balancePlatform
            self.creationDate = creationDate
            self.id = id
            self.riskScore = riskScore
            self.scoreSignalsTriggered = scoreSignalsTriggered
            self.signalSourceTypes = signalSourceTypes
        }
    }
}
