import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Cloud.Device {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CheckData: Hashable, Sendable, JSON.Coded {
        @Named("BankID")
        public var bankId: String?
        @Named("AccountNumber")
        public var accountNumber: String?
        @Named("CheckNumber")
        public var checkNumber: String?
        @Named("TrackData")
        public var trackData: Adyen.Cloud.Device.TrackData?
        @Named("CheckCardNumber")
        public var checkCardNumber: String?
        @Named("TypeCode")
        public var typeCode: Adyen.Cloud.Device.CheckData.TypeCode?
        @Named("Country")
        public var country: String?

        public init(
            bankId: String? = nil,
            accountNumber: String? = nil,
            checkNumber: String? = nil,
            trackData: Adyen.Cloud.Device.TrackData? = nil,
            checkCardNumber: String? = nil,
            typeCode: Adyen.Cloud.Device.CheckData.TypeCode? = nil,
            country: String? = nil
        ) {
            self.bankId = bankId
            self.accountNumber = accountNumber
            self.checkNumber = checkNumber
            self.trackData = trackData
            self.checkCardNumber = checkCardNumber
            self.typeCode = typeCode
            self.country = country
        }
    }
}

extension Adyen.Cloud.Device.CheckData.TypeCode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Personal": .personal
            case "Company": .company
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .personal: "Personal"
        case .company: "Company"
        case .other(let value): value
        }
    }
}

extension Adyen.Cloud.Device.CheckData {
    public enum TypeCode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case personal
        case company
        case other(String)
    }
}

extension Adyen.Cloud.Device.CheckData: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "bankId": bankId as Any,
                "accountNumber": accountNumber as Any,
                "checkNumber": checkNumber as Any,
                "trackData": trackData.map { _ in "hidden" } as Any,
                "checkCardNumber": checkCardNumber.map { _ in "hidden" } as Any,
                "typeCode": typeCode as Any,
                "country": country as Any,
            ],
            displayStyle: .struct
        )
    }
}
