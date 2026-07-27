//
//  ToolKitToActionDrawer.swift
//  ActionDrawer
//
//  Created by Kenna Blackburn on 7/26/26.
//

import Foundation
import ToolKit
import ActionDrawer

extension ActionDrawer {
    public init(toolKit: ToolKit) throws {
        self.init(
            actions: try toolKit
                .tools
                .map({ try Action(tkTool: $0, toolKit: toolKit) }),
        )
    }
    
    public init(sqlite url: URL) throws {
        try self.init(toolKit: try ToolKit(sqlite: url))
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

extension Container {
    public static func id(
        tkContainerRowID rowID: Int,
        toolKit: ToolKit,
    ) throws -> ID {
        guard let row = toolKit
            .containerMetadatas
            .first(where: { $0.rowId == rowID })
        else {
            throw NSError(
                domain: "\(#fileID) \(Self.self).\(#function)",
                code: #line,
                userInfo: [
                    NSLocalizedDescriptionKey: "Could not find container for row id '\(rowID)'.",
                ],
            )
        }
        
        return row.id
    }
}

extension Action.Localization {
    public init(tkLocalization loc: ToolLocalizationRow) throws {
        self.init(
            locale: Locale(identifier: loc.locale),
            title: loc.name,
            resultName: loc.outputResultName,
            resultDescription: loc.descriptionResult,
            description: loc.descriptionSummary,
            dataAttribution: loc.descriptionAttribution,
            requirements: loc.descriptionRequires,
            notes: loc.descriptionNote,
            usage: try Usage(tkLocalizationUsage: loc.localizationUsage),
        )
    }
}

extension Set<Action.Localization> {
    public init(
        tkToolRowID rowID: Int,
        toolKit: ToolKit,
    ) throws {
        self = try Set(
            toolKit
                .toolLocalizations
                .filter({ $0.toolId == rowID })
                .map(Action.Localization.init(tkLocalization:))
        )
    }
}

extension Action.Localization.Usage {
    public init(tkLocalizationUsage usage: String) throws {
        switch usage {
        case "display":
            self = .display
        case "languageModel":
            self = .llm
        default:
            throw NSError(
                domain: "\(#fileID) \(Self.self).\(#function)",
                code: #line,
                userInfo: [
                    NSLocalizedDescriptionKey: "Got unknown usage case '\(usage)'.",
                ],
            )
        }
    }
}

extension Action.Icon {
    public init?(tkToolIcon icon: ToolKitProtoToolDefinition.Version1.ToolIcon) throws {
        switch icon.value {
        case .workflowAsset(let name):
            self = .workflowAsset(WorkflowAsset(name: name))
        case .symbol(let symbol):
            self = .symbol(
                Symbol(
                    name: symbol.name,
                    style: try Symbol.Style(tkSymbolStyle: symbol.style),
                    foregroundColor_raw: Symbol.Color_raw(rawValue: symbol.foreground),
                    backgroundColor_raw: symbol.hasBackground ? Symbol.Color_raw(rawValue: symbol.background) : nil,
                )
            )
        case .externalAsset(let asset):
            guard let bundle = Bundle(path: asset.bundlePath) else {
                throw NSError(
                    domain: "\(#fileID) \(Self.self).\(#function)",
                    code: #line,
                    userInfo: [
                        NSLocalizedDescriptionKey: "Unknown bundle path '\(asset.bundlePath)'.",
                    ],
                )
            }
            
            self = .externalAsset(ExternalAsset(bundle: bundle, name: asset.name)
            )
        case nil:
            return nil
        }
    }
}

extension Action.Icon.Symbol.Style {
    public init(tkSymbolStyle style: ToolKitProtoToolDefinition.Version1.ToolIcon.ToolSymbolIconStyle) throws {
        switch style {
        case .multicolor:
            self = .multicolor
        case .tinted:
            self = .tinted
        case .UNRECOGNIZED(let i):
            throw NSError(
                domain: "\(#fileID) \(Self.self).\(#function)",
                code: #line,
                userInfo: [
                    NSLocalizedDescriptionKey: "Unknown style '\(i)'.",
                ],
            )
        }
    }
}

extension Action.AuthPolicy {
    public init?(tkPolicy policy: String) throws {
        switch policy {
        case "requiresAuthenticationOnOrigin":
            self = .onOrigin
        case "requiresAuthenticationOnOriginAndRemote":
            self = .onOriginAndRemote
        case "none":
            return nil
        default:
            throw NSError(
                domain: "\(#fileID) \(Self.self).\(#function)",
                code: #line,
                userInfo: [
                    NSLocalizedDescriptionKey: "Got unknown auth policy '\(policy)'.",
                ],
            )
        }
    }
}

extension Action.Kind {
    public init(tkType type: String) throws {
        switch type {
        case "action":
            self = .nativeAction
        case "siriIntent":
            self = .siriIntent
        case "appIntent":
            self = .appIntent
        default:
            throw NSError(
                domain: "\(#fileID) \(Self.self).\(#function)",
                code: #line,
                userInfo: [
                    NSLocalizedDescriptionKey: "Got unknown tool type '\(type)'.",
                ],
            )
        }
    }
}

extension Set<Action.Flag> {
    public init(tkBits bits: Int) {
        self.init(bits: bits, offsets: [
            (.opensAppWhenRun, 0),
            (.isDeprecated, 1),
            (.isUndiscoverable, 2),
            (.doesNotImplementPerform, 3),
            (.showsOpenWhenRun, 4),
            (.outputHasSnippet, 5),
            (.outputProvidesDialog, 6),
            (.isHomeResidentCompatible, 7),
        ])
    }
}

extension Set<Action.VisibilityFlag> {
    public init(tkBits bits: Int) {
        self.init(bits: bits, offsets: [
            (.shownInShortcuts, 0),
            (.shownBySiri, 1),
            (.isApproved, 2),
            (.shownInSpotlight, 3),
        ])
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
            throw NSError(
                domain: "\(#fileID) \(Self.self).\(#function)",
                code: #line,
                userInfo: [
                    NSLocalizedDescriptionKey: "Got unknown device capability type case '\(i)'.",
                ],
            )
        }
    }
}

extension Requirement.PlatformAvailability {
    public init(tkAnnotation anno: ToolKitProtoRuntimeRequirement.AvailabilityAnnotation) throws {
        self.init(
            platform: try Platform(tkPlatform: anno.platform),
            introduced: anno.hasIntroducingVersion ? Platform.Version(tkVersion: anno.introducingVersion) : nil,
            deprecated: anno.hasDeprecatingVersion ? Platform.Version(tkVersion: anno.deprecatingVersion) : nil,
            obsoleted: anno.hasObsoletingVersion ? Platform.Version(tkVersion: anno.obsoletingVersion) : nil,
        )
    }
}

extension Platform.Version {
    public init(tkVersion version: ToolKitProtoRuntimePlatformVersion) {
        self.init(
            major: Int(version.major),
            minor: Int(version.minor),
            patch: Int(version.patch),
            isWildcard: version.isWildcard,
        )
    }
}

extension Platform {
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
            throw NSError(
                domain: "\(#fileID) \(Self.self).\(#function)",
                code: #line,
                userInfo: [
                    NSLocalizedDescriptionKey: "Got unknown platform case '\(i)'.",
                ],
            )
        }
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
            throw NSError(
                domain: "\(#fileID) \(Self.self).\(#function)",
                code: #line,
                userInfo: [
                    NSLocalizedDescriptionKey: "Got unknown device state case '\(i)'.",
                ],
            )
        }
    }
}
