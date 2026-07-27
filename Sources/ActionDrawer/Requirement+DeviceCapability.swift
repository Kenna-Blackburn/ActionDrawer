//
//  Requirement+DeviceCapability.swift
//  ActionDrawer
//
//  Created by Kenna Blackburn on 7/26/26.
//

import Foundation
import Helpers
import ToolKit

extension Requirement {
    public enum DeviceCapability: String, Hashable, Codable {
        case hotspot
        case cellularTelephony
        case cellularData
        case alwaysOnDisplay
        case posters
        case removingBackgrounds
        case stageManager
        case vibration
        case batteryChargeLimit
    }
}

extension Requirement.DeviceCapability {
    init(tkType type: ToolKitProtoRuntimeRequirement.DeviceCapability.DeviceCapabilityType) throws {
        switch type {
        case .personalHotspot:
            self = .hotspot
        case .posters:
            self = .posters
        case .cellularTelephony:
            self = .cellularTelephony
        case .cellularData:
            self = .cellularData
        case .stageManager:
            self = .stageManager
        case .removingBackgrounds:
            self = .removingBackgrounds
        case .alwaysOnDisplay:
            self = .alwaysOnDisplay
        case .vibration:
            self = .vibration
        case .batteryChargeLimit:
            self = .batteryChargeLimit
        case .UNRECOGNIZED(let i):
            throw AnyError("Got unknown device capability type case '\(i)'.")
        }
    }
}
