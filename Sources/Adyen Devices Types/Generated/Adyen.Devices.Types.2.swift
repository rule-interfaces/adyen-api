public import JSON
public import JSON_Macros

extension Adyen.Devices {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListDevicesLinks: Hashable, Sendable, JSON.Coded {
        public var first: Adyen.Devices.ListDevicesLinksElement
        public var `self`: Adyen.Devices.ListDevicesLinksElement
        public var next: Adyen.Devices.ListDevicesLinksElement?

        public init(first: Adyen.Devices.ListDevicesLinksElement, self _self: Adyen.Devices.ListDevicesLinksElement, next: Adyen.Devices.ListDevicesLinksElement? = nil) {
            self.first = first
            self.`self` = _self
            self.next = next
        }
    }
}
