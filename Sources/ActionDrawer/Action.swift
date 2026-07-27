//
//  Action.swift
//  ActionDrawer
//
//  Created by Kenna Blackburn on 7/26/26.
//

import Foundation
import ToolKit

public struct Action: Identifiable, Codable {
    public typealias ID = String
    public var id: ID
    
    public var kind: Kind
    public var flags: Set<Flag>
    public var visibilityFlags: Set<VisibilityFlag>
    public var requirements: Set<Requirement>
    public var authPolicy: AuthPolicy?
    
    public var customIcon: Icon?
    public var localizations: Set<Localization>
    
    public var provider_raw: Provider_raw?
    public var containerID: Container.ID
    public var attributedContainerID: Container.ID?
    
    public init(
        id: ID,
        kind: Kind,
        flags: Set<Flag> = [],
        visibilityFlags: Set<VisibilityFlag> = [],
        requirements: Set<Requirement> = [],
        authPolicy: AuthPolicy? = nil,
        customIcon: Icon? = nil,
        localizations: Set<Localization> = [],
        provider_raw: Provider_raw? = nil,
        containerID: Container.ID,
        attributedContainerID: Container.ID? = nil,
    ) {
        self.id = id
        self.kind = kind
        self.flags = flags
        self.visibilityFlags = visibilityFlags
        self.requirements = requirements
        self.authPolicy = authPolicy
        self.customIcon = customIcon
        self.localizations = localizations
        self.provider_raw = provider_raw
        self.containerID = containerID
        self.attributedContainerID = attributedContainerID
    }
}

extension Action {
    public init(
        tkTool tool: ToolRow,
        toolKit: ToolKit,
    ) throws {
        self.init(
            id: tool.id,
            kind: try Kind(tkType: tool.toolType),
            flags: Set<Flag>(tkBits: tool.flags),
            visibilityFlags: Set<VisibilityFlag>(tkBits: tool.visibilityFlags),
            requirements: try Set<Requirement>(tkRequirments: tool.requirementsProto),
            authPolicy: try AuthPolicy(tkPolicy: tool.authenticationPolicy),
            customIcon: try tool.customIconProto.flatMap(Icon.init(tkToolIcon:)),
            localizations: try Set<Localization>(tkToolRowID: tool.rowId, toolKit: toolKit),
            provider_raw: tool.sourceActionProvider.map(Provider_raw.init(rawValue:)),
            containerID: try Container.id(tkContainerRowID: tool.sourceContainerId, toolKit: toolKit),
            attributedContainerID: try tool.attributionContainerId
                .map({ try Container.id(tkContainerRowID: $0, toolKit: toolKit) }),
        )
    }
}
