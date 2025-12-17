import SwiftUI

struct RootTabView: View {
    var body: some View {
        TabView {
            ContentView()
                .tabItem {
                    Label("홈", systemImage: "house")
                }

            CalendarView()
                .tabItem {
                    Label("새 기능", systemImage: "sparkles")
                }
            
            MemoView()
                .tabItem {
                    Label("메모", systemImage: "book")
                }
        }
    }
}


#Preview {
    RootTabView()
}
