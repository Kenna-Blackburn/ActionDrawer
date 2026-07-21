//
//  SQLiteError.swift
//  ActionDrawer
//
//  Created by Kenna Blackburn on 7/21/26.
//

import Foundation

enum SQLiteError: Error {
    case failedOpen(code: Int32)
    case failedClose(code: Int32)
    case failedPrepare(sql: String, code: Int32)
    case failedStep(code: Int32)
    case failedFinalize(sql: String, code: Int32)
}
