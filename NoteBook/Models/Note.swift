//
//  Note.swift
//  NotesApp
//
//  Created by Brian Surface on 11/29/26.
//
import Foundation
import SwiftData

@Model
class Note: Identifiable, Hashable {
    var id = UUID()
    var title: String
    var body: String
    
    @Relationship(deleteRule: .nullify, inverse: \Tag.notes)
    var tag: Tag?
    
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
