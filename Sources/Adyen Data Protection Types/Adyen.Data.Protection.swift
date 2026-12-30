public import Adyen

extension Adyen.Data {
    public enum Protection {}
}

extension Adyen.Data.Protection {
    public typealias Failure = Adyen.Failure
}

extension Adyen.Data.Protection {
    public static var host: Adyen.Host { .customerArea }
}
