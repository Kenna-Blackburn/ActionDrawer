//
//  _File.swift
//  ActionDrawer
//
//  Created by Kenna Blackburn on 7/20/26.
//

import Foundation

public struct ActionDrawer {
    public var actions: [Action.ID: Action]
}

extension ActionDrawer {
    public struct Action: Identifiable, Codable {
        public typealias ID = String
        public var id: ID
        
        public var kind: Kind
        
        public var flags: [Flag]
        public var visibilityFlags: [VisibilityFlag]
        
        public var authPolicy: AuthPolicy?
    }
}

extension ActionDrawer.Action {
    public enum Kind: String, Codable {
        case action
        case siriIntent
        case appIntent
        case flowTool
    }
}

extension ActionDrawer.Action {
    public enum Flag: String, Hashable, Codable {
        case opensAppWhenRun
        case isDiscontinued
        case isUndiscoverable
        case doesNotImplementPerform
        case showsOpenWhenRun
        case outputHasSnippet
        case outputProvidesDialog
        case isHomeResidentCompatible
    }
}

extension ActionDrawer.Action {
    public enum VisibilityFlag: String, Hashable, Codable {
        case visibleForShortcuts
        case visibleForAssistant
        case approved
        case spotlight
    }
}

extension ActionDrawer.Action {
    public enum AuthPolicy: String, Codable {
        case onOrigin
        case onOriginAndRemote
    }
}
