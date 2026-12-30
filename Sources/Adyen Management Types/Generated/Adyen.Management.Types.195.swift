import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TestOutput: Hashable, Sendable, JSON.Coded {
        public var status: String
        @Named("merchantId")
        public var merchantId: String?
        public var output: String?
        @Named("requestSent")
        public var requestSent: String?
        @Named("responseCode")
        public var responseCode: String?
        @Named("responseTime")
        public var responseTime: String?

        public init(status: String, merchantId: String? = nil, output: String? = nil, requestSent: String? = nil, responseCode: String? = nil, responseTime: String? = nil) {
            self.status = status
            self.merchantId = merchantId
            self.output = output
            self.requestSent = requestSent
            self.responseCode = responseCode
            self.responseTime = responseTime
        }
    }
}
