//
//  Rows.swift
//  ActionDrawer
//
//  Created by Kenna Blackburn on 7/21/26.
//

import Foundation

extension RawToolKit {
    // CREATE TABLE IF NOT EXISTS "Tools" ("rowId" INTEGER PRIMARY KEY AUTOINCREMENT, "id" TEXT NOT NULL, "toolType" TEXT NOT NULL, "flags" INTEGER NOT NULL, "visibilityFlags" INTEGER NOT NULL, "requirements" BLOB NOT NULL, "authenticationPolicy" TEXT NOT NULL, "customIcon" BLOB, "deprecationReplacementId" TEXT, "sourceActionProvider" TEXT, "outputTypeInstance" BLOB, "sourceContainerId" INTEGER NOT NULL, "attributionContainerId" INTEGER, UNIQUE ("id", "sourceContainerId"), FOREIGN KEY ("sourceContainerId") REFERENCES "ContainerMetadata"("rowId") ON DELETE CASCADE, FOREIGN KEY ("attributionContainerId") REFERENCES "ContainerMetadata"("rowId") ON DELETE SET NULL)
    public struct ToolRow: RowProtocol, Codable {
        static let tableName: String = "Tools"
        
        public var rowId: Int
        public var id: String
        public var toolType: String
        public var flags: Int
        public var visibilityFlags: Int
        public var requirements: Data
        public var authenticationPolicy: String
        public var customIcon: Data?
        public var deprecationReplacementId: String?
        public var sourceActionProvider: String?
        public var outputTypeInstance: Data?
        public var sourceContainerId: Int
        public var attributionContainerId: Int?
        
        init(query q: OpaquePointer) throws {
            self.rowId = Self.int(q, 0)
            self.id = Self.string(q, 1)
            self.toolType = Self.string(q, 2)
            self.flags = Self.int(q, 3)
            self.visibilityFlags = Self.int(q, 4)
            self.requirements = Self.data(q, 5)
            self.authenticationPolicy = Self.string(q, 6)
            self.customIcon = Self.maybe(Self.data(_:_:), q, 7)
            self.deprecationReplacementId = Self.maybe(Self.string(_:_:), q, 8)
            self.sourceActionProvider = Self.maybe(Self.string(_:_:), q, 9)
            self.outputTypeInstance = Self.maybe(Self.data(_:_:), q, 10)
            self.sourceContainerId = Self.int(q, 11)
            self.attributionContainerId = Self.maybe(Self.int(_:_:), q, 12)
        }
    }
    
    // CREATE TABLE IF NOT EXISTS "ToolOutputTypes" ("toolId" INTEGER NOT NULL, "typeIdentifier" TEXT NOT NULL, UNIQUE ("toolId", "typeIdentifier"), FOREIGN KEY ("toolId") REFERENCES "Tools"("rowId") ON DELETE CASCADE)
    public struct ToolOutputTypeRow: RowProtocol, Codable {
        static let tableName: String = "ToolOutputTypes"
        
        public var toolId: Int
        public var typeIdentifier: String
        
        init(query q: OpaquePointer) throws {
            self.toolId = Self.int(q, 0)
            self.typeIdentifier = Self.string(q, 1)
        }
    }
    
    // CREATE TABLE IF NOT EXISTS "SystemToolProtocols" ("toolId" INTEGER NOT NULL, "identifier" TEXT NOT NULL, "protocol" BLOB NOT NULL, FOREIGN KEY ("toolId") REFERENCES "Tools"("rowId") ON DELETE CASCADE)
    public struct SystemToolProtocolRow: RowProtocol, Codable {
        static let tableName: String = "SystemToolProtocols"
        
        public var toolId: Int
        public var identifier: String
        public var `protocol`: Data
        
        init(query q: OpaquePointer) throws {
            self.toolId = Self.int(q, 0)
            self.identifier = Self.string(q, 1)
            self.`protocol` = Self.data(q, 2)
        }
    }
    
