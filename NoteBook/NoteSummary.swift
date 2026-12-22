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
                .buttonStyle(BorderlessButtonStyle())
                .padding()
                
            }else{
                Text(note.title)
                    .fontWeight(.bold)
                Text(note.body)
                    .lineLimit(2)
                Text("Priority: \(note.priority?.rawValue ?? "none")")
                if let tag = note.tag {
                    Text("Tag: \(tag.name)")
                        .font(.caption)
                        .foregroundColor(.gray)
                }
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
