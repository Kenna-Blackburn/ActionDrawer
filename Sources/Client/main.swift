//
//  main.swift
//  ActionDrawer
//
//  Created by Kenna Blackburn on 7/21/26.
//

import Foundation
import ToolKit
import ActionDrawer
import Bridge

let tk = try! ToolKit(sqlite: .downloadsDirectory.appending(path: "Tools.sqlite"))
let ad = try! ActionDrawer(toolKit: tk)

let enc = JSONEncoder()
enc.outputFormatting = [.prettyPrinted]
try enc.encode(tk).write(to: .downloadsDirectory.appending(path: "ToolKit_v0_0_0.json"))
try enc.encode(ad).write(to: .downloadsDirectory.appending(path: "ActionDrawer_v0_0_0.json"))