    // CREATE TABLE IF NOT EXISTS "ToolLocalizations" ("toolId" INTEGER NOT NULL, "locale" TEXT NOT NULL, "name" TEXT NOT NULL, "outputResultName" TEXT, "descriptionSummary" TEXT, "descriptionAttribution" TEXT, "descriptionResult" TEXT, "descriptionNote" TEXT, "descriptionRequires" TEXT, "deprecationMessage" TEXT, "localizationUsage" TEXT NOT NULL, PRIMARY KEY ("toolId", "locale", "localizationUsage"), FOREIGN KEY ("toolId") REFERENCES "Tools"("rowId") ON DELETE CASCADE)
    public struct ToolLocalizationRow: RowProtocol, Codable {
        static let tableName: String = "ToolLocalizations"
        
        public var toolId: Int
        public var locale: String
        public var name: String
        public var outputResultName: String?
        public var descriptionSummary: String?
        public var descriptionAttribution: String?
        public var descriptionResult: String?
        public var descriptionNote: String?
        public var descriptionRequires: String?
        public var deprecationMessage: String?
        public var localizationUsage: String
        
        init(query q: OpaquePointer) throws {
            self.toolId = Self.int(q, 0)
            self.locale = Self.string(q, 1)
            self.name = Self.string(q, 2)
            self.outputResultName = Self.maybe(Self.string(_:_:), q, 3)
            self.descriptionSummary = Self.maybe(Self.string(_:_:), q, 4)
            self.descriptionAttribution = Self.maybe(Self.string(_:_:), q, 5)
            self.descriptionResult = Self.maybe(Self.string(_:_:), q, 6)
            self.descriptionNote = Self.maybe(Self.string(_:_:), q, 7)
            self.descriptionRequires = Self.maybe(Self.string(_:_:), q, 8)
            self.deprecationMessage = Self.maybe(Self.string(_:_:), q, 9)
            self.localizationUsage = Self.string(q, 10)
        }
    }
    
    
    // CREATE TABLE IF NOT EXISTS "Parameters" ("typeInstance" BLOB NOT NULL, "key" TEXT NOT NULL, "sortOrder" INTEGER NOT NULL, "relationships" BLOB NOT NULL, "flags" INTEGER NOT NULL, "toolId" INTEGER NOT NULL, PRIMARY KEY ("toolId", "key"), FOREIGN KEY ("toolId") REFERENCES "Tools"("rowId") ON DELETE CASCADE)
    public struct ParameterRow: RowProtocol, Codable {
        static let tableName: String = "Parameters"
        
        public var typeInstance: Data
        public var key: String
        public var sortOrder: Int
        public var relationships: Data
        public var flags: Int
        public var toolId: Int
        
        init(query q: OpaquePointer) throws {
            self.typeInstance = Self.data(q, 0)
            self.key = Self.string(q, 1)
            self.sortOrder = Self.int(q, 2)
            self.relationships = Self.data(q, 3)
            self.flags = Self.int(q, 4)
            self.toolId = Self.int(q, 5)
        }
    }
    
    // CREATE TABLE "ToolParameterTypes" ("toolId" INTEGER NOT NULL, "key" TEXT NOT NULL, "typeId" INTEGER NOT NULL, PRIMARY KEY ("toolId", "key", "typeId"), FOREIGN KEY ("typeId") REFERENCES "Types"("rowId") ON DELETE CASCADE, FOREIGN KEY ("toolId", "key") REFERENCES "Parameters"("toolId", "key") ON DELETE CASCADE)
    public struct ToolParameterTypeRow: RowProtocol, Codable {
        static let tableName: String = "ToolParameterTypes"
        
        public var toolId: Int
        public var key: String
        public var typeId: Int
        
        init(query q: OpaquePointer) throws {
            self.toolId = Self.int(q, 0)
            self.key = Self.string(q, 1)
            self.typeId = Self.int(q, 2)
        }
    }
    
    // CREATE TABLE IF NOT EXISTS "ParameterLocalizations" ("toolId" INTEGER NOT NULL, "key" TEXT NOT NULL, "locale" TEXT NOT NULL, "name" TEXT NOT NULL, "description" TEXT, "trueString" TEXT, "falseString" TEXT, PRIMARY KEY ("toolId", "key", "locale"), FOREIGN KEY ("toolId") REFERENCES "Tools"("rowId") ON DELETE CASCADE, FOREIGN KEY ("toolId", "key") REFERENCES "Parameters"("toolId", "key") ON DELETE CASCADE)
    public struct ParameterLocalizationRow: RowProtocol, Codable {
        static let tableName: String = "ParameterLocalizations"
        
