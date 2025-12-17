//
//  UserTheme.swift
//  memoWithMoney
//
//  Created by Juwon Hyun on 2025/12/16.
//

import Foundation
import SwiftData

@Model
class UserTheme {
    var name: String        // 테마 이름 (예: "나만의 핑크")
    var mainHex: String     // "#FF0000"
    var secondHex: String   // "#FFCCCC"
    var thirdHex: String    // "#333333"
    var fourthHex: String   // "#FFFFFF"
    
    init(name: String, main: String, second: String, third: String, fourth: String) {
        self.name = name
        self.mainHex = main
        self.secondHex = second
        self.thirdHex = third
        self.fourthHex = fourth
    }
}
