import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Signature: Hashable, Sendable, JSON.Coded {
        @Named("askSignatureOnScreen")
        public var askSignatureOnScreen: Bool?
        @Named("deviceName")
        public var deviceName: String?
        @Named("deviceSlogan")
        public var deviceSlogan: String?
        @Named("skipSignature")
        public var skipSignature: Bool?

        public init(askSignatureOnScreen: Bool? = nil, deviceName: String? = nil, deviceSlogan: String? = nil, skipSignature: Bool? = nil) {
            self.askSignatureOnScreen = askSignatureOnScreen
            self.deviceName = deviceName
            self.deviceSlogan = deviceSlogan
            self.skipSignature = skipSignature
        }
    }
}
