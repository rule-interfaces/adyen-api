public import Adyen

extension Adyen.Session {
    public enum Authentication {}
}

extension Adyen.Session.Authentication {
    public typealias Failure = Adyen.Failure
}

extension Adyen.Session.Authentication {
    public static var host: Adyen.Host { .authentication }
}
