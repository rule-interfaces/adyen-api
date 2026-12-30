import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Payments.App {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentsAppDto: Hashable, Sendable, JSON.Coded {
        @Named("installationId")
        public var installationId: String
        @Named("merchantAccountCode")
        public var merchantAccountCode: String
        public var status: String
        @Named("merchantStoreCode")
        public var merchantStoreCode: String?

        public init(installationId: String, merchantAccountCode: String, status: String, merchantStoreCode: String? = nil) {
            self.installationId = installationId
            self.merchantAccountCode = merchantAccountCode
            self.status = status
            self.merchantStoreCode = merchantStoreCode
        }
    }
}
