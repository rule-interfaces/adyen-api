import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Transfers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InterchangeData: Hashable, Sendable, JSON.Coded {
        public let type: Adyen.Webhooks.Transfers.InterchangeData.TypeValue
        @Named("interchangeAmount")
        public var interchangeAmount: Adyen.Webhooks.Transfers.Amount?
        @Named("interchangeRateIndicator")
        public var interchangeRateIndicator: String?

        public init(interchangeAmount: Adyen.Webhooks.Transfers.Amount? = nil, interchangeRateIndicator: String? = nil) {
            self.interchangeAmount = interchangeAmount
            self.interchangeRateIndicator = interchangeRateIndicator
            self.type = .interchangeData
        }

        private init(type: Adyen.Webhooks.Transfers.InterchangeData.TypeValue, interchangeAmount: Adyen.Webhooks.Transfers.Amount?, interchangeRateIndicator: String?) {
            self.type = type
            self.interchangeAmount = interchangeAmount
            self.interchangeRateIndicator = interchangeRateIndicator
        }
    }
}

extension Adyen.Webhooks.Transfers.InterchangeData.TypeValue {
    public var description: String { rawValue }
}

extension Adyen.Webhooks.Transfers.InterchangeData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case interchangeData
    }
}
