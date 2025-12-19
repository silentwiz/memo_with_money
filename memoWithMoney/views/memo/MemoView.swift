//
//  MemoView.swift
//  memoWithMoney
//
//  Created by Juwon Hyun on 2025/12/12.
//

import SwiftUI
import SwiftData

struct MemoView: View {
    @Environment(\.modelContext) var modelContext
    @Query(sort: \Memo.date, order: .reverse) private var memos: [Memo]
    @State private var isShowingWriteView: Bool = false
    @EnvironmentObject var colors: ColorManager
    
    var body: some View {
        NavigationStack{
            VStack(spacing: 1){
                List{
                    ForEach(memos){memo in
                        NavigationLink(destination:MemoWriteView(memo: memo)){
                            MemoRow(memo: memo)
                        }
                    }
                    .onDelete(perform: deleteMemo)
                }
                .listStyle(.plain)
                .navigationTitle(Text("Memo List1"))
                .toolbar{
                    ToolbarItem(placement: .topBarTrailing){
                        Button(action:{
                            isShowingWriteView = true
                        }){
                            Image(systemName: "plus.circle.fill")
                                .foregroundStyle(colors.theme.mainColor)
                                
                        }
                    }
                }
                .sheet(isPresented: $isShowingWriteView){
                    MemoWriteView()
                }
                
                /*
                Button("Add Memo"){
                    let newMemo = Memo(content: "New Memo22", date: Date())
                    modelContext.insert(newMemo)
                    try? modelContext.save()
                }
                 */
            }
            .navigationTitle("Memo List2")
            
        }
    }
    private func deleteMemo(at offsets: IndexSet) {
        for index in offsets{
            modelContext.delete(memos[index])
        }
    }
}






struct MemoRow: View{
    let memo: Memo
    @EnvironmentObject var colors: ColorManager
    var body: some View{
        VStack(alignment: .leading){
            Text(memo.date, format: Date.FormatStyle(date: .numeric, time: .standard))
                .font(.caption)
                .foregroundColor(.gray)
                .frame(maxWidth: .infinity,alignment: .trailing)
                .padding(1)
            
            Text(memo.content)
                .font(Font.body.bold())
                .lineLimit(2)
            
            if !memo.imageContent.isEmpty{
                ScrollView(.horizontal){
                    HStack{
                        ForEach(memo.imageContent, id: \.self){data in
                            if let uiImage = UIImage(data: data){
                                Image(uiImage: uiImage)
                                    .resizable()
                                    .scaledToFit()
                                    .frame(width: 70, height: 70)
                                    .clipShape(RoundedRectangle(cornerRadius: 10))
                                    .overlay(
                                    RoundedRectangle(cornerRadius: 8)
                                        .stroke(Color.gray.opacity(0.2), lineWidth: 1)
                                )
                            }
                        }
                    }
                }
                .background(colors.theme.mainColor.opacity(0.2))
                .clipShape(RoundedRectangle(cornerRadius: 3))
            }
        }
    }
}


