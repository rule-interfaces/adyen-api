public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Adyen.Webhooks.Platforms {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BeneficiarySetupNotificationContent: Hashable, Sendable, JSON.Coded {
        @Named("destinationAccountCode")
        public var destinationAccountCode: String?
        @Named("destinationAccountHolderCode")
        public var destinationAccountHolderCode: String?
        @Named("invalidFields")
        public var invalidFields: [Adyen.Webhooks.Platforms.ErrorFieldType]?
        @Named("merchantReference")
        public var merchantReference: String?
        @Named("sourceAccountCode")
        public var sourceAccountCode: String?
        @Named("sourceAccountHolderCode")
        public var sourceAccountHolderCode: String?
        @Named("transferDate")
        public var transferDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            destinationAccountCode: String? = nil,
            destinationAccountHolderCode: String? = nil,
            invalidFields: [Adyen.Webhooks.Platforms.ErrorFieldType]? = nil,
            merchantReference: String? = nil,
            sourceAccountCode: String? = nil,
            sourceAccountHolderCode: String? = nil,
            transferDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.destinationAccountCode = destinationAccountCode
            self.destinationAccountHolderCode = destinationAccountHolderCode
            self.invalidFields = invalidFields
            self.merchantReference = merchantReference
            self.sourceAccountCode = sourceAccountCode
            self.sourceAccountHolderCode = sourceAccountHolderCode
            self.transferDate = transferDate
        }
    }
}
