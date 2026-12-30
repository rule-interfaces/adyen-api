import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CheckoutBankTransferAction: Hashable, Sendable, JSON.Coded {
        public let type: Adyen.Checkout.CheckoutBankTransferAction.TypeValue
        @Named("accountNumber")
        public var accountNumber: String?
        @Named("bankCode")
        public var bankCode: String?
        public var beneficiary: String?
        public var bic: String?
        @Named("branchCode")
        public var branchCode: String?
        @Named("downloadUrl")
        public var downloadUrl: String?
        public var iban: String?
        @Named("paymentMethodType")
        public var paymentMethodType: String?
        public var reference: String?
        @Named("routingNumber")
        public var routingNumber: String?
        @Named("shopperEmail")
        public var shopperEmail: String?
        @Named("sortCode")
        public var sortCode: String?
        @Named("totalAmount")
        public var totalAmount: Adyen.Checkout.Amount?
        public var url: String?

        public init(
            accountNumber: String? = nil,
            bankCode: String? = nil,
            beneficiary: String? = nil,
            bic: String? = nil,
            branchCode: String? = nil,
            downloadUrl: String? = nil,
            iban: String? = nil,
            paymentMethodType: String? = nil,
            reference: String? = nil,
            routingNumber: String? = nil,
            shopperEmail: String? = nil,
            sortCode: String? = nil,
            totalAmount: Adyen.Checkout.Amount? = nil,
            url: String? = nil
        ) {
            self.accountNumber = accountNumber
            self.bankCode = bankCode
            self.beneficiary = beneficiary
            self.bic = bic
            self.branchCode = branchCode
            self.downloadUrl = downloadUrl
            self.iban = iban
            self.paymentMethodType = paymentMethodType
            self.reference = reference
            self.routingNumber = routingNumber
            self.shopperEmail = shopperEmail
            self.sortCode = sortCode
            self.totalAmount = totalAmount
            self.url = url
            self.type = .bankTransfer
        }

        private init(
            type: Adyen.Checkout.CheckoutBankTransferAction.TypeValue,
            accountNumber: String?,
            bankCode: String?,
            beneficiary: String?,
            bic: String?,
            branchCode: String?,
            downloadUrl: String?,
            iban: String?,
            paymentMethodType: String?,
            reference: String?,
            routingNumber: String?,
            shopperEmail: String?,
            sortCode: String?,
            totalAmount: Adyen.Checkout.Amount?,
            url: String?
        ) {
            self.type = type
            self.accountNumber = accountNumber
            self.bankCode = bankCode
            self.beneficiary = beneficiary
            self.bic = bic
            self.branchCode = branchCode
            self.downloadUrl = downloadUrl
            self.iban = iban
            self.paymentMethodType = paymentMethodType
            self.reference = reference
            self.routingNumber = routingNumber
            self.shopperEmail = shopperEmail
            self.sortCode = sortCode
            self.totalAmount = totalAmount
            self.url = url
        }
    }
}

extension Adyen.Checkout.CheckoutBankTransferAction.TypeValue {
    public var description: String { rawValue }
}

extension Adyen.Checkout.CheckoutBankTransferAction {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case bankTransfer
    }
}
