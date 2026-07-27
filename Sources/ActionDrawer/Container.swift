//
//  Container.swift
//  ActionDrawer
//
//  Created by Kenna Blackburn on 7/26/26.
//

import Foundation
import Helpers
import ToolKit

public struct Container: Identifiable, Codable {
    public typealias ID = String
    public var id: ID
    
    public init(
        id: ID,
    ) {
        self.id = id
    }
}

extension Container {
    public static func id(
        tkContainerRowID rowID: Int,
        toolKit: ToolKit,
    ) throws -> ID {
        guard let row = toolKit
            .containerMetadatas
            .first(where: { $0.rowId == rowID })
        else {
            throw AnyError("Could not find container for row id '\(rowID)'.")
        }
        
        return row.id
    }
}
