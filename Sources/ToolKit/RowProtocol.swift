//
//  RowProtocol.swift
//  ActionDrawer
//
//  Created by Kenna Blackburn on 7/21/26.
//

import Foundation
import SQLite3

protocol RowProtocol {
    static var tableName: String { get }
    
    init(query q: OpaquePointer) throws
}

extension RowProtocol {
    static func string(_ q: OpaquePointer, _ i: Int32) -> String {
        String(cString: sqlite3_column_text(q, i))
    }
    
    static func int(_ q: OpaquePointer, _ i: Int32) -> Int {
        Int(sqlite3_column_int(q, i))
    }
    
    static func data(_ q: OpaquePointer, _ i: Int32) -> Data {
        guard let blob = sqlite3_column_blob(q, i) else {
            return Data()
        }
        
        return Data(bytes: blob, count: Int(sqlite3_column_bytes(q, Int32(i))))
    }
    
    static func maybe<T>(
        _ body: (_ q: OpaquePointer, _ i: Int32) -> T,
        _ q: OpaquePointer, _ i: Int32,
    ) -> T? {
        if sqlite3_column_type(q, i) == SQLITE_NULL {
            return nil
        } else {
            return body(q, i)
        }
    }
}

extension RowProtocol {
    static func fetchAll(db: OpaquePointer) throws -> [Self] {
        var query: OpaquePointer?
        let queryString = "SELECT * FROM \(Self.tableName);"
        let prepCode = sqlite3_prepare_v2(db, queryString, -1, &query, nil)
        guard let query, prepCode == SQLITE_OK else {
            throw SQLiteError.failedPrepare(sql: queryString, code: prepCode)
        }
        
        var rows = [Self]()
        while try {
            let stepCode = sqlite3_step(query)
            
            switch stepCode {
            case SQLITE_ROW:
                return true
            case SQLITE_DONE:
                return false
            default:
                throw SQLiteError.failedStep(code: stepCode)
            }
        }() {
            rows.append(try Self(query: query))
        }
        
        let finalizeCode = sqlite3_finalize(query)
        guard finalizeCode == SQLITE_OK else {
            throw SQLiteError.failedFinalize(sql: queryString, code: finalizeCode)
        }
        
        return rows
    }
}
