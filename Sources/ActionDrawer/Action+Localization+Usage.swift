//
//  Action+Localization+Usage.swift
//  ActionDrawer
//
//  Created by Kenna Blackburn on 7/26/26.
//

import Foundation
import Helpers
import ToolKit

extension Action.Localization {
    public enum Usage: String, Hashable, Codable {
        case display
        case llm
    }
}

extension Action.Localization.Usage {
    public init(tkLocalizationUsage usage: String) throws {
        switch usage {
        case "display":
            self = .display
        case "languageModel":
            self = .llm
        default:
            throw AnyError("Got unknown usage case '\(usage)'.")
        }
    }
}
