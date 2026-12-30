#if HTTPClient
    public import Adyen
    public import HTTP
    public import HTTP_Client
    public import IETF_RFC_3986
    public import IETF_RFC_9110

    extension Adyen {
        public static func origin(
            of host: Adyen.Host,
            in environment: Adyen.Environment
        ) throws(IETF.RFC.`3986`.Error) -> IETF.RFC.`3986`.URI {
            try IETF.RFC.`3986`.URI(host.address(in: environment))
        }

        public static func client(
            at origin: IETF.RFC.`3986`.URI,
            key: Adyen.Key,
            over client: HTTP.Client
        ) throws(IETF.RFC.`9110`.Field.Error) -> HTTP.Client {
            let client =
                client
                .origin(origin)
                .header(IETF.RFC.`9110`.Field(name: .init(unchecked: "X-API-Key"), value: try .init(key.secret)))
            guard origin.description.hasSuffix("-checkout-live.adyenpayments.com") else { return client }
            return client.prepared { request throws(HTTP.Client.Error) in
                guard let reference = request.target.reference, reference.hasPrefix("/v") else { return request }
                var request = request
                do {
                    request.target = .resource(try origin.resolve("/checkout\(reference)"))
                } catch {
                    throw .malformed
                }
                return request
            }
        }
    }
#endif
