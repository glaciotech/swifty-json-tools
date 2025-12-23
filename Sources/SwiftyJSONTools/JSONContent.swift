//
//  JSONContent.swift
//  SwiftyJSONTools
//
//  Created by Peter Liddle on 11/25/25.
//
import Foundation

/// Type that wraps JSON represented as data, string or Codable
public enum JSONContent {
    
    case codable(Codable)
    case data(JSONData)
    case string(String)
    
    public var data: JSONData {
        let encoder = JSONEncoder()
        switch self {
        case .codable(let codable):
            if let jsonData = try? encoder.encode(codable) as JSONData {
                return jsonData
            }
            else {
                return JSONData()
            }
        case .data(let data):
            return data
        case .string(let string):
            let decoder = JSONDecoder()
            guard let data = string.data(using: .utf8) else {
                return Data()
            }
            return data
        }
    }
    
    public var textRepresentable: String? {
        let encoder = JSONEncoder()
        switch self {
        case .codable(let codable):
            if let jsonData = try? encoder.encode(codable) as JSONData, let jsonString = try? jsonData.jsonString() {
                return jsonString
            }
            else {
                return "Can't be represented as json"
            }
        case .data(let jsonData):
            if let jsonString = try? jsonData.jsonString() {
                return jsonString
            }
            else {
                return "Can't be represented as json"
            }
        case .string(let string):
            return string
        }
    }
}