        public var toolId: Int
        public var key: String
        public var locale: String
        public var name: String
        public var description: String?
        public var trueString: String?
        public var falseString: String?
        
        init(query q: OpaquePointer) throws {
            self.toolId = Self.int(q, 0)
            self.key = Self.string(q, 1)
            self.locale = Self.string(q, 2)
            self.name = Self.string(q, 3)
            self.description = Self.maybe(Self.string(_:_:), q, 4)
            self.trueString = Self.maybe(Self.string(_:_:), q, 5)
            self.falseString = Self.maybe(Self.string(_:_:), q, 6)
        }
    }
    
    // CREATE TABLE IF NOT EXISTS "Categories" ("toolId" INTEGER NOT NULL, "locale" TEXT NOT NULL, "category" TEXT NOT NULL, PRIMARY KEY ("toolId", "category", "locale"), FOREIGN KEY ("toolId") REFERENCES "Tools"("rowId") ON DELETE CASCADE)
    public struct CategoryRow: RowProtocol, Codable {
        static let tableName: String = "Categories"
        
        public var toolId: Int
        public var locale: String
        public var category: String
        
        init(query q: OpaquePointer) throws {
            self.toolId = Self.int(q, 0)
            self.locale = Self.string(q, 1)
            self.category = Self.string(q, 2)
        }
    }
    
    // CREATE TABLE IF NOT EXISTS "SearchKeywords" ("toolId" INTEGER NOT NULL, "locale" TEXT NOT NULL, "keyword" TEXT NOT NULL, "order" INTEGER NOT NULL, PRIMARY KEY ("toolId", "locale", "keyword"), FOREIGN KEY ("toolId") REFERENCES "Tools"("rowId") ON DELETE CASCADE)
    public struct SearchKeywordRow: RowProtocol, Codable {
        static let tableName: String = "SearchKeywords"
        
        public var toolId: Int
        public var locale: String
        public var keyword: String
        public var order: Int
        
        init(query q: OpaquePointer) throws {
            self.toolId = Self.int(q, 0)
            self.locale = Self.string(q, 1)
            self.keyword = Self.string(q, 2)
            self.order = Self.int(q, 3)
        }
    }
    
    // CREATE TABLE IF NOT EXISTS "SystemTypeProtocols" ("typeId" INTEGER NOT NULL, "identifier" TEXT NOT NULL, "protocol" BLOB NOT NULL, PRIMARY KEY ("typeId", "protocol"), FOREIGN KEY ("typeId") REFERENCES "Types"("rowId") ON DELETE CASCADE)
    public struct SystemTypeProtocolRow: RowProtocol, Codable {
        static let tableName: String = "SystemTypeProtocols"
        
        public var typeId: Int
        public var identifier: String
        public var `protocol`: Data
        
        init(query q: OpaquePointer) throws {
            self.typeId = Self.int(q, 0)
            self.identifier = Self.string(q, 1)
            self.`protocol` = Self.data(q, 2)
        }
    }
    
    // CREATE TABLE IF NOT EXISTS "TypeCoercions" ("typeId" TEXT NOT NULL, "coercionDefinition" BLOB NOT NULL, FOREIGN KEY ("typeId") REFERENCES "Types"("rowId") ON DELETE CASCADE)
    public struct TypeCoercionRow: RowProtocol, Codable {
        static let tableName: String = "TypeCoercions"
        
        public var typeId: String
        public var coercionDefinition: Data
        
        init(query q: OpaquePointer) throws {
            self.typeId = Self.string(q, 0)
            self.coercionDefinition = Self.data(q, 1)
        }
    }
    
    // CREATE TABLE IF NOT EXISTS "UTTypeCoercions" ("typeId" TEXT NOT NULL, "coercionIdentifier" TEXT NOT NULL, PRIMARY KEY ("typeId", "coercionIdentifier"), FOREIGN KEY ("typeId") REFERENCES "Types"("rowId") ON DELETE CASCADE)
    public struct UTTypeCoercionRow: RowProtocol, Codable {
        static let tableName: String = "UTTypeCoercions"
        
        public var typeId: String
        public var coercionIdentifier: String
        
        init(query q: OpaquePointer) throws {
            self.typeId = Self.string(q, 0)
            self.coercionIdentifier = Self.string(q, 1)
        }
    }
    
