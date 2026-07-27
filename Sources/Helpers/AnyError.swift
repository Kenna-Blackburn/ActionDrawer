//
//  AnyError.swift
//  ActionDrawer
//
//  Created by Kenna Blackburn on 7/26/26.
//

import Foundation

package struct AnyError: LocalizedError {
    package let fileID: String
    package let line: UInt
    package let column: UInt
    package let function: String
    
    package let message: String?
    
    package init(
        _ message: String? = nil,
        fileID: String = #fileID,
        line: UInt = #line,
        column: UInt = #column,
        function: String = #function,
    ) {
        self.fileID = fileID
        self.line = line
        self.column = column
        self.function = function
        self.message = message
    }
    
    package var errorDescription: String? {
        "\(fileID):\(line):\(column) \(function): \(message ?? "An unknown error occurred.")"
    }
}
