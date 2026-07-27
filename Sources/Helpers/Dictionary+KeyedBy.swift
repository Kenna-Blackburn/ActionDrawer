//
//  Dictionary+KeyedBy.swift
//  ActionDrawer
//
//  Created by Kenna Blackburn on 7/26/26.
//

import Foundation

extension Dictionary {
    package init(
        keying seq: some Sequence<Value>,
        by key: (Value) throws -> Key,
    ) rethrows {
        self.init(uniqueKeysWithValues: try seq.map({ try (key($0), $0) }))
    }
}

extension Sequence {
    package func keyed<K>(by key: (Element) -> K) -> [K: Element] {
        Dictionary(keying: self, by: key)
    }
}
