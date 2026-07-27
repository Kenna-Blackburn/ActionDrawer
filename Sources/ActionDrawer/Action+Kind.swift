//
//  Action+Kind.swift
//  ActionDrawer
//
//  Created by Kenna Blackburn on 7/26/26.
//

import Foundation
import Helpers

extension Action {
    public enum Kind: String, Codable {
        case nativeAction
        case siriIntent
        case appIntent
    }
}

extension Action.Kind {
    public init(tkType type: String) throws {
        switch type {
        case "action":
            self = .nativeAction
        case "siriIntent":
            self = .siriIntent
        case "appIntent":
            self = .appIntent
        default:
            throw AnyError("Got unknown tool type '\(type)'.")
        }
    }
}
