//
//  _File.swift
//  ActionDrawer
//
//  Created by Kenna Blackburn on 7/20/26.
//

import Foundation
import Helpers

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
    public struct Localization: Hashable, Codable {
        @LocaleCoding public var locale: Locale
        
        public var title: String
        
        public var resultName: String?
        public var resultDescription: String?
        
        public var description: String?
        public var dataAttribution: String?
        public var requirements: String?
        public var notes: String?
        
        public var usage: Usage
        
        public init(
            locale: Locale = .current,
            title: String,
            resultName: String? = nil,
            resultDescription: String? = nil,
            description: String? = nil,
            dataAttribution: String? = nil,
            requirements: String? = nil,
            notes: String? = nil,
            usage: Usage = .display,
        ) {
            self.locale = locale
            self.title = title
            self.resultName = resultName
            self.resultDescription = resultDescription
            self.description = description
            self.dataAttribution = dataAttribution
            self.requirements = requirements
            self.notes = notes
            self.usage = usage
        }
        
        @propertyWrapper
        public struct LocaleCoding: Hashable, Codable {
            public var wrappedValue: Locale
            
            public init(wrappedValue: Locale) {
                self.wrappedValue = wrappedValue
            }
            
            public func encode(to encoder: any Encoder) throws {
                var cont = encoder.singleValueContainer()
                try cont.encode(wrappedValue.identifier)
            }
            
            public init(from decoder: any Decoder) throws {
                let cont = try decoder.singleValueContainer()
                let id = try cont.decode(String.self)
                self.wrappedValue = Locale(identifier: id)
            }
        }
    }
}

extension Action.Localization {
    public enum Usage: String, Hashable, Codable {
        case display
        case llm
    }
}

public struct Container: Identifiable, Codable {
    public typealias ID = String
    public var id: ID
}

extension Action {
    public struct Provider_raw: RawRepresentable, Codable, Sendable {
        public typealias RawValue = String
        public var rawValue: RawValue
        
        public init(rawValue: RawValue) {
            self.rawValue = rawValue
        }
        
        public static let WFLinkActionProvider = Self(rawValue: "WFLinkActionProvider")
        public static let WFBundledActionProvider = Self(rawValue: "WFBundledActionProvider")
        public static let WFIntentActionProvider = Self(rawValue: "WFIntentActionProvider")
        public static let WFInterchangeActionProvider = Self(rawValue: "WFInterchangeActionProvider")
    }
}

extension Action {
    public enum Icon: Codable {
        case symbol(Symbol)
        case workflowAsset(WorkflowAsset)
        case externalAsset(ExternalAsset)
        
        public func encode(to encoder: any Encoder) throws {
            var cont = encoder.container(keyedBy: CodingKeys.self)
            
            switch self {
            case .symbol(let symbol):
                try cont.encode(symbol, forKey: .symbol)
            case .workflowAsset(let asset):
                try cont.encode(asset, forKey: .workflowAsset)
            case .externalAsset(let asset):
                try cont.encode(asset, forKey: .workflowAsset)
            }
        }
        
        public init(from decoder: any Decoder) throws {
            let cont = try decoder.container(keyedBy: CodingKeys.self)
            
            switch try cont.onlyKey(type: Self.self) {
            case .symbol:
                let symbol = try cont.decode(Symbol.self, forKey: .symbol)
                self = .symbol(symbol)
            case .workflowAsset:
                let asset = try cont.decode(WorkflowAsset.self, forKey: .workflowAsset)
                self = .workflowAsset(asset)
            case .externalAsset:
                let asset = try cont.decode(ExternalAsset.self, forKey: .externalAsset)
                self = .externalAsset(asset)
            }
        }
        
        private enum CodingKeys: String, CodingKey {
            case symbol
            case workflowAsset
            case externalAsset
        }
    }
}

extension Action.Icon {
    public struct Symbol: Codable {
        public var name: String
        
        public var style: Style
        
        public var foregroundColor_raw: Color_raw
        public var backgroundColor_raw: Color_raw?
        
        public init(
            name: String,
            style: Style,
            foregroundColor_raw: Color_raw,
            backgroundColor_raw: Color_raw? = nil,
        ) {
            self.name = name
            self.style = style
            self.foregroundColor_raw = foregroundColor_raw
            self.backgroundColor_raw = backgroundColor_raw
        }
        