    // CREATE TABLE IF NOT EXISTS "Types" ("rowId" TEXT PRIMARY KEY NOT NULL, "id" BLOB NOT NULL, "sourceContainerId" INTEGER NOT NULL, "kind" INTEGER NOT NULL, "runtimeFlags" INTEGER, "runtimeRequirements" BLOB, FOREIGN KEY ("sourceContainerId") REFERENCES "ContainerMetadata"("rowId") ON DELETE CASCADE)
    public struct TypeRow: RowProtocol, Codable {
        static let tableName: String = "Types"
        
        public var rowId: String
        public var id: Data
        public var sourceContainerId: Int
        public var kind: Int
        public var runtimeFlags: Int?
        public var runtimeRequirements: Data?
        
        init(query q: OpaquePointer) throws {
            self.rowId = Self.string(q, 0)
            self.id = Self.data(q, 1)
            self.sourceContainerId = Self.int(q, 2)
            self.kind = Self.int(q, 3)
            self.runtimeFlags = Self.maybe(Self.int(_:_:), q, 4)
            self.runtimeRequirements = Self.maybe(Self.data(_:_:), q, 5)
        }
    }
    
    // CREATE TABLE IF NOT EXISTS "TypeDisplayRepresentations" ("typeId" TEXT NOT NULL, "locale" TEXT NOT NULL, "name" TEXT NOT NULL, "numericFormat" TEXT, "synonyms" BLOB NOT NULL, PRIMARY KEY ("typeId", "locale"), FOREIGN KEY ("typeId") REFERENCES "Types"("rowId") ON DELETE CASCADE)
    public struct TypeDisplayRepresentationRow: RowProtocol, Codable {
        static let tableName: String = "TypeDisplayRepresentations"
        
        public var typeId: String
        public var locale: String
        public var name: String
        public var numericFormat: String?
        public var synonyms: Data
        
        init(query q: OpaquePointer) throws {
            self.typeId = Self.string(q, 0)
            self.locale = Self.string(q, 1)
            self.name = Self.string(q, 2)
            self.numericFormat = Self.maybe(Self.string(_:_:), q, 3)
            self.synonyms = Self.data(q, 4)
        }
    }
    
    // CREATE TABLE IF NOT EXISTS "EntityProperties" ("id" TEXT NOT NULL, "typeId" TEXT NOT NULL, "typeInstance" BLOB NOT NULL, "spotlightAttributeKey" TEXT, "spotlightCustomAttributeKey" TEXT, PRIMARY KEY ("id", "typeId"), FOREIGN KEY ("typeId") REFERENCES "Types"("rowId") ON DELETE CASCADE)
    public struct EntityPropertyRow: RowProtocol, Codable {
        static let tableName: String = "EntityProperties"
        
        public var id: String
        public var typeId: String
        public var typeInstance: Data
        public var spotlightAttributeKey: String?
        public var spotlightCustomAttributeKey: String?
        
        init(query q: OpaquePointer) throws {
            self.id = Self.string(q, 0)
            self.typeId = Self.string(q, 1)
            self.typeInstance = Self.data(q, 2)
            self.spotlightAttributeKey = Self.maybe(Self.string(_:_:), q, 3)
            self.spotlightCustomAttributeKey = Self.maybe(Self.string(_:_:), q, 4)
        }
    }
    
    // CREATE TABLE IF NOT EXISTS "EntityPropertyLocalizations" ("typeId" TEXT NOT NULL, "propertyId" TEXT NOT NULL, "locale" TEXT NOT NULL, "displayName" TEXT NOT NULL, PRIMARY KEY ("propertyId", "locale", "typeId"), FOREIGN KEY ("propertyId", "typeId") REFERENCES "EntityProperties"("id", "typeId") ON DELETE CASCADE)
    public struct EntityPropertyLocalizationRow: RowProtocol, Codable {
        static let tableName: String = "EntityPropertyLocalizations"
        
        public var typeId: String
        public var propertyId: String
        public var locale: String
        public var displayName: String
        
        init(query q: OpaquePointer) throws {
            self.typeId = Self.string(q, 0)
            self.propertyId = Self.string(q, 1)
            self.locale = Self.string(q, 2)
            self.displayName = Self.string(q, 3)
        }
    }
    
