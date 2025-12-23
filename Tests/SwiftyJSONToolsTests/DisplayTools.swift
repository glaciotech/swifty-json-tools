//
//  DisplayTools.swift
//  SwiftyJSONTools
//
//  Created by Peter Liddle on 11/25/25.
//

import XCTest
@testable import SwiftyJSONTools

struct MockJSON {
    static let mcpScrapePayload = """
        {
          "id" : "fc_043bc0d2e3d9d1f2006924ff08e4cc81938af16162a496eccd",
          "output" : [
            {
              "text" : "{}",
              "type" : "text"
            }
          ],
          "requestCommand" : {
            "urls" : [
              "https:\\/\\/www.macrumors.com\\/2025\\/11\\/25\\/foldable-iphone-two-breakthrough-features\\/"
            ]
          }
        }
        """
}

final class DisplayTools: XCTestCase {

    override func setUpWithError() throws {
        // Put setup code here. This method is called before the invocation of each test method in the class.
    }

    override func tearDownWithError() throws {
        // Put teardown code here. This method is called after the invocation of each test method in the class.
    }

    func testJSONDisplayAsString() throws {
        
        let jsonData = MockJSON.mcpScrapePayload.data(using: .utf8)!
        let jsonString = try jsonData.asString(encoding: .utf8)
        print(jsonString)
        XCTAssertEqual(jsonString.trimmingCharacters(in: .whitespacesAndNewlines), MockJSON.mcpScrapePayload.trimmingCharacters(in: .whitespacesAndNewlines))
    }
}



