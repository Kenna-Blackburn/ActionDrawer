//
//  Action+Icon+Symbol.swift
//  ActionDrawer
//
//  Created by Kenna Blackburn on 7/26/26.
//

import Foundation

extension Action.Icon {
    public struct Symbol: Codable {
        public var name: String
        
        public var style: Style
        
        public var foregroundColor_raw: Color_raw
        public var backgroundColor_raw: Color_raw?
        
        public init(
            name: String,
            style: Style,
            foregroundColor_raw: Color_raw,
            backgroundColor_raw: Color_raw? = nil,
        ) {
            self.name = name
            self.style = style
            self.foregroundColor_raw = foregroundColor_raw
            self.backgroundColor_raw = backgroundColor_raw
        }
    }
}
