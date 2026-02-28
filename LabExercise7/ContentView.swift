//
//  ContentView.swift
//  LabExercise7
//
//  Created by Harrison Pape on 2026-02-28.
//

import SwiftUI

enum Screen: Hashable {
    case detail(String)
    case info
}

struct ContentView: View {
    @State private var path = NavigationPath()
    
    let books = [
        "1984",
        "Dune",
        "To Kill a Mockingbird",
        "The Great Gatsby",
        "Crime and Punishment"
    ]
    
    var body: some View {
        NavigationStack(path: $path) {
            List(books, id: \.self) {
                book in Button {
                    path.append(Screen.detail(book))
                } label: {
                    Text(book)
                }
            }
            .navigationTitle(Text("Home"))
            .navigationDestination(for: Screen.self) {
                screen in switch screen {
                case .detail(let title):
                    DetailView(bookTitle: title, path: $path)
                case .info:
                    InfoView(path: $path)
                }
            }
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
