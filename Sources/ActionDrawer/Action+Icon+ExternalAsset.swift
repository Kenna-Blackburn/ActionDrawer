//
//  Action+Icon+ExternalAsset.swift
//  ActionDrawer
//
//  Created by Kenna Blackburn on 7/26/26.
//

import Foundation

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
