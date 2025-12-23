//
//  AnyJSONTests.swift
//  SwiftyJSONTools
//
//  Created by Peter Liddle on 11/25/25.
//


import XCTest
@testable import SwiftyJSONTools

final class AnyJSONTests: XCTestCase {
    
    let encoder: JSONEncoder!
    let decoder: JSONDecoder!
    

    override func setUpWithError() throws {
        encoder = JSONEncoder()
        decoder = JSONDecoder()
    }

    override func tearDownWithError() throws {
        encoder = nil
        decoder = nil
    }
    
    func testConvertArbitraryScrapeResponseDataToAnyJSON() async throws {
        
        let rehydratedToolOutputData = rehydrateTestJSONData()
        let jsonString = try rehydratedToolOutputData.asString()
        print(jsonString)
        
        let jsonObject = try decoder.decode(AnyJSON.self, from: rehydratedToolOutputData)
        print(jsonObject)
        
        // Try reencoding and check it matches original json
        let reEncodedJson = try encoder.encode(jsonObject)
        XCTAssertEqual(try reEncodedJson.asString(), jsonString)
    }
}
