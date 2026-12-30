import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Cloud.Device {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RepeatedMessageResponse: Hashable, Sendable, JSON.Coded {
        @Named("MessageHeader")
        public var messageHeader: Adyen.Cloud.Device.MessageHeader
        @Named("RepeatedResponseMessageBody")
        public var repeatedResponseMessageBody: Adyen.Cloud.Device.Indirect<Adyen.Cloud.Device.RepeatedResponseMessageBody>

        public init(messageHeader: Adyen.Cloud.Device.MessageHeader, repeatedResponseMessageBody: Adyen.Cloud.Device.Indirect<Adyen.Cloud.Device.RepeatedResponseMessageBody>) {
            self.messageHeader = messageHeader
            self.repeatedResponseMessageBody = repeatedResponseMessageBody
        }
    }
}
