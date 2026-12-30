public import Adyen_Devices_Types
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension AdyenDevicesContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Devices: Devices.Interface, Sendable {
        public protocol Interface {
            func list(_ query: AdyenDevicesContracts.API.Devices.Request.ListQuery) async throws(Adyen.Devices.Failure) -> Adyen.Devices.ListDevicesResponse
        }
    }
}

extension AdyenDevicesContracts.API.Devices: HTTP.Interface {}

extension AdyenDevicesContracts.API.Devices.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/devices"
        HTTP.Query.form(AdyenDevicesContracts.API.Devices.Request.ListQuery.self)
    }
}

extension AdyenDevicesContracts.API.Devices {
    public enum Request {}
}

extension AdyenDevicesContracts.API.Devices.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("merchantIds")
        public var merchantIds: String?
        @Named("storeIds")
        public var storeIds: String?
        public var type: AdyenDevicesContracts.API.Devices.Request.ListQuery.TypeValue?
        public var cursor: String?
        @Named("pageSize")
        public var pageSize: Int32?

        public init(merchantIds: String? = nil, storeIds: String? = nil, type: AdyenDevicesContracts.API.Devices.Request.ListQuery.TypeValue? = nil, cursor: String? = nil, pageSize: Int32? = nil) {
            self.merchantIds = merchantIds
            self.storeIds = storeIds
            self.type = type
            self.cursor = cursor
            self.pageSize = pageSize
        }
    }
}

extension AdyenDevicesContracts.API.Devices.Request.ListQuery.TypeValue {
    public var description: String { rawValue }
}

extension AdyenDevicesContracts.API.Devices.Request.ListQuery {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case terminal
        case softpos
    }
}
