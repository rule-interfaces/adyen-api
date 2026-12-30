import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Transfers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InterchangeData: Hashable, Sendable, JSON.Coded {
        public let type: Adyen.Transfers.InterchangeData.TypeValue
        @Named("interchangeAmount")
        public var interchangeAmount: Adyen.Transfers.Amount?
        @Named("interchangeRateIndicator")
        public var interchangeRateIndicator: String?

        public init(interchangeAmount: Adyen.Transfers.Amount? = nil, interchangeRateIndicator: String? = nil) {
            self.interchangeAmount = interchangeAmount
            self.interchangeRateIndicator = interchangeRateIndicator
            self.type = .interchangeData
        }

        private init(type: Adyen.Transfers.InterchangeData.TypeValue, interchangeAmount: Adyen.Transfers.Amount?, interchangeRateIndicator: String?) {
            self.type = type
            self.interchangeAmount = interchangeAmount
            self.interchangeRateIndicator = interchangeRateIndicator
        }
    }
}

extension Adyen.Transfers.InterchangeData.TypeValue {
    public var description: String { rawValue }
}

extension Adyen.Transfers.InterchangeData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case interchangeData
    }
}
