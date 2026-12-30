import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Cloud.Device {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransactionStatusResponse: Hashable, Sendable, JSON.Coded {
        @Named("Response")
        public var response: Adyen.Cloud.Device.Response
        @Named("MessageReference")
        public var messageReference: Adyen.Cloud.Device.MessageReference?
        @Named("RepeatedMessageResponse")
        public var repeatedMessageResponse: Adyen.Cloud.Device.RepeatedMessageResponse?

        public init(response: Adyen.Cloud.Device.Response, messageReference: Adyen.Cloud.Device.MessageReference? = nil, repeatedMessageResponse: Adyen.Cloud.Device.RepeatedMessageResponse? = nil) {
            self.response = response
            self.messageReference = messageReference
            self.repeatedMessageResponse = repeatedMessageResponse
        }
    }
}
