import Coder_Macros
public import IETF_RFC_4648
public import JSON
import JSON_IETF_RFC_4648
public import JSON_Macros

extension Adyen.Cloud.Device {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CardReaderAPDUResponse: Hashable, Sendable, JSON.Coded {
        @Named("Response")
        public var response: Adyen.Cloud.Device.Response
        @Named("CardStatusWords")
        public var cardStatusWords: IETF.RFC.`4648`.Base64.Bytes
        @Named("APDUData")
        public var apduData: IETF.RFC.`4648`.Base64.Bytes?

        public init(response: Adyen.Cloud.Device.Response, cardStatusWords: IETF.RFC.`4648`.Base64.Bytes, apduData: IETF.RFC.`4648`.Base64.Bytes? = nil) {
            self.response = response
            self.cardStatusWords = cardStatusWords
            self.apduData = apduData
        }
    }
}