    // CREATE TABLE IF NOT EXISTS "EnumerationCases" ("typeId" TEXT NOT NULL, "locale" TEXT NOT NULL, "id" TEXT NOT NULL, "title" TEXT, "subtitle" BLOB, "altText" BLOB, "image" BLOB, "snippetPluginModel" BLOB, "synonyms" BLOB NOT NULL, PRIMARY KEY ("typeId", "id", "locale"), FOREIGN KEY ("typeId") REFERENCES "Types"("rowId") ON DELETE CASCADE)
    public struct EnumerationCaseRow: RowProtocol, Codable {
        static let tableName: String = "EnumerationCases"
        
        public var typeId: String
        public var locale: String
        public var id: String
        public var title: String?
        public var subtitle: Data?
        public var altText: Data?
        public var image: Data?
        public var snippetPluginModel: Data?
        public var synonyms: Data
        
        init(query q: OpaquePointer) throws {
            self.typeId = Self.string(q, 0)
            self.locale = Self.string(q, 1)
            self.id = Self.string(q, 2)
            self.title = Self.maybe(Self.string(_:_:), q, 3)
            self.subtitle = Self.maybe(Self.data(_:_:), q, 4)
            self.altText = Self.maybe(Self.data(_:_:), q, 5)
            self.image = Self.maybe(Self.data(_:_:), q, 6)
            self.snippetPluginModel = Self.maybe(Self.data(_:_:), q, 7)
            self.synonyms = Self.data(q, 8)
        }
    }
    
    // CREATE TABLE IF NOT EXISTS "PredicateTemplates" ("typeId" TEXT NOT NULL, "comparison" BLOB NOT NULL, "stringSearch" BLOB, "valueSearch" BLOB, "idSearch" BLOB, "searchableItem" BLOB, "all" BLOB, "unique" BLOB, "valid" BLOB, "suggested" BLOB, "metadata" BLOB, PRIMARY KEY ("typeId"), FOREIGN KEY ("typeId") REFERENCES "Types"("rowId") ON DELETE CASCADE)
    public struct PredicateTemplateRow: RowProtocol, Codable {
        static let tableName: String = "PredicateTemplates"
        
        public var typeId: String
        public var comparison: Data
        public var stringSearch: Data?
        public var valueSearch: Data?
        public var idSearch: Data?
        public var searchableItem: Data?
        public var all: Data?
        public var unique: Data?
        public var valid: Data?
        public var suggested: Data?
        public var metadata: Data?
        
        init(query q: OpaquePointer) throws {
            self.typeId = Self.string(q, 0)
            self.comparison = Self.data(q, 1)
            self.stringSearch = Self.maybe(Self.data(_:_:), q, 2)
            self.valueSearch = Self.maybe(Self.data(_:_:), q, 3)
            self.idSearch = Self.maybe(Self.data(_:_:), q, 4)
            self.searchableItem = Self.maybe(Self.data(_:_:), q, 5)
            self.all = Self.maybe(Self.data(_:_:), q, 6)
            self.unique = Self.maybe(Self.data(_:_:), q, 7)
            self.valid = Self.maybe(Self.data(_:_:), q, 8)
            self.suggested = Self.maybe(Self.data(_:_:), q, 9)
            self.metadata = Self.maybe(Self.data(_:_:), q, 10)
        }
    }
    
    // CREATE TABLE IF NOT EXISTS "Metadata" ("key" TEXT PRIMARY KEY NOT NULL, "value" BLOB NOT NULL)
    public struct MetadataRow: RowProtocol, Codable {
        static let tableName: String = "Metadata"
        
        public var key: String
        public var value: Data
        
        init(query q: OpaquePointer) throws {
            self.key = Self.string(q, 0)
            self.value = Self.data(q, 1)
        }
    }
    
    // CREATE TABLE IF NOT EXISTS "ContainerMetadata" ("rowId" INTEGER PRIMARY KEY AUTOINCREMENT, "id" TEXT NOT NULL, "bundleVersion" TEXT NOT NULL, "teamId" TEXT NOT NULL, "deviceId" TEXT NOT NULL, "origin" INTEGER NOT NULL, "containerType" INTEGER NOT NULL, UNIQUE ("id", "bundleVersion", "deviceId"))
    public struct ContainerMetadataRow: RowProtocol, Codable {
        static let tableName: String = "ContainerMetadata"
        
