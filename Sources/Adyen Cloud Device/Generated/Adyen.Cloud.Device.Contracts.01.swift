public import Adyen_Cloud_Device_Types
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension AdyenCloudDeviceContracts.API.Merchants {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ConnectedDevices: ConnectedDevices.Interface, Sendable {
        public protocol Interface {
            func list(
                merchantAccount: String,
                _ query: AdyenCloudDeviceContracts.API.Merchants.ConnectedDevices.Request.ListQuery
            ) async throws(Adyen.Cloud.Device.Failure) -> Adyen.Cloud.Device.ConnectedDevicesResponse
        }
    }
}

extension AdyenCloudDeviceContracts.API.Merchants.ConnectedDevices: HTTP.Interface {}

extension AdyenCloudDeviceContracts.API.Merchants.ConnectedDevices.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/merchants"
        \.merchantAccount
        "connectedDevices"
        HTTP.Query.form(AdyenCloudDeviceContracts.API.Merchants.ConnectedDevices.Request.ListQuery.self)
    }
}

extension AdyenCloudDeviceContracts.API.Merchants.ConnectedDevices {
    public enum Request {}
}

extension AdyenCloudDeviceContracts.API.Merchants.ConnectedDevices.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var store: String?

        public init(store: String? = nil) {
            self.store = store
        }
    }
}
