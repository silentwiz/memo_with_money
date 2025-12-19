import SwiftUI

struct RootTabView: View {
    var body: some View {
        TabView {
            MemoView()
                .tabItem {
                    Label("메모", systemImage: "book")
                }
            
            ContentView()
                .tabItem {
                    Label("홈", systemImage: "house")
                }

            CalendarView()
                .tabItem {
                    Label("새 기능", systemImage: "sparkles")
                }
        }
    }
}


#Preview {
    RootTabView()
}
