//
//  Action+Provider_raw.swift
//  ActionDrawer
//
//  Created by Kenna Blackburn on 7/26/26.
//

import Foundation

extension Action {
    public struct Provider_raw: RawRepresentable, Codable, Sendable {
        public typealias RawValue = String
        public var rawValue: RawValue
        
        public init(rawValue: RawValue) {
            self.rawValue = rawValue
        }
        
        public static let WFLinkActionProvider = Self(rawValue: "WFLinkActionProvider")
        public static let WFBundledActionProvider = Self(rawValue: "WFBundledActionProvider")
        public static let WFIntentActionProvider = Self(rawValue: "WFIntentActionProvider")
        public static let WFInterchangeActionProvider = Self(rawValue: "WFInterchangeActionProvider")
    }
}
