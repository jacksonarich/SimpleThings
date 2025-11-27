import AppModels
import SwiftUI


public struct ListNameTextField: View {
  @Binding var name: String
  let color: ListColor
  
  public init(name: Binding<String>, color: ListColor) {
    self._name = name
    self.color = color
  }
  
  public var body: some View {
    TextField("List Name", text: $name, axis: .vertical)
      .multilineTextAlignment(.center)
      .font(.system(size: 25, weight: .bold))
      .tint(color.swiftUIColor ?? .gray)
      .padding(.vertical, 5)
  }
}

#Preview {
  @Previewable @State var name = ""
  List {
    ListNameTextField(name: $name, color: .cyan)
  }
}
