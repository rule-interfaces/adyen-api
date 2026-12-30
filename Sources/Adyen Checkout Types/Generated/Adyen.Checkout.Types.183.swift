public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LevelTwoThree: Hashable, Sendable, JSON.Coded {
        @Named("customerReferenceNumber")
        public var customerReferenceNumber: String?
        public var destination: Adyen.Checkout.Destination?
        @Named("dutyAmount")
        public var dutyAmount: Int64?
        @Named("freightAmount")
        public var freightAmount: Int64?
        @Named("itemDetailLines")
        public var itemDetailLines: [Adyen.Checkout.ItemDetailLine]?
        @Named("orderDate")
        public var orderDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        @Named("shipFromPostalCode")
        public var shipFromPostalCode: String?
        @Named("totalTaxAmount")
        public var totalTaxAmount: Int64?

        public init(
            customerReferenceNumber: String? = nil,
            destination: Adyen.Checkout.Destination? = nil,
            dutyAmount: Int64? = nil,
            freightAmount: Int64? = nil,
            itemDetailLines: [Adyen.Checkout.ItemDetailLine]? = nil,
            orderDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            shipFromPostalCode: String? = nil,
            totalTaxAmount: Int64? = nil
        ) {
            self.customerReferenceNumber = customerReferenceNumber
            self.destination = destination
            self.dutyAmount = dutyAmount
            self.freightAmount = freightAmount
            self.itemDetailLines = itemDetailLines
            self.orderDate = orderDate
            self.shipFromPostalCode = shipFromPostalCode
            self.totalTaxAmount = totalTaxAmount
        }
    }
}
