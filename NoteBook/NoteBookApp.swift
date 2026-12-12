//
//  NoteBookApp.swift
//  NoteBook
//
//  Created by Brian Surface on 11/29/26.
//

import SwiftUI
import SwiftData

@main
struct NoteBookApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
                .modelContainer(NotebookContainer.create())
        }
    }
}
