//
//  Requirement+PlatformAvailability+Version.swift
//  ActionDrawer
//
//  Created by Kenna Blackburn on 7/26/26.
//

import Foundation
import ToolKit

extension Requirement.PlatformAvailability {
    public struct Version: Hashable, Codable {
        public var major: Int
        public var minor: Int
        public var patch: Int
        public var isWildcard: Bool
        
        public init(
            major: Int,
            minor: Int,
            patch: Int,
            isWildcard: Bool = false,
        ) {
            self.major = major
            self.minor = minor
            self.patch = patch
            self.isWildcard = isWildcard
        }
    }
}

extension Requirement.PlatformAvailability.Version {
    public init(tkVersion version: ToolKitProtoRuntimePlatformVersion) {
        self.init(
            major: Int(version.major),
            minor: Int(version.minor),
            patch: Int(version.patch),
            isWildcard: version.isWildcard,
        )
    }
}
