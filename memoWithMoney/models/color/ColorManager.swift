//
//  ColorManager.swift
//  memoWithMoney
//
//  Created by Juwon Hyun on 2025/12/15.
//

import Foundation
import SwiftData
import SwiftUI
import Combine

class ColorManager: ObservableObject {

    @Published var theme: AppTheme = .orange
    
    func switchTheme(to newTheme: AppTheme) {
        withAnimation{
            self.theme = newTheme
        }
        
    }
    
}

