//
//  OpenAILLMTests.swift
//  SwiftyJSONTools
//
//  Created by Peter Liddle on 11/25/25.
//

import XCTest
@testable import SwiftyPrompts

final class OpenAILLMTests: XCTestCase {

    override func setUpWithError() throws {
        // Put setup code here. This method is called before the invocation of each test method in the class.
    }

    override func tearDownWithError() throws {
        // Put teardown code here. This method is called after the invocation of each test method in the class.
    }

    func testOpenAIResponsesFormat_toolOutputToOpenAIMessage() throws {
       
//        ToolOutputContent(callId: "mock-tool-call-id", output: <#T##JSON#>) - needs to become this
        let toolOutputMsg = SwiftyPrompts.Message.tool("")
        
        
        let openAILLM = OpenAILLM(apiKey: "mock-key")
        openAILLM.infer(messages: , responseFormat: <#T##ResponseFormat#>)
    }

}
