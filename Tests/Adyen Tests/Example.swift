import Byte
import JSON

enum Example {}

extension Example {
    private static func written<Value: JSON.Coded & Equatable>(_ value: Value) throws -> [UInt8] {
        var written: [UInt8] = []
        try Value.coder.serialize(value, into: &written)
        return written
    }

    private static func read<Value: JSON.Coded & Equatable>(_ type: Value.Type, _ text: Swift::String) throws -> Value {
        let sent = text.utf8.map(Byte.init(bitPattern:))
        return try Value.coder.parse(sent.span)
    }

    static func roundTrips<Value: JSON.Coded & Equatable>(_ type: Value.Type, _ text: Swift::String) throws -> Bool {
        let value = try read(type, text)
        return try read(type, Swift::String(decoding: written(value), as: UTF8.self)) == value
    }

    static func keeps<Value: JSON.Coded & Equatable>(_ type: Value.Type, _ text: Swift::String) throws -> Bool {
        let value = try read(type, text)
        let given = try JSON.parse(text).serialize(keys: .sorted)
        return try JSON.parse(Swift::String(decoding: written(value), as: UTF8.self)).serialize(keys: .sorted) == given
    }
}
