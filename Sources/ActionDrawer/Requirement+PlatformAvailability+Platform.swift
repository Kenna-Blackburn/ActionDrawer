//
//  Requirement+PlatformAvailability+Platform.swift
//  ActionDrawer
//
//  Created by Kenna Blackburn on 7/26/26.
//

import Foundation
import Helpers
import ToolKit

extension Requirement.PlatformAvailability {
    public enum Platform: String, Hashable, Codable {
        case iOS
        case iPadOS
        case macOS
        case watchOS
        case tvOS
        case visionOS
        case audioAccessory
        case unspecified
        case other
    }
}

extension Requirement.PlatformAvailability.Platform {
    public init(tkPlatform platform: ToolKitProtoRuntimePlatform) throws {
        switch platform {
        case .runtimePlatformUnspecified:
            self = .unspecified
        case .runtimePlatformPhone:
            self = .iOS
        case .runtimePlatformPad:
            self = .iPadOS
        case .runtimePlatformMacintosh:
            self = .macOS
        case .runtimePlatformWatch:
            self = .watchOS
        case .runtimePlatformTv:
            self = .tvOS
        case .runtimePlatformVision:
            self = .visionOS
        case .runtimePlatformaudioAccessory:
            self = .audioAccessory
        case .runtimePlatformother:
            self = .other
        case .UNRECOGNIZED(let i):
            throw AnyError("Got unknown platform case '\(i)'.")
        }
    }
}
