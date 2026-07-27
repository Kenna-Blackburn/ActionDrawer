//
//  Requirement.swift
//  ActionDrawer
//
//  Created by Kenna Blackburn on 7/26/26.
//

import Foundation
import ToolKit

public enum Requirement: Hashable, Codable {
    case platformAvailability(PlatformAvailability)
    case deviceCapability(DeviceCapability)
    case deviceState(DeviceState)
    case mobileGestalt(key: String, isEnabled: Bool)
    case featureFlag(domain: String, feature: String, isEnabled: Bool)
    
    public func encode(to encoder: any Encoder) throws {
        var cont = encoder.container(keyedBy: CodingKeys.self)
        
        switch self {
        case .platformAvailability(let availability):
            try cont.encode(availability, forKey: .platformAvailability)
        case .deviceCapability(let capability):
            try cont.encode(capability, forKey: .deviceCapability)
        case .deviceState(let state):
            try cont.encode(state, forKey: .deviceState)
        case .mobileGestalt(let key, let isEnabled):
            var cont = cont.nestedContainer(keyedBy: MobileGestaltCodingKeys.self, forKey: .mobileGestalt)
            try cont.encode(key, forKey: .key)
            try cont.encode(isEnabled, forKey: .isEnabled)
        case .featureFlag(let domain, let feature, let isEnabled):
            var cont = cont.nestedContainer(keyedBy: FeatureFlagCodingKeys.self, forKey: .featureFlag)
            try cont.encode(domain, forKey: .domain)
            try cont.encode(feature, forKey: .feature)
            try cont.encode(isEnabled, forKey: .isEnabled)
        }
    }
    
    public init(from decoder: any Decoder) throws {
        let cont = try decoder.container(keyedBy: CodingKeys.self)
        
        switch try cont.onlyKey(type: Self.self) {
        case .platformAvailability:
            let availability = try cont.decode(PlatformAvailability.self, forKey: .platformAvailability)
            self = .platformAvailability(availability)
        case .deviceCapability:
            let capability = try cont.decode(DeviceCapability.self, forKey: .deviceCapability)
            self = .deviceCapability(capability)
        case .deviceState:
            let state = try cont.decode(DeviceState.self, forKey: .deviceState)
            self = .deviceState(state)
        case .mobileGestalt:
            let cont = try cont.nestedContainer(keyedBy: MobileGestaltCodingKeys.self, forKey: .mobileGestalt)
            let key = try cont.decode(String.self, forKey: .key)
            let isEnabled = try cont.decode(Bool.self, forKey: .isEnabled)
            self = .mobileGestalt(key: key, isEnabled: isEnabled)
        case .featureFlag:
            let cont = try cont.nestedContainer(keyedBy: FeatureFlagCodingKeys.self, forKey: .featureFlag)
            let domain = try cont.decode(String.self, forKey: .domain)
            let feature = try cont.decode(String.self, forKey: .feature)
            let isEnabled = try cont.decode(Bool.self, forKey: .isEnabled)
            self = .featureFlag(domain: domain, feature: feature, isEnabled: isEnabled)
        }
    }
    
    private enum CodingKeys: String, CodingKey {
        case platformAvailability
        case deviceCapability
        case deviceState
        case mobileGestalt
        case featureFlag
    }
    
    private enum MobileGestaltCodingKeys: String, CodingKey {
        case key
        case isEnabled
    }
    
    private enum FeatureFlagCodingKeys: String, CodingKey {
        case domain
        case feature
        case isEnabled
    }
}

extension Requirement {
    public init?(tkRequirment req: ToolKitProtoRuntimeRequirement) throws {
        switch req.value {
        case .platform(let anno):
            self = try .platformAvailability(PlatformAvailability(tkAnnotation: anno))
        case .deviceCapability(let capability):
            switch capability.value {
            case .capability(let type):
                self = try .deviceCapability(DeviceCapability(tkType: type))
            case .mobileGestalt(let gestalt):
                self = .mobileGestalt(
                    key: gestalt.key,
                    isEnabled: gestalt.value,
                )
            case nil:
                return nil
            }
        case .deviceState(let state):
            self = try .deviceState(DeviceState(tkState: state))
        case .featureFlag(let flag):
            self = .featureFlag(
                domain: flag.domain,
                feature: flag.feature,
                isEnabled: flag.value,
            )
        case nil:
            return nil
        }
    }
}

extension Set<Requirement> {
    public init(tkRequirments reqs: [ToolKitProtoRuntimeRequirement]) throws {
        self = try Set(reqs.compactMap(Requirement.init(tkRequirment:)))
    }
}
