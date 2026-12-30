public import Adyen

extension Adyen {
    public enum Management {}
}

extension Adyen.Management {
    public typealias Failure = Adyen.Failure
}

extension Adyen.Management {
    public static var host: Adyen.Host { .management }
}
