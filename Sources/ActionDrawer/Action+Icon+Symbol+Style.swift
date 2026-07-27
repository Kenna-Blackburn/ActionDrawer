//
//  Action+Icon+Symbol+Style.swift
//  ActionDrawer
//
//  Created by Kenna Blackburn on 7/26/26.
//

import Foundation
import Helpers
import ToolKit

extension Action.Icon.Symbol {
    public enum Style: String, Codable {
        case multicolor
        case tinted
    }
}

extension Action.Icon.Symbol.Style {
    public init(tkSymbolStyle style: ToolKitProtoToolDefinition.Version1.ToolIcon.ToolSymbolIconStyle) throws {
        switch style {
        case .multicolor:
            self = .multicolor
        case .tinted:
            self = .tinted
        case .UNRECOGNIZED(let i):
            throw AnyError("Unknown style '\(i)'.")
        }
    }
}
