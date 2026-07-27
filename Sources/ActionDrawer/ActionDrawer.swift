//
//  ActionDrawer.swift
//  ActionDrawer
//
//  Created by Kenna Blackburn on 7/26/26.
//

import Foundation
import ToolKit

public struct ActionDrawer: Codable {
    public var actions: [Action.ID: Action]
    
    public init(
        actions: [Action.ID: Action] = [:],
    ) {
        self.actions = actions
    }
    
    public init(
        actions: some Sequence<Action>,
    ) {
        self.init(
            actions: actions.keyed(by: \.id),
        )
    }
}

extension ActionDrawer {
    public init(toolKit: ToolKit) throws {
        self.init(
            actions: try toolKit
                .tools
                .map({ try Action(tkTool: $0, toolKit: toolKit) }),
        )
    }
    
    public init(sqlite url: URL) throws {
        try self.init(toolKit: try ToolKit(sqlite: url))
    }
}
