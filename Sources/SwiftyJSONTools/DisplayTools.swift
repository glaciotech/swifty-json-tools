//
//  DisplayTools.swift
//  SwiftyJSONTools
//
//  Created by Peter Liddle on 11/25/25.
//

import Foundation

public typealias JSONData = Data

public enum JSONDataErrors: Error {
    case notAbleToConvertToString
}

extension JSONData {
    
    
    /// Converts the JSON Data into a readable string with sorted keys for easy comparison
    /// - Parameter encoding: The string encoding type
    /// - Returns: The readable String that is returned
    public func jsonString(encoding: String.Encoding = .utf8) throws -> String {
        let object = try JSONSerialization.jsonObject(with: self, options: .allowFragments)
        let data = try JSONSerialization.data(withJSONObject: object, options: [.sortedKeys, .prettyPrinted, .fragmentsAllowed])
        guard let string = String(data: data, encoding: encoding) else {
            throw JSONDataErrors.notAbleToConvertToString
        }
        return string
    }
}

struct CodableDisplayHelpers {
    static let encoder = JSONEncoder()
    
    static func prettyJson(from object: Encodable) -> String? {
        guard let data = try? encoder.encode(object) as JSONData else {
            return nil
        }
        return try? data.jsonString()
    }
    
    static func compactJson(from object: Encodable, encoding: String.Encoding = .utf8) -> String? {
        guard let data = try? encoder.encode(object) as JSONData else {
            return nil
        }
        return try? String(data: data, encoding: encoding)
    }
}

public protocol DisplaysPrettyJson where Self: Encodable {
    var prettyJson: String? { get }
    var compactJson: String? { get }
}

extension DisplaysPrettyJson {
    public var prettyJson: String? {
        CodableDisplayHelpers.prettyJson(from: self)
    }
    
    public func compactJson(encoding: String.Encoding = .utf8) -> String? {
        CodableDisplayHelpers.compactJson(from: self, encoding: encoding)
    }
}

extension Encodable {
    public var prettyJson: String? {
        CodableDisplayHelpers.prettyJson(from: self)
    }
    
    public func compactJson(encoding: String.Encoding = .utf8) -> String? {
        CodableDisplayHelpers.compactJson(from: self, encoding: encoding)
    }
}
