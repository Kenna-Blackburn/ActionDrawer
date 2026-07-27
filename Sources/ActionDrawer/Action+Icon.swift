//
//  Action+Icon.swift
//  ActionDrawer
//
//  Created by Kenna Blackburn on 7/26/26.
//

import Foundation
import Helpers
import ToolKit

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
                throw AnyError("Unknown bundle path '\(asset.bundlePath)'.")
            }
            
            self = .externalAsset(ExternalAsset(bundle: bundle, name: asset.name)
            )
        case nil:
            return nil
        }
    }
}
