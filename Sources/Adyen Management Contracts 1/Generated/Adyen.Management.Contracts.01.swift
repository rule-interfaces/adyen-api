public import Adyen_Management_Types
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

extension AdyenManagementContracts1.Companies {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AndroidApps: AndroidApps.Interface, Sendable {
        public protocol Interface {
            func list(companyId: String, _ query: AdyenManagementContracts1.Companies.AndroidApps.Request.ListQuery) async throws(Adyen.Management.Failure) -> Adyen.Management.AndroidAppsResponse
            func create(companyId: String) async throws(Adyen.Management.Failure) -> Adyen.Management.UploadAndroidAppResponse
            func get(companyId: String, id: String) async throws(Adyen.Management.Failure) -> Adyen.Management.AndroidApp
            func update(companyId: String, id: String) async throws(Adyen.Management.Failure) -> Adyen.Management.ReprocessAndroidAppResponse
        }
    }
}

extension AdyenManagementContracts1.Companies.AndroidApps: HTTP.Interface {}

extension AdyenManagementContracts1.Companies.AndroidApps.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/companies"
        \.companyId
        "androidApps"
        HTTP.Query.form(AdyenManagementContracts1.Companies.AndroidApps.Request.ListQuery.self)
    }
}

extension AdyenManagementContracts1.Companies.AndroidApps.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/companies"
        \.companyId
        "androidApps"
    }
}

extension AdyenManagementContracts1.Companies.AndroidApps.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/companies"
        \.companyId
        "androidApps"
        \.id
    }
}

extension AdyenManagementContracts1.Companies.AndroidApps.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v3/companies"
        \.companyId
        "androidApps"
        \.id
    }
}

extension AdyenManagementContracts1.Companies.AndroidApps {
    public enum Request {}
}

extension AdyenManagementContracts1.Companies.AndroidApps.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("pageNumber")
        public var pageNumber: Int32?
        @Named("pageSize")
        public var pageSize: Int32?
        @Named("packageName")
        public var packageName: String?
        @Named("versionCode")
        public var versionCode: Int32?

        public init(pageNumber: Int32? = nil, pageSize: Int32? = nil, packageName: String? = nil, versionCode: Int32? = nil) {
            self.pageNumber = pageNumber
            self.pageSize = pageSize
            self.packageName = packageName
            self.versionCode = versionCode
        }
    }
}
