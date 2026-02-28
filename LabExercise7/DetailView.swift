//
//  DetailView.swift
//  LabExercise7
//
//  Created by Harrison Pape on 2026-02-28.
//
import SwiftUI

struct DetailView: View {
    let bookTitle: String
    
    @Binding var path: NavigationPath
    
    var body: some View {
        VStack {
            Text(bookTitle)
                .font(.largeTitle)
                .padding()
            
            Button("App Info") {
                path.append(Screen.info)
            }
            .buttonStyle(PlainButtonStyle())
        }
        .padding()
        .navigationTitle(Text("Detail"))
    }
}
