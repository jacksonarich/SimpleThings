import SwiftUI


public extension String {

  func trimmed() -> String {
    self.trimmingCharacters(in: .whitespacesAndNewlines)
  }

  func cleaned() -> String {
    self.trimmed().lowercased()
  }
}


public extension Optional<Binding<EditMode>> {
  
  var isEditing: Bool {
    self?.wrappedValue.isEditing == true
  }
}


// necessary for .sheet(item: $model.editedListID)
extension Int: @retroactive Identifiable {
  
   public var id: Int { self }
}
