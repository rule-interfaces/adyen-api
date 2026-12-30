import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AssociationFinaliseResponse: Hashable, Sendable, JSON.Coded {
        public let type: Adyen.Configuration.AssociationFinaliseResponse.TypeValue
        @Named("deviceId")
        public var deviceId: String?
        public var ids: [String]?

        public init(deviceId: String? = nil, ids: [String]? = nil) {
            self.deviceId = deviceId
            self.ids = ids
            self.type = .paymentInstrument
        }

        private init(type: Adyen.Configuration.AssociationFinaliseResponse.TypeValue, deviceId: String?, ids: [String]?) {
            self.type = type
            self.deviceId = deviceId
            self.ids = ids
        }
    }
}

extension Adyen.Configuration.AssociationFinaliseResponse.TypeValue {
    public var description: String { rawValue }
}

extension Adyen.Configuration.AssociationFinaliseResponse {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case paymentInstrument = "PAYMENT_INSTRUMENT"
    }
}
