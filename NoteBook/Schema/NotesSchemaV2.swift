//
//  NotesSchemaV2.swift
//  NoteBook
//
//  Created by Brian Surface on 12/19/26.
//

import Foundation
import SwiftData

enum NotesSchemaV2: VersionedSchema {
    static var models: [any PersistentModel.Type] {
        [Note.self, Tag.self]
    }
    
    static var versionIdentifier: Schema.Version = .init(1, 1, 0)
    
}


extension NotesSchemaV2 {
    @Model
    final class Note: Identifiable, Hashable {
        enum Priority: String, Codable, CaseIterable {
            case low, medium, high
        }
        
        var id = UUID()
        var title: String
        var body: String
        var priority: Priority? = Priority.medium
        
        @Relationship(deleteRule: .nullify, inverse: \Tag.notes)
        var tag: Tag?
        
        init(title: String, body: String, priority: Priority = .medium) {
            self.title = title
            self.body = body
            self.priority = priority
        }
        
        static func == (lhs: Note, rhs: Note) -> Bool {
            lhs.id == rhs.id
        }
        
        func hash(into hasher: inout Hasher) {
            hasher.combine(id)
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
