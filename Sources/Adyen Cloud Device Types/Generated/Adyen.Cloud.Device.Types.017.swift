import Coder_Macros
public import IETF_RFC_4648
public import JSON
import JSON_IETF_RFC_4648
public import JSON_Macros

extension Adyen.Cloud.Device {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InputUpdate: Hashable, Sendable, JSON.Coded {
        @Named("MessageReference")
        public var messageReference: Adyen.Cloud.Device.MessageReference
        @Named("OutputContent")
        public var outputContent: Adyen.Cloud.Device.OutputContent
        @Named("MenuEntry")
        public var menuEntry: [Adyen.Cloud.Device.MenuEntry]?
        @Named("OutputSignature")
        public var outputSignature: IETF.RFC.`4648`.Base64.Bytes?
        @Named("MinLength")
        public var minLength: Int64?
        @Named("MaxLength")
        public var maxLength: Int64?
        @Named("MaxDecimalLength")
        public var maxDecimalLength: Int64?

        public init(
            messageReference: Adyen.Cloud.Device.MessageReference,
            outputContent: Adyen.Cloud.Device.OutputContent,
            menuEntry: [Adyen.Cloud.Device.MenuEntry]? = nil,
            outputSignature: IETF.RFC.`4648`.Base64.Bytes? = nil,
            minLength: Int64? = nil,
            maxLength: Int64? = nil,
            maxDecimalLength: Int64? = nil
        ) {
            self.messageReference = messageReference
            self.outputContent = outputContent
            self.menuEntry = menuEntry
            self.outputSignature = outputSignature
            self.minLength = minLength
            self.maxLength = maxLength
            self.maxDecimalLength = maxDecimalLength
        }
    }
}
