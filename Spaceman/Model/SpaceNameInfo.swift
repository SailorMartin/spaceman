//
//  SpaceNameInfo.swift
//  Spaceman
//
//  Created by Sasindu Jayasinghe on 6/12/20.
//

import Foundation

struct SpaceNameInfo: Hashable, Codable {
    let spaceNum: Int
    let spaceName: String
    // Where the space is now; optional so names saved by older versions still load.
    var displayNum: Int?
    var desktopNum: Int?
    var isCurrent: Bool?
}
