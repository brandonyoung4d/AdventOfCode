//
//  ContentView.swift
//  AdventOfCodeVisualizer
//

import SwiftUI

struct ContentView: View {
    @State private var selection: SolverItem? = SolverItem.all.last

    var body: some View {
        NavigationSplitView {
            List(selection: $selection) {
                ForEach(SolverItem.years, id: \.self) { year in
                    Section(String(year)) {
                        ForEach(SolverItem.items(forYear: year)) { item in
                            Text(item.name)
                                .tag(item)
                        }
                    }
                }
            }
            .navigationSplitViewColumnWidth(min: 200, ideal: 240)
        } detail: {
            if let selection {
                SolverView(item: selection)
            } else {
                ContentUnavailableView("Select a solver", systemImage: "sidebar.left")
            }
        }
        .frame(minWidth: 700, minHeight: 450)
    }
}

/// Placeholder detail view; the real visualization will live here.
struct SolverView: View {
    let item: SolverItem

    var body: some View {
        Text(item.name)
            .font(.largeTitle)
            .navigationTitle(item.name)
    }
}

#Preview {
    ContentView()
}
