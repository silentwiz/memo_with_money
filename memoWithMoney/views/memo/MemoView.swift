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
            VStack(spacing: 14){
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
            .padding()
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
    
    var body: some View{
        VStack(alignment: .leading, spacing: 5){
            Text(memo.date, format: Date.FormatStyle(date: .numeric, time: .standard))
                .font(.caption)
                .foregroundColor(.gray)
                .frame(maxWidth: .infinity,alignment: .trailing)
            
            Text(memo.content)
                .font(Font.body.bold())
                .lineLimit(1)
        }
        .padding()
    }
}


