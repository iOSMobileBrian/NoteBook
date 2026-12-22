//
//  NoteBookApp.swift
//  NoteBook
//
//  Created by Brian Surface on 11/29/26.
//

import SwiftUI
import SwiftData

typealias Note = NotesSchemaV2.Note
typealias Tag = NotesSchemaV2.Tag

@main
struct NoteBookApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
                .modelContainer(NotebookContainer.create())
        }
    }
}
