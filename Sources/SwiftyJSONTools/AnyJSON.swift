//
//  AnyJSON.swift
//  SwiftyJSONTools
//
//  Created by Peter Liddle on 11/25/25.
//

import Foundation

public enum AnyJSON: Codable {
    case object([String: AnyJSON])
    case array([AnyJSON])
    case string(String)
    case number(Double)
    case bool(Bool)
    case null

    public init(from decoder: Decoder) throws {
        let container = try decoder.singleValueContainer()

        if container.decodeNil() {
            self = .null
        } else if let b = try? container.decode(Bool.self) {
            self = .bool(b)
        } else if let n = try? container.decode(Double.self) {
            self = .number(n)
        } else if let s = try? container.decode(String.self) {
            self = .string(s)
        } else if let a = try? container.decode([AnyJSON].self) {
            self = .array(a)
        } else if let o = try? container.decode([String: AnyJSON].self) {
            self = .object(o)
        } else {
            throw DecodingError.typeMismatch(
                AnyJSON.self,
                .init(codingPath: decoder.codingPath,
                      debugDescription: "Unsupported JSON value")
            )
        }
    }

    public func encode(to encoder: Encoder) throws {
        var container = encoder.singleValueContainer()
        switch self {
        case .null:
            try container.encodeNil()
        case .bool(let b):
            try container.encode(b)
        case .number(let n):
            try container.encode(n)
        case .string(let s):
            try container.encode(s)
        case .array(let arr):
            try container.encode(arr)
        case .object(let obj):
            try container.encode(obj)
        }
    }
}

// Add capability to initialize from another codable object
extension AnyJSON {
    
    
    /// Initialize from another codable object
    /// - Parameter object: The codable object to convert
    public init (from object: Codable) throws {
        let encoder = JSONEncoder()
        let decoder = JSONDecoder()

        // Convert to data then back to AnyJSON
        let jsonData = try encoder.encode(object)
        let anyJson = try decoder.decode(Self.self, from: jsonData)
        self = anyJson
    }
}
