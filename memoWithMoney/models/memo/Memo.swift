//
//  Memo.swift
//  memoWithMoney
//
//  Created by Juwon Hyun on 2025/12/12.
//

import Foundation
import SwiftData

@Model
class Memo {
    var id: UUID
    var date: Date
    var content: String
    @Attribute(.externalStorage) var imageContent: [Data]
    
    init(content: String,imageContent:[Data] = [], date:Date){
        self.id = UUID()
        self.content = content
        self.imageContent = imageContent
        self.date = date
        
    }
}
