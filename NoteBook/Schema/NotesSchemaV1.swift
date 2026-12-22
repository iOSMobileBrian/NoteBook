//
//  NotesSchemaV1.swift
//  NoteBook
//
//  Created by Brian Surface on 12/20/26.
//

import Foundation
import SwiftData

enum NotesSchemaV1: VersionedSchema {
    static var versionIdentifier = Schema.Version(1, 0, 0)
    
    static var models: [any PersistentModel.Type] {
        [Note.self, Tag.self]
    }
    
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
    
    @Model
    class Tag: Identifiable, Hashable {
          @Attribute(.unique)
          var id = UUID()

          var name: String
          var notes: [Note]?

          init(name: String) {
              self.name = name
          }

          static func == (lhs: Tag, rhs: Tag) -> Bool {
              lhs.id == rhs.id
          }

          func hash(into hasher: inout Hasher) {
              hasher.combine(id)
          }
    }

}
