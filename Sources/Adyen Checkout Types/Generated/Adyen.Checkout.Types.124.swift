import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ThirdPartyTokenRedundancyInfo: Hashable, Sendable, JSON.Coded {
        @Named("requestTemplateCode")
        public var requestTemplateCode: String
        @Named("requestParameters")
        public var requestParameters: [String: String]?

        public init(requestTemplateCode: String, requestParameters: [String: String]? = nil) {
            self.requestTemplateCode = requestTemplateCode
            self.requestParameters = requestParameters
        }
    }
}
