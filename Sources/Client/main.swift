//
//  main.swift
//  ActionDrawer
//
//  Created by Kenna Blackburn on 7/21/26.
//

import Foundation
import RawToolKit
import ActionDrawer

let iURL = URL.downloadsDirectory.appending(path: "Tools.sqlite")
let oURL = URL.downloadsDirectory.appending(path: "RawToolKit.json")
let toolKit = try! RawToolKit(sqlite: iURL)
try! toolKit.data(prettyPrint: true).write(to: oURL)