        public var rowId: Int
        public var id: String
        public var bundleVersion: String
        public var teamId: String
        public var deviceId: String
        public var origin: Int
        public var containerType: Int
        
        init(query q: OpaquePointer) throws {
            self.rowId = Self.int(q, 0)
            self.id = Self.string(q, 1)
            self.bundleVersion = Self.string(q, 2)
            self.teamId = Self.string(q, 3)
            self.deviceId = Self.string(q, 4)
            self.origin = Self.int(q, 5)
            self.containerType = Self.int(q, 6)
        }
    }
    
    // CREATE TABLE IF NOT EXISTS "AdditionalToolAttributionContainers" ("toolId" INTEGER NOT NULL, "containerId" TEXT NOT NULL, PRIMARY KEY ("toolId", "containerId"), FOREIGN KEY ("toolId") REFERENCES "Tools"("rowId") ON DELETE CASCADE, FOREIGN KEY ("containerId") REFERENCES "ContainerMetadata"("rowId") ON DELETE CASCADE)
    public struct AdditionalToolAttributionContainerRow: RowProtocol, Codable {
        static let tableName: String = "AdditionalToolAttributionContainers"
        
        public var toolId: Int
        public var containerId: String
        
        init(query q: OpaquePointer) throws {
            self.toolId = Self.int(q, 0)
            self.containerId = Self.string(q, 1)
        }
    }
    
    // CREATE TABLE IF NOT EXISTS "ContainerMetadataLocalizations" ("containerId" INTEGER NOT NULL, "locale" TEXT NOT NULL, "name" TEXT NOT NULL, PRIMARY KEY ("containerId", "locale"), FOREIGN KEY ("containerId") REFERENCES "ContainerMetadata"("rowId") ON DELETE CASCADE)
    public struct ContainerMetadataLocalizationRow: RowProtocol, Codable {
        static let tableName: String = "ContainerMetadataLocalizations"
        
        public var containerId: Int
        public var locale: String
        public var name: String
        
        init(query q: OpaquePointer) throws {
            self.containerId = Self.int(q, 0)
            self.locale = Self.string(q, 1)
            self.name = Self.string(q, 2)
        }
    }
    
    // CREATE TABLE IF NOT EXISTS "ContainerMetadataSynonyms" ("containerId" INTEGER NOT NULL, "locale" TEXT NOT NULL, "synonym" TEXT NOT NULL, "order" INTEGER NOT NULL, PRIMARY KEY ("containerId", "locale", "synonym"), FOREIGN KEY ("containerId") REFERENCES "ContainerMetadata"("rowId") ON DELETE CASCADE)
    public struct ContainerMetadataSynonymRow: RowProtocol, Codable {
        static let tableName: String = "ContainerMetadataSynonyms"
        
        public var containerId: Int
        public var locale: String
        public var synonym: String
        public var order: Int
        
        init(query q: OpaquePointer) throws {
            self.containerId = Self.int(q, 0)
            self.locale = Self.string(q, 1)
            self.synonym = Self.string(q, 2)
            self.order = Self.int(q, 3)
        }
    }
    
    // CREATE TABLE IF NOT EXISTS "SampleInvocation" ("rowId" INTEGER PRIMARY KEY AUTOINCREMENT, "toolId" INTEGER NOT NULL, "parameterKey" TEXT, "expectedResult" TEXT, FOREIGN KEY ("toolId") REFERENCES "Tools"("rowId") ON DELETE CASCADE, FOREIGN KEY ("toolId", "parameterKey") REFERENCES "Parameters"("toolId", "key") ON DELETE CASCADE)
    public struct SampleInvocationRow: RowProtocol, Codable {
        static let tableName: String = "SampleInvocation"
        
        public var rowId: Int
        public var toolId: Int
        public var parameterKey: String?
        public var expectedResult: String?
        
        init(query q: OpaquePointer) throws {
            self.rowId = Self.int(q, 0)
            self.toolId = Self.int(q, 1)
            self.parameterKey = Self.maybe(Self.string(_:_:), q, 2)
            self.expectedResult = Self.maybe(Self.string(_:_:), q, 3)
        }
    }
    
