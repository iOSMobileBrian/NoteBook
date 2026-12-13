//
//  Tag.swift
//  NoteBook
//
//  Created by Brian Surface on 12/12/26.
//

import Foundation
import SwiftData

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
