import SwiftUI

struct LinkSectionsView: View {
   @Environment(\.openURL) private var openURL

   let linkSections: [LinkSection]

   var body: some View {
      ForEach(self.linkSections) { linkSection in
         #if os(watchOS)
         if let title = linkSection.title {
            Text(title).font(.headline).accessibilityAddTraits(.isHeader)
         }
         ForEach(linkSection.entries) { entry in
            switch entry {
            case .link(let link):
               Button {
                  self.openURL(link.url)
               } label: {
                  Label(link.title, systemImage: link.systemImage)
               }
            case .menu(let menu):
               Label(menu.title, systemImage: menu.systemImage)
                  .font(.headline)
                  .accessibilityAddTraits(.isHeader)
               LinkSectionsView(linkSections: menu.linkSections)
            }
         }
         #else
         Section {
            ForEach(linkSection.entries) { entry in
               switch entry {
               case .link(let link):
                  Button(link.title, systemImage: link.systemImage) {
                     self.openURL(link.url)
                  }

               case .menu(let menu):
                  Menu {
                     LinkSectionsView(linkSections: menu.linkSections)
                  } label: {
                     Label(menu.title, systemImage: menu.systemImage)
                        #if os(visionOS)
                        .padding(20)
                        #endif
                  }
                  #if os(visionOS)
                  .padding(-20)
                  .buttonStyle(.plain)
                  #endif
               }
            }
         } header: {
            if let title = linkSection.title {
               Text(title)
            }
         }
         #endif
      }
   }
}