    // CREATE TABLE IF NOT EXISTS "SampleInvocationPhrase" ("rowId" INTEGER PRIMARY KEY AUTOINCREMENT, "invocationId" INTEGER NOT NULL, "annotation" INTEGER NOT NULL, "phrase" TEXT NOT NULL, FOREIGN KEY ("invocationId") REFERENCES "SampleInvocation"("rowId") ON DELETE CASCADE)
    public struct SampleInvocationPhraseRow: RowProtocol, Codable {
        static let tableName: String = "SampleInvocationPhrase"
        
        public var rowId: Int
        public var invocationId: Int
        public var annotation: Int
        public var phrase: String
        
        init(query q: OpaquePointer) throws {
            self.rowId = Self.int(q, 0)
            self.invocationId = Self.int(q, 1)
            self.annotation = Self.int(q, 2)
            self.phrase = Self.string(q, 3)
        }
    }
    
    // CREATE TABLE IF NOT EXISTS "LaunchServicesState" ("bundleId" TEXT PRIMARY KEY NOT NULL, "persistentIdentifier" BLOB NOT NULL)
    public struct LaunchServicesStateRow: RowProtocol, Codable {
        static let tableName: String = "LaunchServicesState"
        
        public var bundleId: String
        public var persistentIdentifier: Data
        
        init(query q: OpaquePointer) throws {
            self.bundleId = Self.string(q, 0)
            self.persistentIdentifier = Self.data(q, 1)
        }
    }
    
    // CREATE TABLE IF NOT EXISTS "LinkState" ("containerId" TEXT PRIMARY KEY NOT NULL, "installIdentifier" BLOB NOT NULL)
    public struct LinkStateRow: RowProtocol, Codable {
        static let tableName: String = "LinkState"
        
        public var containerId: String
        public var installIdentifier: Data
        
        init(query q: OpaquePointer) throws {
            self.containerId = Self.string(q, 0)
            self.installIdentifier = Self.data(q, 1)
        }
    }
    
    // CREATE TABLE IF NOT EXISTS "LinkActionIdentifiers" ("identifier" TEXT NOT NULL, "toolId" INTEGER NOT NULL, UNIQUE ("toolId", "identifier"), FOREIGN KEY ("toolId") REFERENCES "Tools"("rowId") ON DELETE CASCADE)
    public struct LinkActionIdentifierRow: RowProtocol, Codable {
        static let tableName: String = "LinkActionIdentifiers"
        
        public var identifier: String
        public var toolId: Int
        
        init(query q: OpaquePointer) throws {
            self.identifier = Self.string(q, 0)
            self.toolId = Self.int(q, 1)
        }
    }
    
    // CREATE TABLE IF NOT EXISTS "Triggers" ("rowId" INTEGER PRIMARY KEY AUTOINCREMENT, "id" TEXT NOT NULL, "flags" INTEGER NOT NULL, "requirements" BLOB NOT NULL, "outputTypeInstance" BLOB)
    public struct TriggerRow: RowProtocol, Codable {
        static let tableName: String = "Triggers"
        
        public var rowId: Int
        public var id: String
        public var flags: Int
        public var requirements: Data
        public var outputTypeInstance: Data?
        
        init(query q: OpaquePointer) throws {
            self.rowId = Self.int(q, 0)
            self.id = Self.string(q, 1)
            self.flags = Self.int(q, 2)
            self.requirements = Self.data(q, 3)
            self.outputTypeInstance = Self.maybe(Self.data(_:_:), q, 4)
        }
    }
    
    // CREATE TABLE IF NOT EXISTS "TriggerLocalizations" ("triggerId" INTEGER NOT NULL, "locale" TEXT NOT NULL, "name" TEXT NOT NULL, "outputResultName" TEXT, "descriptionSummary" TEXT, PRIMARY KEY ("triggerId", "locale"), FOREIGN KEY ("triggerId") REFERENCES "Triggers"("rowId") ON DELETE CASCADE)
    public struct TriggerLocalizationRow: RowProtocol, Codable {
        static let tableName: String = "TriggerLocalizations"
        
        public var triggerId: Int
        public var locale: String
        public var name: String
        public var outputResultName: String?
        public var descriptionSummary: String?
        
        init(query q: OpaquePointer) throws {
            self.triggerId = Self.int(q, 0)
            self.locale = Self.string(q, 1)
            self.name = Self.string(q, 2)
            self.outputResultName = Self.maybe(Self.string(_:_:), q, 3)
            self.descriptionSummary = Self.maybe(Self.string(_:_:), q, 4)
        }
    }
    
