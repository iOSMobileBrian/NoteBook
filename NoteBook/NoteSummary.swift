//
//  NoteSummary.swift
//  NotesApp
//
//  Created by Brian Surface on 11/29/26.
//

import SwiftUI

struct NoteSummary: View {
    @Binding var note: Note
    var body: some View {
        VStack{
            TextField("Title", text: $note.title)
            TextField("Body", text: $note.body)
        }
    }
}

#Preview {
    NoteSummary(note:.constant( Note(title: "", body: "")))
}
