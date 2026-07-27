//
//  Action+Icon+WorkflowAsset.swift
//  ActionDrawer
//
//  Created by Kenna Blackburn on 7/26/26.
//

import Foundation
import ToolKit

extension Action.Icon {
    public struct WorkflowAsset: Codable {
        public var name: String
        
        public init(name: String) {
            self.name = name
        }
    }
}
