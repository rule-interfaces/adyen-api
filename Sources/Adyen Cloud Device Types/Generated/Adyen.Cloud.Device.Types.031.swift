import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Cloud.Device {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LoyaltyAccountReq: Hashable, Sendable, JSON.Coded {
        @Named("CardAcquisitionReference")
        public var cardAcquisitionReference: Adyen.Cloud.Device.TransactionIDType?
        @Named("LoyaltyAccountID")
        public var loyaltyAccountId: Adyen.Cloud.Device.LoyaltyAccountID?

        public init(cardAcquisitionReference: Adyen.Cloud.Device.TransactionIDType? = nil, loyaltyAccountId: Adyen.Cloud.Device.LoyaltyAccountID? = nil) {
            self.cardAcquisitionReference = cardAcquisitionReference
            self.loyaltyAccountId = loyaltyAccountId
        }
    }
}
