//
//  MemoWriteView.swift
//  memoWithMoney
//
//  Created by Juwon Hyun on 2025/12/12.
//

import SwiftUI
import SwiftData
import PhotosUI

struct MemoWriteView: View {
    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) private var dismiss
    
    
    @State private var content: String = ""
    // for view
    @State private var selectedImages: [UIImage] = []
    // for data
    @State private var photosPickerImages: [PhotosPickerItem] = []
    
    var memo: Memo?
    
    var body: some View {
        NavigationStack {
            VStack{
                
                //insert text-content
                TextEditor(text: $content)
                    .padding()
                    .overlay(
                        RoundedRectangle(cornerRadius: 8)
                            .stroke(Color.gray, lineWidth: 1)
                    )
                    .padding()
                
                //insert photo-content
                Button(action:{print("사진 추가 기능")}){
                    HStack{
                        Image(systemName: "photo")
                        Text("사진 추가")
                    }
                    .frame(maxWidth:.infinity)
                    .padding()
                    .background(Color(.systemGray6))
                    .cornerRadius(10)
                }
                .padding()
                Spacer()
                
            }//vstack
            .navigationTitle(memo != nil ? "Editing Memo" : "New Memo")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar{
                ToolbarItem(placement:.topBarLeading){
                    Button("cancel"){
                        dismiss()
                    }
                }
                
                ToolbarItem(placement:.topBarTrailing){
                    Button("save"){
                        saveMemo()
                    }
                    .disabled(content.isEmpty)
                }
            }
            .onAppear{
                if let existingMemo = memo {
                    content = existingMemo.content
                }
            }
            
        }//navigationstack
    }
    
    private func saveMemo() {
        if let existingMemo = memo {
            existingMemo.content = content
            existingMemo.date = Date()
        }else{
            let newMemo = Memo(content: content,date:Date())
            modelContext.insert(newMemo)
        }
        dismiss()
    }
    
    
}

#Preview {
    MemoWriteView()
}
