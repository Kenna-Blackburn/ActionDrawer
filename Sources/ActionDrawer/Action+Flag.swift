//
//  Action+Flag.swift
//  ActionDrawer
//
//  Created by Kenna Blackburn on 7/26/26.
//

import Foundation
import Helpers

extension Action {
    public enum Flag: String, Hashable, Codable {
        case opensAppWhenRun
        case showsOpenWhenRun
        case isDeprecated
        case isUndiscoverable
        case doesNotImplementPerform
        case resultHasSnippet
        case resultHasDialog
        case isHomeResidentCompatible
    }
}

extension Set<Action.Flag> {
    public init(tkBits bits: Int) {
        self.init(bits: bits, offsets: [
            (.opensAppWhenRun, 0),
            (.isDeprecated, 1),
            (.isUndiscoverable, 2),
            (.doesNotImplementPerform, 3),
            (.showsOpenWhenRun, 4),
            (.resultHasSnippet, 5),
            (.resultHasDialog, 6),
            (.isHomeResidentCompatible, 7),
        ])
    }
}
