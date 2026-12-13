//
//  ContentView.swift
//  NoteBook
//
//  Created by Brian Surface on 11/29/26.
//

import SwiftUI
import SwiftData

struct ContentView: View {
    
    @Query(sort: \Note.title, order: .forward) private var notes: [Note]
    @Environment(\.modelContext) private var context
    @State private var searchText: String = ""
    @State private var refresh = false
    @State private var selectedTag: Tag?
    var body: some View {
        NavigationView {
            VStack {
                TextField("Search notes...", text: $searchText)
                Picker("filter by tag", selection: $selectedTag){
                    Text("All Tags").tag(nil as Tag?)
                    ForEach(availableTags, id: \.self) { tag in
                        Text(tag.name).tag(tag as Tag?)
                    }
                        .pickerStyle(.segmented)
                        .padding()
                }
                List {
                    
                    ForEach (filteredNotes) { note in
                        NoteSummary(note: .constant(note))
                    }
                    .onDelete(perform: deleteNote)
                }
                .id(refresh)
                .navigationTitle("Notes")
                .toolbar {
                    ToolbarItem {
                        Button(action: addNote) {
                            Label("Add", systemImage: "plus")
                        }
                    }
                }
            }
        }
                
    }
    
    var availableTags: [Tag] {
        let tagsWithNotes = notes.compactMap{$0.tag}
        return Array(Set(tagsWithNotes)).sorted {$0.name < $1.name}
    }
           
    var filteredNotes: [Note] {
        notes.filter { note in
            let matchesSearch = searchText.isEmpty
                || note.title.localizedStandardContains(searchText)
            let matchesTag = selectedTag == nil
                || note.tag == selectedTag

            return matchesSearch && matchesTag
        }
    }

        private func addNote() {
            let sampleTags = NotebookContainer.sampleTags()
            let randomTagIndex = Int.random(in: 0..<sampleTags.count)
            let newNote = Note(title: "New Note", body: "Details....")
            newNote.tag = sampleTags[randomTagIndex]
            context.insert(newNote)
            refresh.toggle()
       }
    
    private func deleteNote(at offsets: IndexSet) {
        for index in offsets {
            let noteToDelete = notes[index]
            context.delete(noteToDelete)
        }
    }
}

#Preview {
    ContentView()
}
