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
    @State private var photosPickerItems: [PhotosPickerItem] = []
    @State private var viewingImageItem: SelectedImage?
    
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
                
                if !selectedImages.isEmpty{
                    ScrollView(.horizontal, showsIndicators: false){
                        HStack{
                            ForEach(selectedImages,id: \.self){ image in
                                Image(uiImage: image)
                                    .resizable()
                                    .scaledToFit()
                                    .frame(width: 100, height: 100)
                                    .clipShape(RoundedRectangle(cornerRadius: 10))
                                    .onTapGesture {
                                        viewingImageItem = SelectedImage(image: image)//탭하면 상세보기 변수에 쏙 넣음
                                    }
                            }
                        }//HStack
                    }//ScrollVIew
                    .padding(.horizontal)
                }
                // photosPicker
                // selection: $photosPickerItems -> insert data selected photos
                PhotosPicker(selection: $photosPickerItems){
                    HStack{
                        Image(systemName:"photo.fill")
                        Text("Select Photos")
                    }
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
                    
                    // 저장된 Data 배열을 UIImage 배열로 변환해서 화면에 표시
                    // compactMap: nil인 경우는 제외하고 변환 성공한 것만 담음
                    selectedImages = existingMemo.imageContent.compactMap{
                        UIImage(data: $0)
                    }
                }
            } // onAppear
            
            .onChange(of: photosPickerItems){
                Task{
                    for item in photosPickerItems {
                        if let data = try? await item.loadTransferable(type: Data.self),
                           let image = UIImage(data:data){
                            selectedImages.append(image)
                        }
                    }
                    // 로딩이 끝나면 픽커를 비운다
                    photosPickerItems.removeAll()
                    
                }
            }
            
            .fullScreenCover(item: $viewingImageItem){
                item in
                MemoImageView(image: item.image){
                    deleteImage(item.image)// onDelete: 여기 중괄호 안의 코드가 '삭제' 버튼 눌렸을 때 실행됩니다.
                }
            }
        }//navigationstack
    }
    
    private func saveMemo() {
        
        let imageDataArray = selectedImages.compactMap { $0.jpegData(compressionQuality: 0.8) }
        
        if let existingMemo = memo {
            existingMemo.content = content
            existingMemo.imageContent = imageDataArray
            existingMemo.date = Date()
        }else{
            let newMemo = Memo(content: content,imageContent: imageDataArray,date:Date())
            modelContext.insert(newMemo)
        }
        dismiss()
    }
    
    private func deleteImage(_ image: UIImage){
        if let index = selectedImages.firstIndex(of: image){
            selectedImages.remove(at: index)
        }
    }
    
    
}


struct SelectedImage: Identifiable {
    let id = UUID()
    let image: UIImage
}
