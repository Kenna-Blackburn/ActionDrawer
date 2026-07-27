//
//  Action+Icon+Symbol+Color_raw.swift
//  ActionDrawer
//
//  Created by Kenna Blackburn on 7/26/26.
//

import Foundation

extension Action.Icon.Symbol {
    public struct Color_raw: RawRepresentable, Codable, Sendable {
        public typealias RawValue = String
        public var rawValue: RawValue
        
        public init(rawValue: RawValue) {
            self.rawValue = rawValue
        }
        
        public static let Yellow_Accessibility = Self(rawValue: "Yellow_Accessibility")
        public static let Orange = Self(rawValue: "Orange")
        public static let Label = Self(rawValue: "Label")
        public static let Green = Self(rawValue: "Green")
        public static let Purple = Self(rawValue: "Purple")
        public static let empty = Self(rawValue: "")
        public static let White = Self(rawValue: "White")
        public static let Gray = Self(rawValue: "Gray")
        public static let Black = Self(rawValue: "Black")
        public static let Yellow = Self(rawValue: "Yellow")
        public static let Red = Self(rawValue: "Red")
        public static let Pink = Self(rawValue: "Pink")
        public static let Indigo = Self(rawValue: "Indigo")
        public static let Clear = Self(rawValue: "Clear")
        public static let Blue = Self(rawValue: "Blue")
        public static let Cyan = Self(rawValue: "Cyan")
    }
}
