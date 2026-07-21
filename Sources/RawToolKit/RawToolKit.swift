//
//  RawToolKit.swift
//  ActionDrawer
//
//  Created by Kenna Blackburn on 7/20/26.
//

import Foundation
import SQLite3

public struct RawToolKit: Codable {
    public var tools: [ToolRow]
    public var toolOutputTypes: [ToolOutputTypeRow]
    public var systemToolProtocols: [SystemToolProtocolRow]
    public var toolLocalizations: [ToolLocalizationRow]
    public var parameters: [ParameterRow]
    public var toolParameterTypes: [ToolParameterTypeRow]
    public var parameterLocalizations: [ParameterLocalizationRow]
    public var categorys: [CategoryRow]
    public var searchKeywords: [SearchKeywordRow]
    public var systemTypeProtocols: [SystemTypeProtocolRow]
    public var typeCoercions: [TypeCoercionRow]
    public var utTypeCoercions: [UTTypeCoercionRow]
    public var types: [TypeRow]
    public var typeDisplayRepresentations: [TypeDisplayRepresentationRow]
    public var entityPropertys: [EntityPropertyRow]
    public var entityPropertyLocalizations: [EntityPropertyLocalizationRow]
    public var enumerationCases: [EnumerationCaseRow]
    public var predicateTemplates: [PredicateTemplateRow]
    public var metadatas: [MetadataRow]
    public var containerMetadatas: [ContainerMetadataRow]
    public var additionalToolAttributionContainers: [AdditionalToolAttributionContainerRow]
    public var containerMetadataLocalizations: [ContainerMetadataLocalizationRow]
    public var containerMetadataSynonyms: [ContainerMetadataSynonymRow]
    public var sampleInvocations: [SampleInvocationRow]
    public var sampleInvocationPhrases: [SampleInvocationPhraseRow]
    public var launchServicesStates: [LaunchServicesStateRow]
    public var linkStates: [LinkStateRow]
    public var linkActionIdentifiers: [LinkActionIdentifierRow]
    public var triggers: [TriggerRow]
    public var triggerLocalizations: [TriggerLocalizationRow]
    public var triggerParameters: [TriggerParameterRow]
    public var triggerParameterLocalizations: [TriggerParameterLocalizationRow]
    public var triggerOutputTypes: [TriggerOutputTypeRow]
    public var toolCascadeSharedIdentifiers: [ToolCascadeSharedIdentifierRow]
    
    public init(sqlite url: URL) throws {
        var db: OpaquePointer?
        let openCode = sqlite3_open_v2(url.path(), &db, SQLITE_OPEN_READONLY, nil)
        guard let db, openCode == SQLITE_OK else {
            throw SQLiteError.failedOpen(code: openCode)
        }
        
        self.tools = try ToolRow.fetchAll(db: db)
        self.toolOutputTypes = try ToolOutputTypeRow.fetchAll(db: db)
        self.systemToolProtocols = try SystemToolProtocolRow.fetchAll(db: db)
        self.toolLocalizations = try ToolLocalizationRow.fetchAll(db: db)
        self.parameters = try ParameterRow.fetchAll(db: db)
        self.toolParameterTypes = try ToolParameterTypeRow.fetchAll(db: db)
        self.parameterLocalizations = try ParameterLocalizationRow.fetchAll(db: db)
        self.categorys = try CategoryRow.fetchAll(db: db)
        self.searchKeywords = try SearchKeywordRow.fetchAll(db: db)
        self.systemTypeProtocols = try SystemTypeProtocolRow.fetchAll(db: db)
        self.typeCoercions = try TypeCoercionRow.fetchAll(db: db)
        self.utTypeCoercions = try UTTypeCoercionRow.fetchAll(db: db)
        self.types = try TypeRow.fetchAll(db: db)
        self.typeDisplayRepresentations = try TypeDisplayRepresentationRow.fetchAll(db: db)
        self.entityPropertys = try EntityPropertyRow.fetchAll(db: db)
        self.entityPropertyLocalizations = try EntityPropertyLocalizationRow.fetchAll(db: db)
        self.enumerationCases = try EnumerationCaseRow.fetchAll(db: db)
        self.predicateTemplates = try PredicateTemplateRow.fetchAll(db: db)
        self.metadatas = try MetadataRow.fetchAll(db: db)
        self.containerMetadatas = try ContainerMetadataRow.fetchAll(db: db)
        self.additionalToolAttributionContainers = try AdditionalToolAttributionContainerRow.fetchAll(db: db)
        self.containerMetadataLocalizations = try ContainerMetadataLocalizationRow.fetchAll(db: db)
        self.containerMetadataSynonyms = try ContainerMetadataSynonymRow.fetchAll(db: db)
        self.sampleInvocations = try SampleInvocationRow.fetchAll(db: db)
        self.sampleInvocationPhrases = try SampleInvocationPhraseRow.fetchAll(db: db)
        self.launchServicesStates = try LaunchServicesStateRow.fetchAll(db: db)
        self.linkStates = try LinkStateRow.fetchAll(db: db)
        self.linkActionIdentifiers = try LinkActionIdentifierRow.fetchAll(db: db)
        self.triggers = try TriggerRow.fetchAll(db: db)
        self.triggerLocalizations = try TriggerLocalizationRow.fetchAll(db: db)
        self.triggerParameters = try TriggerParameterRow.fetchAll(db: db)
        self.triggerParameterLocalizations = try TriggerParameterLocalizationRow.fetchAll(db: db)
        self.triggerOutputTypes = try TriggerOutputTypeRow.fetchAll(db: db)
        self.toolCascadeSharedIdentifiers = try ToolCascadeSharedIdentifierRow.fetchAll(db: db)
        
        let closeCode = sqlite3_close_v2(db)
        guard closeCode == SQLITE_OK else {
            throw SQLiteError.failedClose(code: closeCode)
        }
    }
    
    public func data(prettyPrint: Bool = false) throws -> Data {
        let encoder = JSONEncoder()
        if prettyPrint {
            encoder.outputFormatting.insert(.prettyPrinted)
        }
        return try encoder.encode(self)
    }
    
    public init(data: Data) throws {
        let decoder = JSONDecoder()
        self = try decoder.decode(Self.self, from: data)
    }
}



