public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AndroidAppsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Adyen.Management.AndroidApp]?

        public init(data: [Adyen.Management.AndroidApp]? = nil) {
            self.data = data
        }
    }
}

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UploadAndroidAppResponse: Hashable, Sendable, JSON.Coded {
        public var id: String?

        public init(id: String? = nil) {
            self.id = id
        }
    }
}
