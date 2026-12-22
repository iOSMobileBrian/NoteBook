//
//  NotesMigrationPlan.swift
//  NoteBook
//
//  Created by Brian Surface on 12/19/26.
//

import Foundation
import SwiftData

enum NotesMigrationPlan: SchemaMigrationPlan {
    static var schemas: [any VersionedSchema.Type] {
        [NotesSchemaV1.self,NotesSchemaV2.self]
    }
    
    static var stages: [MigrationStage] {
        [migrateV1toV2]
    }
    
    static let migrateV1toV2 = MigrationStage.custom(fromVersion: NotesSchemaV1.self, toVersion: NotesSchemaV2.self, willMigrate: nil, didMigrate: { context in
        let fetchDescriptor = FetchDescriptor<NotesSchemaV2.Note>()
        let existingNotes: [NotesSchemaV2.Note]? = nil
        existingNotes?.forEach ({ note in
            let allPriorities = NotesSchemaV2.Note.Priority.allCases
            let randomPriorityIndex = Int.random(in: 0 ..< allPriorities.count)
            let priority = allPriorities[randomPriorityIndex]
            note.priority = priority
            
        })
        try? context.save()
    })

}
