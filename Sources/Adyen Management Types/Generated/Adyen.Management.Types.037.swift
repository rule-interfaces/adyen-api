import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Passcodes: Hashable, Sendable, JSON.Coded {
        @Named("adminMenuPin")
        public var adminMenuPin: String?
        @Named("refundPin")
        public var refundPin: String?
        @Named("screenLockEnabled")
        public var screenLockEnabled: Bool?
        @Named("screenLockPin")
        public var screenLockPin: String?
        @Named("txMenuPin")
        public var txMenuPin: String?

        public init(adminMenuPin: String? = nil, refundPin: String? = nil, screenLockEnabled: Bool? = nil, screenLockPin: String? = nil, txMenuPin: String? = nil) {
            self.adminMenuPin = adminMenuPin
            self.refundPin = refundPin
            self.screenLockEnabled = screenLockEnabled
            self.screenLockPin = screenLockPin
            self.txMenuPin = txMenuPin
        }
    }
}

extension Adyen.Management.Passcodes: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "adminMenuPin": adminMenuPin.map { _ in "hidden" } as Any,
                "refundPin": refundPin.map { _ in "hidden" } as Any,
                "screenLockEnabled": screenLockEnabled as Any,
                "screenLockPin": screenLockPin.map { _ in "hidden" } as Any,
                "txMenuPin": txMenuPin.map { _ in "hidden" } as Any,
            ],
            displayStyle: .struct
        )
    }
}
