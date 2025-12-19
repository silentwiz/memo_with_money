//
//  MemoImageView.swift
//  memoWithMoney
//
//  Created by Juwon Hyun on 2025/12/18.
//

import Foundation
import SwiftUI

struct MemoImageView: View {
    let image: UIImage
    @EnvironmentObject var colorManager : ColorManager
    
    // 삭제 버튼을 눌렀을 때 실행할 행동 (함수)
    // () -> Void 는 "입력값도 없고, 반환값도 없는 함수"라는 뜻입니다.
    // 부모 뷰(MemoWriteView)가 "삭제는 내가 처리할게, 너는 버튼 눌리면 알려만 줘"라고 이 함수를 전달해줍니다.
    var onDelete: () -> Void
    @State private var currentScale : CGFloat = 1.0
    @State private var finalScale: CGFloat = 1.0
    
    // @Environment는 SwiftUI가 제공하는 환경 설정 값들을 가져올 때
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        NavigationStack{
            ZStack{
                // 아이폰의 노치나 홈 버튼 영역까지 색상을 꽉체움
                colorManager.theme.fourthColor.ignoresSafeArea()
                
                Image(uiImage: image)
                    .resizable()// 이미지 크기를 조절할 수 있게 허용 (이거 없으면 원본 크기로 나옴)
                    .scaledToFit()// 비율을 유지하면서 화면 안에 쏙 들어오게 맞춤 (.scaledToFill은 꽉 채우기)
                    .scaleEffect(currentScale)
                    .gesture(
                        MagnificationGesture()
                        .onChanged{value in
                            let newScale = finalScale * value
                        }
                        .onEnded{value in
                            finalScale = currentScale
                        }
                        )
            }
            .onTapGesture(count:2){
                withAnimation(.bouncy()){
                    currentScale = 1.0
                    finalScale = 1.0
                }
            }
            
            
            .toolbar{
                ToolbarItem(placement: .topBarLeading){
                    Button("Close"){
                        dismiss()
                    }
                    .foregroundStyle(colorManager.theme.thirdColor)
                }
                
                ToolbarItem(placement: .topBarTrailing){
                    Button(action: {
                        onDelete()
                        dismiss()
                    }){
                        Image(systemName: "trash.fill").foregroundStyle(.red)
                    }
                }
        
            }
            .toolbarBackground(.hidden, for: .navigationBar)
        }
    }
    
}
