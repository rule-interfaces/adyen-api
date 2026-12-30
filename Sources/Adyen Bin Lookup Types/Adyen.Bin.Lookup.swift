public import Adyen

extension Adyen.Bin {
    public enum Lookup {}
}

extension Adyen.Bin.Lookup {
    public typealias Failure = Adyen.Failure
}

extension Adyen.Bin.Lookup {
    public static var host: Adyen.Host { .payment }
}
