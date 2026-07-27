//
//  Requirement+DeviceState.swift
//  ActionDrawer
//
//  Created by Kenna Blackburn on 7/26/26.
//

import Foundation
import Helpers
import ToolKit

extension Requirement {
    public enum DeviceState: String, Hashable, Codable {
        case unlocked
        case photosMemoriesAvailable
        case writingToolsAvailable
        case useModelAvailable
        case imagePlaygroundAvailable
        case visualIntelligenceAvailable
        case unspecified
    }
}

extension Requirement.DeviceState {
    public init(tkState state: ToolKitProtoRuntimeRequirement.DeviceState) throws {
        switch state {
        case .unspecified:
            self = .unspecified
        case .unlocked:
            self = .unlocked
        case .writingToolsAvailable:
            self = .writingToolsAvailable
        case .useModelAvailable:
            self = .useModelAvailable
        case .photosMemoriesAvailable:
            self = .photosMemoriesAvailable
        case .imagePlaygroundAvailable:
            self = .imagePlaygroundAvailable
        case .visualIntelligenceCameraAvailable:
            self = .visualIntelligenceAvailable
        case .UNRECOGNIZED(let i):
            throw AnyError("Got unknown device state case '\(i)'.")
        }
    }
}
