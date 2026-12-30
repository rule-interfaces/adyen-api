import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Cloud.Device {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AbortRequest: Hashable, Sendable, JSON.Coded {
        @Named("MessageReference")
        public var messageReference: Adyen.Cloud.Device.MessageReference
        @Named("AbortReason")
        public var abortReason: String
        @Named("DisplayOutput")
        public var displayOutput: Adyen.Cloud.Device.DisplayOutput?

        public init(messageReference: Adyen.Cloud.Device.MessageReference, abortReason: String, displayOutput: Adyen.Cloud.Device.DisplayOutput? = nil) {
            self.messageReference = messageReference
            self.abortReason = abortReason
            self.displayOutput = displayOutput
        }
    }
}
