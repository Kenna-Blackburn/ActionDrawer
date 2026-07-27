//
//  Requirement+PlatformAvailability.swift
//  ActionDrawer
//
//  Created by Kenna Blackburn on 7/26/26.
//

import Foundation
import ToolKit

extension Requirement {
    public struct PlatformAvailability: Hashable, Codable {
        public var platform: Platform
        
        public var introduced: Version?
        public var deprecated: Version?
        public var obsoleted: Version?
        
        public init(
            platform: Platform = .unspecified,
            introduced: Version? = nil,
            deprecated: Version? = nil,
            obsoleted: Version? = nil,
        ) {
            self.platform = platform
            self.introduced = introduced
            self.deprecated = deprecated
            self.obsoleted = obsoleted
        }
    }
}

extension Requirement.PlatformAvailability {
    public init(tkAnnotation anno: ToolKitProtoRuntimeRequirement.AvailabilityAnnotation) throws {
        self.init(
            platform: try Platform(tkPlatform: anno.platform),
            introduced: anno.hasIntroducingVersion ? Version(tkVersion: anno.introducingVersion) : nil,
            deprecated: anno.hasDeprecatingVersion ? Version(tkVersion: anno.deprecatingVersion) : nil,
            obsoleted: anno.hasObsoletingVersion ? Version(tkVersion: anno.obsoletingVersion) : nil,
        )
    }
}
