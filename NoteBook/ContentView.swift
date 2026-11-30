//
//  ContentView.swift
//  NoteBook
//
//  Created by Brian Surface on 11/29/26.
//

import SwiftUI

struct ContentView: View {
    @State var notes: [Note] = [Note(title: "My 1st note", body: "body of my 1st note")]
    @State var searchText: String = ""
    var body: some View {
        NavigationStack {
            List {
                TextField("Search notes...", text: $searchText)
                ForEach (filteredNotes) { note in
                    NoteSummary(note: .constant(note))
                }
                
            }.navigationTitle("Notes")
                .toolbar{
                    ToolbarItem {
                        NavigationLink {
                            NoteSummary(note: .constant(Note(title: "", body: "")))
                            } label: {
                                Label("Add", systemImage: "plus")
                            }
                        }
                    }
                }
            
        }
    
    var filteredNotes: [Note] {
        notes.filter { note in
            searchText.isEmpty || note.title.lowercased().contains(searchText.lowercased())
        }
    }
    
    private func addNote() {
        notes.append(Note(title: "New Note", body: "Details...."))
    }
    
}

#Preview {
    ContentView()
}
