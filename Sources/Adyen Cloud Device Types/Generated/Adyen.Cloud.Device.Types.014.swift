public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import IETF_RFC_4648
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_4648
public import JSON_Macros

extension Adyen.Cloud.Device {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventNotification: Hashable, Sendable, JSON.Coded {
        @Named("TimeStamp")
        public var timeStamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("EventToNotify")
        public var eventToNotify: Adyen.Cloud.Device.EventNotification.EventToNotify
        @Named("EventDetails")
        public var eventDetails: String?
        @Named("RejectedMessage")
        public var rejectedMessage: IETF.RFC.`4648`.Base64.Bytes?
        @Named("MaintenanceRequiredFlag")
        public var maintenanceRequiredFlag: Bool?
        @Named("DisplayOutput")
        public var displayOutput: [Adyen.Cloud.Device.DisplayOutput]?

        public init(
            timeStamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            eventToNotify: Adyen.Cloud.Device.EventNotification.EventToNotify,
            eventDetails: String? = nil,
            rejectedMessage: IETF.RFC.`4648`.Base64.Bytes? = nil,
            maintenanceRequiredFlag: Bool? = nil,
            displayOutput: [Adyen.Cloud.Device.DisplayOutput]? = nil
        ) {
            self.timeStamp = timeStamp
            self.eventToNotify = eventToNotify
            self.eventDetails = eventDetails
            self.rejectedMessage = rejectedMessage
            self.maintenanceRequiredFlag = maintenanceRequiredFlag
            self.displayOutput = displayOutput
        }
    }
}

extension Adyen.Cloud.Device.EventNotification.EventToNotify {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BeginMaintenance": .beginMaintenance
            case "EndMaintenance": .endMaintenance
            case "Shutdown": .shutdown
            case "Initialised": .initialised
            case "OutOfOrder": .outOfOrder
            case "Completed": .completed
            case "Abort": .abort
            case "SaleWakeUp": .saleWakeUp
            case "SaleAdmin": .saleAdmin
            case "CustomerLanguage": .customerLanguage
            case "KeyPressed": .keyPressed
            case "SecurityAlarm": .securityAlarm
            case "StopAssistance": .stopAssistance
            case "CardInserted": .cardInserted
            case "CardRemoved": .cardRemoved
            case "Reject": .reject
            case "UseAnotherCardForPreauth": .useAnotherCardForPreauth
            case "ScanBarcodeResult": .scanBarcodeResult
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .beginMaintenance: "BeginMaintenance"
        case .endMaintenance: "EndMaintenance"
        case .shutdown: "Shutdown"
        case .initialised: "Initialised"
        case .outOfOrder: "OutOfOrder"
        case .completed: "Completed"
        case .abort: "Abort"
        case .saleWakeUp: "SaleWakeUp"
        case .saleAdmin: "SaleAdmin"
        case .customerLanguage: "CustomerLanguage"
        case .keyPressed: "KeyPressed"
        case .securityAlarm: "SecurityAlarm"
        case .stopAssistance: "StopAssistance"
        case .cardInserted: "CardInserted"
        case .cardRemoved: "CardRemoved"
        case .reject: "Reject"
        case .useAnotherCardForPreauth: "UseAnotherCardForPreauth"
        case .scanBarcodeResult: "ScanBarcodeResult"
        case .other(let value): value
        }
    }
}

extension Adyen.Cloud.Device.EventNotification {
    public enum EventToNotify: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case beginMaintenance
        case endMaintenance
        case shutdown
        case initialised
        case outOfOrder
        case completed
        case abort
        case saleWakeUp
        case saleAdmin
        case customerLanguage
        case keyPressed
        case securityAlarm
        case stopAssistance
        case cardInserted
        case cardRemoved
        case reject
        case useAnotherCardForPreauth
        case scanBarcodeResult
        case other(String)
    }
}
