//
//  Note.swift
//  NotesApp
//
//  Created by Brian Surface on 11/29/26.
//
import Foundation
import Observation

@Observable
class Note: Identifiable, Hashable {
    let id = UUID()
    var title: String
    var body: String
    
    init(title: String, body: String) {
        self.title = title
        self.body = body
    }
    
    func hash(into hasher: inout Hasher) {
        hasher.combine(id)
    }
    
    static func == (lhs: Note, rhs: Note) -> Bool {
        lhs.id == rhs.id
    }
}
