//
//  AppTheme.swift
//  memoWithMoney
//
//  Created by Juwon Hyun on 2025/12/16.
//

import SwiftUI

struct AppTheme{
    let mainColor: Color
    let secondColor: Color
    let thirdColor: Color
    let fourthColor: Color
    
    static let orange = AppTheme(mainColor: .orange,
                                 secondColor: .orange.opacity(0.2),
                                 thirdColor: .black,
                                 fourthColor: .white)
    
    static let green = AppTheme(mainColor: .green,
                                secondColor: .green.opacity(0.2),
                                thirdColor: .gray,
                                fourthColor: .white)
}
