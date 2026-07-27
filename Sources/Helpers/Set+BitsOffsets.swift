//
//  Set+BitsOffsets.swift
//  ActionDrawer
//
//  Created by Kenna Blackburn on 7/26/26.
//

import Foundation

extension Set {
    package init(
        bits: Int,
        offsets: [(element: Element, offset: Int)],
    ) {
        self.init()
        for (element, offset) in offsets {
            if bits & (1 << offset) != 0 {
                insert(element)
            }
        }
    }
}
