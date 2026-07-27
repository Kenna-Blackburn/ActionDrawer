//
//  KeyedDecodingContainer+OnlyKey.swift
//  ActionDrawer
//
//  Created by Kenna Blackburn on 7/26/26.
//

import Foundation

extension KeyedDecodingContainer {
    package func onlyKey<T>(type: T.Type) throws -> Key {
        guard allKeys.count == 1, let key = allKeys.first else {
            throw DecodingError.typeMismatch(
                T.self,
                DecodingError.Context(
                    codingPath: codingPath,
                    debugDescription: "Got non-one keys '\(allKeys)'.",
                ),
            )
        }
        
        return key
    }
}
