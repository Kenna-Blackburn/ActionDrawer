//
//  Action+Localization.swift
//  ActionDrawer
//
//  Created by Kenna Blackburn on 7/26/26.
//

import Foundation
import ToolKit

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




