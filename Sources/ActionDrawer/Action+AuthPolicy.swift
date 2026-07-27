//
//  Action+AuthPolicy.swift
//  ActionDrawer
//
//  Created by Kenna Blackburn on 7/26/26.
//

import Foundation
import Helpers

extension Action {
    public enum AuthPolicy: String, Codable {
        case onOrigin
        case onOriginAndRemote
    }
}

extension Action.AuthPolicy {
    public init?(tkPolicy policy: String) throws {
        switch policy {
        case "requiresAuthenticationOnOrigin":
            self = .onOrigin
        case "requiresAuthenticationOnOriginAndRemote":
            self = .onOriginAndRemote
        case "none":
            return nil
        default:
            throw AnyError("Got unknown auth policy '\(policy)'.")
        }
    }
}
