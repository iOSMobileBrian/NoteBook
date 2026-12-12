//
//  NoteSummary.swift
//  NotesApp
//
//  Created by Brian Surface on 11/29/26.
//

import SwiftUI

struct NoteSummary: View {
    @Binding var note: Note
    @State private var isEditing = false
    var body: some View {
        VStack(alignment: .leading) {
            if(isEditing){
                TextField("Title", text: $note.title)
                    .textFieldStyle(RoundedBorderTextFieldStyle())
                TextField("Body", text: $note.body)
                    .textFieldStyle(RoundedBorderTextFieldStyle())
                Button("Save") {
                    isEditing = false
                    hideKeyboard()
                }
                
            }else{
                TextField("Title", text: $note.title)
                TextField("Body", text: $note.body)
            }
            
            
            
        }
        .padding()
        .background(isEditing ? Color.gray.opacity(0.2) : Color.clear)
        .cornerRadius(10)
        .animation(.default, value: isEditing)
        .onTapGesture(count: 2){
            isEditing.toggle()
        }
    }
    
    private func hideKeyboard() {
        UIApplication.shared.sendAction(#selector(UIResponder.resignFirstResponder), to: nil, from: nil, for: nil)
    }
}

#Preview {
    NoteSummary(note:.constant( Note(title: "", body: "")))
}