    // CREATE TABLE IF NOT EXISTS "TriggerParameters" ("typeInstance" BLOB NOT NULL, "key" TEXT NOT NULL, "sortOrder" INTEGER NOT NULL, "relationships" BLOB NOT NULL, "flags" INTEGER NOT NULL, "typeId" TEXT NOT NULL, "triggerId" INTEGER NOT NULL, PRIMARY KEY ("triggerId", "key"), FOREIGN KEY ("triggerId") REFERENCES "Triggers"("rowId") ON DELETE CASCADE, FOREIGN KEY ("typeId") REFERENCES "Types"("rowId") ON DELETE CASCADE)
    public struct TriggerParameterRow: RowProtocol, Codable {
        static let tableName: String = "TriggerParameters"
        
        public var typeInstance: Data
        public var key: String
        public var sortOrder: Int
        public var relationships: Data
        public var flags: Int
        public var typeId: String
        public var triggerId: Int
        
        init(query q: OpaquePointer) throws {
            self.typeInstance = Self.data(q, 0)
            self.key = Self.string(q, 1)
            self.sortOrder = Self.int(q, 2)
            self.relationships = Self.data(q, 3)
            self.flags = Self.int(q, 4)
            self.typeId = Self.string(q, 5)
            self.triggerId = Self.int(q, 6)
        }
    }
    
    // CREATE TABLE IF NOT EXISTS "TriggerParameterLocalizations" ("triggerId" INTEGER NOT NULL, "key" TEXT NOT NULL, "locale" TEXT NOT NULL, "name" TEXT NOT NULL, "description" TEXT, PRIMARY KEY ("triggerId", "key", "locale"), FOREIGN KEY ("triggerId") REFERENCES "Triggers"("rowId") ON DELETE CASCADE, FOREIGN KEY ("triggerId", "key") REFERENCES "TriggerParameters"("triggerId", "key") ON DELETE CASCADE)
    public struct TriggerParameterLocalizationRow: RowProtocol, Codable {
        static let tableName: String = "TriggerParameterLocalizations"
        
        public var triggerId: Int
        public var key: String
        public var locale: String
        public var name: String
        public var description: String?
        
        init(query q: OpaquePointer) throws {
            self.triggerId = Self.int(q, 0)
            self.key = Self.string(q, 1)
            self.locale = Self.string(q, 2)
            self.name = Self.string(q, 3)
            self.description = Self.maybe(Self.string(_:_:), q, 4)
        }
    }
    
    // CREATE TABLE IF NOT EXISTS "TriggerOutputTypes" ("triggerId" INTEGER NOT NULL, "typeIdentifier" TEXT NOT NULL, UNIQUE ("triggerId", "typeIdentifier"), FOREIGN KEY ("triggerId") REFERENCES "Triggers"("rowId") ON DELETE CASCADE)
    public struct TriggerOutputTypeRow: RowProtocol, Codable {
        static let tableName: String = "TriggerOutputTypes"
        
        public var triggerId: Int
        public var typeIdentifier: String
        
        init(query q: OpaquePointer) throws {
            self.triggerId = Self.int(q, 0)
            self.typeIdentifier = Self.string(q, 1)
        }
    }
    
    // CREATE TABLE IF NOT EXISTS "ToolCascadeSharedIdentifiers" ("toolId" INTEGER NOT NULL, "cascadeSharedIdentifier" TEXT NOT NULL, "deviceId" INTEGER NOT NULL, UNIQUE ("toolId", "cascadeSharedIdentifier", "deviceId"), FOREIGN KEY ("toolId") REFERENCES "Tools"("rowId") ON DELETE CASCADE)
    public struct ToolCascadeSharedIdentifierRow: RowProtocol, Codable {
        static let tableName: String = "ToolCascadeSharedIdentifiers"
        
        public var toolId: Int
        public var cascadeSharedIdentifier: String
        public var deviceId: Int
        
        init(query q: OpaquePointer) throws {
            self.toolId = Self.int(q, 0)
            self.cascadeSharedIdentifier = Self.string(q, 1)
            self.deviceId = Self.int(q, 2)
        }
    }
}
