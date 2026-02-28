//
//  InfoView.swift
//  LabExercise7
//
//  Created by Harrison Pape on 2026-02-28.
//
import SwiftUI

struct InfoView: View {
    @Binding var path: NavigationPath
    
    var body: some View {
        VStack {
            Text("App Info")
                .font(.largeTitle)
                .padding()
            Text("This is an example of a SwiftUI app.")
                .padding()
            
            Button("Home") {
                path.removeLast(path.count)
            }
            .buttonStyle(PlainButtonStyle())
        }
        .padding()
        .navigationTitle(Text("Info"))
    }
}
