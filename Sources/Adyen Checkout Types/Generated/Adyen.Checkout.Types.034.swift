import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FundRecipient: Hashable, Sendable, JSON.Coded {
        @Named("IBAN")
        public var iban: String?
        @Named("billingAddress")
        public var billingAddress: Adyen.Checkout.Address?
        @Named("paymentMethod")
        public var paymentMethod: Adyen.Checkout.CardDetails?
        @Named("shopperEmail")
        public var shopperEmail: String?
        @Named("shopperName")
        public var shopperName: Adyen.Checkout.Name?
        @Named("shopperReference")
        public var shopperReference: String?
        @Named("storedPaymentMethodId")
        public var storedPaymentMethodId: String?
        @Named("subMerchant")
        public var subMerchant: Adyen.Checkout.SubMerchant?
        @Named("telephoneNumber")
        public var telephoneNumber: String?
        @Named("walletIdentifier")
        public var walletIdentifier: String?
        @Named("walletOwnerTaxId")
        public var walletOwnerTaxId: String?
        @Named("walletPurpose")
        public var walletPurpose: Adyen.Checkout.FundRecipient.WalletPurpose?

        @inline(never)
        public init(
            iban: String? = nil,
            billingAddress: Adyen.Checkout.Address? = nil,
            paymentMethod: Adyen.Checkout.CardDetails? = nil,
            shopperEmail: String? = nil,
            shopperName: Adyen.Checkout.Name? = nil,
            shopperReference: String? = nil,
            storedPaymentMethodId: String? = nil,
            subMerchant: Adyen.Checkout.SubMerchant? = nil,
            telephoneNumber: String? = nil,
            walletIdentifier: String? = nil,
            walletOwnerTaxId: String? = nil,
            walletPurpose: Adyen.Checkout.FundRecipient.WalletPurpose? = nil
        ) {
            self.iban = iban
            self.billingAddress = billingAddress
            self.paymentMethod = paymentMethod
            self.shopperEmail = shopperEmail
            self.shopperName = shopperName
            self.shopperReference = shopperReference
            self.storedPaymentMethodId = storedPaymentMethodId
            self.subMerchant = subMerchant
            self.telephoneNumber = telephoneNumber
            self.walletIdentifier = walletIdentifier
            self.walletOwnerTaxId = walletOwnerTaxId
            self.walletPurpose = walletPurpose
        }
    }
}

extension Adyen.Checkout.FundRecipient.WalletPurpose {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "identifiedBoleto": .identifiedBoleto
            case "transferDifferentWallet": .transferDifferentWallet
            case "transferOwnWallet": .transferOwnWallet
            case "transferSameWallet": .transferSameWallet
            case "unidentifiedBoleto": .unidentifiedBoleto
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .identifiedBoleto: "identifiedBoleto"
        case .transferDifferentWallet: "transferDifferentWallet"
        case .transferOwnWallet: "transferOwnWallet"
        case .transferSameWallet: "transferSameWallet"
        case .unidentifiedBoleto: "unidentifiedBoleto"
        case .other(let value): value
        }
    }
}

extension Adyen.Checkout.FundRecipient {
    public enum WalletPurpose: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case identifiedBoleto
        case transferDifferentWallet
        case transferOwnWallet
        case transferSameWallet
        case unidentifiedBoleto
        case other(String)
    }
}
