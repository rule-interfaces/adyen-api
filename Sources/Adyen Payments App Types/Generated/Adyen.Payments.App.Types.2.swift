public import Coder
import Coder_Macros
public import Email
import Email_JSON
public import JSON
public import JSON_Macros

extension Adyen.Payments.App {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubMerchantData: Hashable, Sendable, JSON.Coded {
        @Named("displayName")
        public var displayName: String
        public var id: String
        public var mcc: String
        public var name: String
        public var city: String?
        public var country: String?
        public var email: Coder::Coder.Text<Email::Email.Address>?
        @Named("phoneNumber")
        public var phoneNumber: String?
        @Named("postalCode")
        public var postalCode: String?
        public var state: String?
        public var street: String?
        @Named("taxId")
        public var taxId: String?

        public init(
            displayName: String,
            id: String,
            mcc: String,
            name: String,
            city: String? = nil,
            country: String? = nil,
            email: Coder::Coder.Text<Email::Email.Address>? = nil,
            phoneNumber: String? = nil,
            postalCode: String? = nil,
            state: String? = nil,
            street: String? = nil,
            taxId: String? = nil
        ) {
            self.displayName = displayName
            self.id = id
            self.mcc = mcc
            self.name = name
            self.city = city
            self.country = country
            self.email = email
            self.phoneNumber = phoneNumber
            self.postalCode = postalCode
            self.state = state
            self.street = street
            self.taxId = taxId
        }
    }
}
