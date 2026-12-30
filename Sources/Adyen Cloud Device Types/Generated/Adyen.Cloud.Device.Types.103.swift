import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Cloud.Device {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SensitiveCardData: Hashable, Sendable, JSON.Coded {
        @Named("PAN")
        public var pan: String?
        @Named("CardSeqNumb")
        public var cardSeqNumb: String?
        @Named("ExpiryDate")
        public var expiryDate: String?
        @Named("TrackData")
        public var trackData: [Adyen.Cloud.Device.TrackData]?

        public init(pan: String? = nil, cardSeqNumb: String? = nil, expiryDate: String? = nil, trackData: [Adyen.Cloud.Device.TrackData]? = nil) {
            self.pan = pan
            self.cardSeqNumb = cardSeqNumb
            self.expiryDate = expiryDate
            self.trackData = trackData
        }
    }
}

extension Adyen.Cloud.Device.SensitiveCardData: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "pan": pan.map { _ in "hidden" } as Any,
                "cardSeqNumb": cardSeqNumb as Any,
                "expiryDate": expiryDate as Any,
                "trackData": trackData as Any,
            ],
            displayStyle: .struct
        )
    }
}
