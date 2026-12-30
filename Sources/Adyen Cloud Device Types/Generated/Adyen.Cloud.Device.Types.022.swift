import Coder_Macros
public import IETF_RFC_4648
public import JSON
import JSON_IETF_RFC_4648
public import JSON_Macros

extension Adyen.Cloud.Device {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CardReaderAPDURequest: Hashable, Sendable, JSON.Coded {
        @Named("APDUClass")
        public var apduClass: IETF.RFC.`4648`.Base64.Bytes
        @Named("APDUInstruction")
        public var apduInstruction: IETF.RFC.`4648`.Base64.Bytes
        @Named("APDUPar1")
        public var apduPar1: IETF.RFC.`4648`.Base64.Bytes
        @Named("APDUPar2")
        public var apduPar2: IETF.RFC.`4648`.Base64.Bytes
        @Named("APDUData")
        public var apduData: IETF.RFC.`4648`.Base64.Bytes?
        @Named("APDUExpectedLength")
        public var apduExpectedLength: IETF.RFC.`4648`.Base64.Bytes?

        public init(
            apduClass: IETF.RFC.`4648`.Base64.Bytes,
            apduInstruction: IETF.RFC.`4648`.Base64.Bytes,
            apduPar1: IETF.RFC.`4648`.Base64.Bytes,
            apduPar2: IETF.RFC.`4648`.Base64.Bytes,
            apduData: IETF.RFC.`4648`.Base64.Bytes? = nil,
            apduExpectedLength: IETF.RFC.`4648`.Base64.Bytes? = nil
        ) {
            self.apduClass = apduClass
            self.apduInstruction = apduInstruction
            self.apduPar1 = apduPar1
            self.apduPar2 = apduPar2
            self.apduData = apduData
            self.apduExpectedLength = apduExpectedLength
        }
    }
}