        public enum Style: String, Codable {
            case multicolor
            case tinted
        }
        
        public struct Color_raw: RawRepresentable, Codable, Sendable {
            public typealias RawValue = String
            public var rawValue: RawValue
            
            public init(rawValue: RawValue) {
                self.rawValue = rawValue
            }
            
            public static let Yellow_Accessibility = Self(rawValue: "Yellow_Accessibility")
            public static let Orange = Self(rawValue: "Orange")
            public static let Label = Self(rawValue: "Label")
            public static let Green = Self(rawValue: "Green")
            public static let Purple = Self(rawValue: "Purple")
            public static let empty = Self(rawValue: "")
            public static let White = Self(rawValue: "White")
            public static let Gray = Self(rawValue: "Gray")
            public static let Black = Self(rawValue: "Black")
            public static let Yellow = Self(rawValue: "Yellow")
            public static let Red = Self(rawValue: "Red")
            public static let Pink = Self(rawValue: "Pink")
            public static let Indigo = Self(rawValue: "Indigo")
            public static let Clear = Self(rawValue: "Clear")
            public static let Blue = Self(rawValue: "Blue")
            public static let Cyan = Self(rawValue: "Cyan")
        }
    }
}

extension Action.Icon {
    public struct WorkflowAsset: Codable {
        public var name: String
        
        public init(name: String) {
            self.name = name
        }
    }
}

extension Action.Icon {
    public struct ExternalAsset: Codable {
        @BundleCoding public var bundle: Bundle
        public var name: String
        
        public init(bundle: Bundle, name: String) {
            self.bundle = bundle
            self.name = name
        }
        
        @propertyWrapper
        public struct BundleCoding: Codable {
            public var wrappedValue: Bundle
            
            public init(wrappedValue: Bundle) {
                self.wrappedValue = wrappedValue
            }
            
            public func encode(to encoder: any Encoder) throws {
                var cont = encoder.singleValueContainer()
                
                guard let id = wrappedValue.bundleIdentifier else {
                    throw EncodingError.invalidValue(
                        wrappedValue.bundleIdentifier as Any,
                        EncodingError.Context(
                            codingPath: cont.codingPath,
                            debugDescription: "Could not get identifier from bundle '\(wrappedValue)'.",
                        ),
                    )
                }
                try cont.encode(id)
            }
            
            public init(from decoder: any Decoder) throws {
                let cont = try decoder.singleValueContainer()
                
                let id = try cont.decode(String.self)
                guard let bundle = Bundle(identifier: id) else {
                    throw DecodingError.dataCorruptedError(
                        in: cont,
                        debugDescription: "Could not get budle from identifier '\(id)'.",
                    )
                }
                self.wrappedValue = bundle
            }
        }
    }
}

extension Action {
    public enum AuthPolicy: String, Codable {
        case onOrigin
        case onOriginAndRemote
    }
}

extension Action {
    public enum Flag: String, Hashable, Codable {
        case opensAppWhenRun
        case showsOpenWhenRun
        case isDeprecated
        case isUndiscoverable
        case doesNotImplementPerform
        case outputHasSnippet
        case outputProvidesDialog
        case isHomeResidentCompatible
    }
}

extension Action {
    public enum VisibilityFlag: String, Hashable, Codable {
        case shownInShortcuts
        case shownInSpotlight
        case shownBySiri
        case isApproved
    }
}

extension Action {
    public enum Kind: String, Codable {
        case nativeAction
        case siriIntent
        case appIntent
    }
}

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
    public struct PlatformAvailability: Hashable, Codable {
        public var platform: Platform
        
        public var introduced: Platform.Version?
        public var deprecated: Platform.Version?
        public var obsoleted: Platform.Version?
        
        public init(
            platform: Platform = .unspecified,
            introduced: Platform.Version? = nil,
            deprecated: Platform.Version? = nil,
            obsoleted: Platform.Version? = nil,
        ) {
            self.platform = platform
            self.introduced = introduced
            self.deprecated = deprecated
            self.obsoleted = obsoleted
        }
    }
}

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
