//
//  CalendarView.swift
//  memoWithMoney
//
//  Created by Juwon Hyun on 2025/12/12.
//

import SwiftUI

struct CalendarView: View {
    var body: some View {
        NavigationStack {
            VStack(spacing: 16) {
                Text("text1")
                    .font(.title2)
                Text("text2")
                    .foregroundStyle(.secondary)
            }
            .padding()
            .navigationTitle("navigationTitle(Clander View)")
        }
    }
}

#Preview {
    CalendarView()
}
