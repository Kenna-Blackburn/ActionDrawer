//
//  Action+VisibilityFlag.swift
//  ActionDrawer
//
//  Created by Kenna Blackburn on 7/26/26.
//

import Foundation
import Helpers

extension Action {
    public enum VisibilityFlag: String, Hashable, Codable {
        case shownInShortcuts
        case shownInSpotlight
        case shownBySiri
        case isApproved
    }
}

extension Set<Action.VisibilityFlag> {
    public init(tkBits bits: Int) {
        self.init(bits: bits, offsets: [
            (.shownInShortcuts, 0),
            (.shownBySiri, 1),
            (.isApproved, 2),
            (.shownInSpotlight, 3),
        ])
    }
}
