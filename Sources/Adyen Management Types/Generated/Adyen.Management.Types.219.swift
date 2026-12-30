import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DinersResponseInfo: Hashable, Sendable, JSON.Coded {
        @Named("midNumber")
        public var midNumber: String?
        @Named("reuseMidNumber")
        public var reuseMidNumber: Bool?
        @Named("serviceLevel")
        public var serviceLevel: String?
        @Named("transactionDescription")
        public var transactionDescription: Adyen.Management.TransactionDescriptionResponseInfo?

        public init(midNumber: String? = nil, reuseMidNumber: Bool? = nil, serviceLevel: String? = nil, transactionDescription: Adyen.Management.TransactionDescriptionResponseInfo? = nil) {
            self.midNumber = midNumber
            self.reuseMidNumber = reuseMidNumber
            self.serviceLevel = serviceLevel
            self.transactionDescription = transactionDescription
        }
    }
}
