import SwiftUI
  import SwiftData
  import PhotosUI

  struct MemoWriteView: View {
      @Environment(\.modelContext) private var modelContext
      @Environment(\.dismiss) private var dismiss
      @State private var content: String = ""

      // 이미지 관련 State 추가
      @State private var selectedImages: [PhotosPickerItem] = []
      @State private var imageDataArray: [Data] = []
      @State private var showCamera = false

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

                  // 선택된 이미지 미리보기
                  if !imageDataArray.isEmpty {
                      ScrollView(.horizontal, showsIndicators: false) {
                          HStack(spacing: 10) {
                              ForEach(Array(imageDataArray.enumerated()),
  id: \.offset) { index, imageData in
                                  if let uiImage = UIImage(data: imageData)
  {
                                      Image(uiImage: uiImage)
                                          .resizable()
                                          .scaledToFill()
                                          .frame(width: 100, height: 100)

  .clipShape(RoundedRectangle(cornerRadius: 8))
                                          .overlay(
                                              Button(action: {
                                                  imageDataArray.remove(at:
  index)
                                              }) {
                                                  Image(systemName:
  "xmark.circle.fill")

  .foregroundColor(.white)

  .background(Color.black.opacity(0.6))
                                                      .clipShape(Circle())
                                              }
                                              .padding(4),
                                              alignment: .topTrailing
                                          )
                                  }
                              }
                          }
                          .padding(.horizontal)
                      }
                      .frame(height: 120)
                  }

                  // 이미지 추가 버튼들
                  HStack(spacing: 10) {
                      // 라이브러리에서 선택
                      PhotosPicker(
                          selection: $selectedImages,
                          maxSelectionCount: 10,
                          matching: .images
                      ) {
                          HStack {
                              Image(systemName: "photo.on.rectangle")
                              Text("사진 선택")
                          }
                          .frame(maxWidth: .infinity)
                          .padding()
                          .background(Color(.systemGray6))
                          .cornerRadius(10)
                      }

                      // 카메라로 촬영
                      Button(action: {
                          showCamera = true
                      }) {
                          HStack {
                              Image(systemName: "camera")
                              Text("촬영")
                          }
                          .frame(maxWidth: .infinity)
                          .padding()
                          .background(Color(.systemGray6))
                          .cornerRadius(10)
                      }
                  }
                  .padding(.horizontal)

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
              .sheet(isPresented: $showCamera) {
                  ImagePicker(imageDataArray: $imageDataArray)
              }
              .onChange(of: selectedImages) { oldValue, newValue in
                  Task {
                      for item in newValue {
                          if let data = try? await
  item.loadTransferable(type: Data.self) {
                              imageDataArray.append(data)
                          }
                      }
                      selectedImages.removeAll()
                  }
              }
              .onAppear{
                  if let existingMemo = memo {
                      content = existingMemo.content
                      imageDataArray = existingMemo.imageContent
                  }
              }

          }//navigationstack
      }

      private func saveMemo() {
          if let existingMemo = memo {
              existingMemo.content = content
              existingMemo.imageContent = imageDataArray
              existingMemo.date = Date()
          } else {
              let newMemo = Memo(content: content, imageContent:
  imageDataArray, date: Date())
              modelContext.insert(newMemo)
          }
          dismiss()
      }
  }

  2. 카메라용 UIImagePickerController 래퍼

  같은 파일 아래에 추가:

  // UIImagePickerController를 SwiftUI에서 사용하기 위한 래퍼
  struct ImagePicker: UIViewControllerRepresentable {
      @Binding var imageDataArray: [Data]
      @Environment(\.dismiss) private var dismiss

      func makeUIViewController(context: Context) -> UIImagePickerController
   {
          let picker = UIImagePickerController()
          picker.sourceType = .camera
          picker.delegate = context.coordinator
          return picker
      }

      func updateUIViewController(_ uiViewController: 
  UIImagePickerController, context: Context) {}

      func makeCoordinator() -> Coordinator {
          Coordinator(self)
      }

      class Coordinator: NSObject, UIImagePickerControllerDelegate, 
  UINavigationControllerDelegate {
          let parent: ImagePicker

          init(_ parent: ImagePicker) {
              self.parent = parent
          }

          func imagePickerController(_ picker: UIImagePickerController, 
  didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey : 
  Any]) {
              if let image = info[.originalImage] as? UIImage,
                 let data = image.jpegData(compressionQuality: 0.8) {
                  parent.imageDataArray.append(data)
              }
              parent.dismiss()
          }

          func imagePickerControllerDidCancel(_ picker: 
  UIImagePickerController) {
              parent.dismiss()
          }
      }
  }

  주요 기능:

  1. PhotosPicker - 복수 이미지 선택 (최대 10개)
  2. ImagePicker - 카메라로 한 장씩 촬영
  3. 미리보기 - 선택된 이미지를 가로 스크롤로 확인
  4. 삭제 - 각 이미지에 X 버튼으로 제거 가능
  5. 저장 - imageDataArray를 Memo의 imageContent에 저장

  이 코드를 복사해서 MemoWriteView.swift에 적용하시면 됩니다!

───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
>  
───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
  ? for shortcuts

