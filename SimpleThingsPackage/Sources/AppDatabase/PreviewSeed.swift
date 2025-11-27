import AppModels
import Dependencies
import DependenciesMacros
import Foundation
import Utilities

private extension Date {
  
  func adding(
    _ component: Calendar.Component,
    _ count: Int
  ) -> Self {
    @Dependency(\.calendar) var calendar
    return calendar.date(
      byAdding: component,
      value: count,
      to: self
    )!
  }
  
  func setting(
    _ components: DateComponents,
    direction: Calendar.SearchDirection = .forward
  ) -> Self {
    @Dependency(\.calendar) var calendar
    return calendar.nextDate(
      after: self,
      matching: components,
      matchingPolicy: .nextTimePreservingSmallerComponents,
      direction: direction
    )!
  }
}

private extension String {
  
  static let loremIpsum: String = "Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Ut enim ad minim veniam, quis nostrud exercitation ullamco laboris nisi ut aliquip ex ea commodo consequat. Duis aute irure dolor in reprehenderit in voluptate velit esse cillum dolore eu fugiat nulla pariatur. Excepteur sint occaecat cupidatat non proident, sunt in culpa qui officia deserunt mollit anim id est laborum."
}

extension AppData {
  
  public static var previewSeed: Self {
    @Dependency(\.date.now) var now
    @Dependency(\.calendar) var calendar
    return AppData {
      TodoListData(
        name: "Declutter",
        color: .cyan
      ) {
        TodoData(
          title: "Back up my laptop",
          notes: "Use external SSD",
          deadline: now.setting(.init(weekday: 7)),
          frequency: .init(unit: .week)
        )
        TodoData(
          title: "Listen to September by Earth, Wind & Fire",
          deadline: now.setting(.init(month: 9, day: 21)),
          completeDate: now
        )
        TodoData(
          title: "Deep clean kitchen",
          deadline: now.adding(.day, 10),
          frequency: .init(unit: .month, count: 2),
          deleteDate: now
        )
        TodoData(
          title: "Send birthday card to Alex",
          notes: "Write a short message inside",
          deadline: now.adding(.day, 5),
          deleteDate: now
        )
        TodoData(
          title: "Tune in to WWDC",
          deadline: now.setting(.init(month: 6, day: 9))
        )
        TodoData(
          title: "Clean windows",
          deadline: now.adding(.day, 29)
        )
        TodoData(
          title: "Review photos from last vacation",
          notes: "Pick 5 favorites to print"
        )
        TodoData(
          title: "Revisit old journal entries"
        )
        TodoData(
        )
      }
      TodoListData(
        name: "Spring Cleaning",
        color: .green
      ) {
        TodoData(
          title: "Check the mail",
          notes: "Box key is on the key rack",
          deadline: now.setting(.init(hour: 15)),
          frequency: .init(unit: .day)
        )
        TodoData(
          title: "Review budget",
          deadline: now.setting(.init(hour: 18, weekday: 1)),
          frequency: .init(unit: .month),
          completeDate: now
        )
        TodoData(
          title: "Update personal website",
          notes: "Add new projects section",
          deadline: now.adding(.day, 6),
          frequency: .init(unit: .month, count: 2),
          deleteDate: now
        )
        TodoData(
          title: "Clean out the fridge",
          notes: "Throw out expired sauces",
          deadline: now.adding(.day, 3)
        )
        TodoData(
          title: "Research new laptop options",
          notes: "Look for 32GB RAM models",
          deadline: now.setting(.init(month: 3)).adding(.year, 10),
          deleteDate: now
        )
        TodoData(
          title: "Check tire pressure",
          deadline: now.adding(.day, 27),
          completeDate: now
        )
        TodoData(
          title: "Reorganize desk drawers",
          notes: "Move cables into labeled bags"
        )
        TodoData(
          title: "Sort loose cables",
          deleteDate: now
        )
        TodoData(
          title: "Review archived digital notes"
        )
      }
      TodoListData(
        name: "Grocery",
        color: .orange
      ) {
        TodoData(
          title: "Grocery shopping",
          notes: "Milk, eggs, spinach, pasta",
          deadline: now.setting(.init(hour: 11, weekday: 7)),
          frequency: .init(unit: .week),
          completeDate: now,
          deleteDate: now
        )
        TodoData(
          title: "Practice piano scales",
          notes: "Focus on C major and G major",
          deadline: now.setting(.init(hour: 16)).adding(.day, 1),
          frequency: .init(unit: .day, count: 3),
          completeDate: now
        )
        TodoData(
          title: "Trim backyard hedges",
          deadline: now.setting(.init(hour: 0, minute: 0)).adding(.day, 14),
          frequency: .init(unit: .month, count: 2)
        )
        TodoData(
          title: "Organize digital receipts",
          notes: "Move PDFs to finance folder",
          deadline: now.adding(.day, 9),
          completeDate: now
        )
        TodoData(
          title: "Plan a movie night",
          deadline: now.setting(.init(hour: 0, minute: 0)),
          deleteDate: now
        )
        TodoData(
          title: "Brainstorm weekend project ideas",
          notes: "Think about small SwiftUI experiments"
        )
        TodoData(
          title: "Update wishlist",
          notes: "Remove items already bought",
          completeDate: now
        )
        TodoData(
          title: "Organize cooking recipes",
          completeDate: now,
          deleteDate: now
        )
      }
      TodoListData(
        name: "House chores",
        color: .brown
      ) {
        TodoData(
          title: "Meditation session",
          notes: "10-minute breathing exercise",
          deadline: now.setting(.init(hour: 21)),
          frequency: .init(unit: .day)
        )
        TodoData(
          title: "Take down Christmas lights",
          deadline: now.setting(.init(month: 12, day: 27, hour: 12)),
          frequency: .init(unit: .year)
        )
        TodoData(
          title: "Replace toothbrushes",
          deadline: now.setting(.init(hour: 0, minute: 0)),
          frequency: .init(unit: .month, count: 2),
          completeDate: now
        )
        TodoData(
          title: "Book car maintenance appointment",
          notes: "Ask for early morning slot",
          deadline: now.adding(.day, 7),
          deleteDate: now
        )
        TodoData(
          title: "Clean out car interior",
          deadline: now.setting(.init(day: 21)),
          completeDate: now
        )
        TodoData(
          title: "Plan a picnic",
          deadline: now.adding(.day, 31),
          completeDate: now
        )
        TodoData(
          title: "Declutter old iPhone backups",
          notes: "Remove backups older than 2 years"
        )
        TodoData(
          title: "Read saved technical blogs",
          completeDate: now
        )
        TodoData(
          rank: .init(rawValue: .loremIpsum),
          title: .loremIpsum,
          notes: .loremIpsum,
          deadline: .distantFuture,
          frequency: .init(unit: .year, count: 999),
          createDate: .distantPast,
          modifyDate: .distantPast,
        )
      }
      TodoListData(
        name: "Health & Wellness",
        color: .red
      ) {
        TodoData(
          title: "Take out the trash",
          notes: "Put bins by the curb",
          deadline: now.setting(.init(hour: 19, minute: 30)),
          frequency: .init(unit: .week),
          completeDate: now,
          deleteDate: now
        )
        TodoData(
          title: "Check and update stock portfolio",
          notes: "Review tech and energy holdings",
          deadline: now.adding(.day, 4),
          frequency: .init(unit: .week, count: 2)
        )
        TodoData(
          title: "Plan summer vacation itinerary",
          deadline: now.setting(.init(month: 3)),
          frequency: .init(unit: .year, count: 2)
        )
        TodoData(
          title: "Buy new headphones",
          notes: "Compare noise-cancelling options",
          deadline: now.setting(.init(hour: 8, minute: 15)).adding(.day, 42),
          completeDate: now
        )
        TodoData(
          title: "Organize tool box",
          deadline: now.adding(.day, 23)
        )
        TodoData(
          title: "Refactor a small SwiftUI view",
          notes: "Simplify the gesture logic"
        )
        TodoData(
          title: "Organize Swift snippets",
          notes: "Sort by category: animations, gestures, layouts"
        )
        TodoData(
          title: "Clean microfiber cloth collection",
        )
      }
      TodoListData(
        name: "School",
        color: .indigo
      ) {
        TodoData(
          title: "Vacuum all carpets",
          deadline: now.setting(.init(weekday: 5)),
          frequency: .init(unit: .month)
        )
        TodoData(
          title: "Test home smoke alarms",
          deadline: now.setting(.init(hour: 12)).adding(.day, 8),
          frequency: .init(unit: .month, count: 4)
        )
        TodoData(
          title: "Update LinkedIn profile",
          notes: "Add recent SwiftUI project",
          deadline: now.adding(.day, 6),
          completeDate: now,
          deleteDate: now
        )
        TodoData(
          title: "Update emergency contacts",
          deadline: now.setting(.init(weekOfYear: 36)),
          completeDate: now
        )
        TodoData(
          title: "Order new business cards",
          deadline: now.adding(.day, 30)
        )
        TodoData(
          title: "Try a new meditation technique",
          notes: "Maybe guided visualization",
          completeDate: now
        )
        TodoData(
          title: "Explore productivity techniques",
        )
        TodoData(
          completeDate: now
        )
      }
      TodoListData(
        name: "Finance",
        color: .blue
      ) {
        TodoData(
          title: "Pay credit card bill",
          deadline: now.setting(.init(weekday: 2)),
          frequency: .init(unit: .month)
        )
        TodoData(
          title: "Refill bird feeders",
          notes: "Use the sunflower seed mix",
          deadline: now.adding(.day, 3),
          frequency: .init(unit: .week, count: 4),
          deleteDate: now
        )
        TodoData(
          title: "Call grandma",
          notes: "Ask about her garden",
          deadline: now.adding(.day, 2),
          completeDate: now
        )
        TodoData(
          title: "Donate unused clothes",
          notes: "Drop off at local shelter",
          deadline: now.setting(.init(hour: 0, minute: 0)),
          completeDate: now,
          deleteDate: now
        )
        TodoData(
          title: "Set up two-factor authentication",
          deadline: now.adding(.day, 26),
          completeDate: now
        )
        TodoData(
          title: "Plan a new personal coding challenge",
          notes: "Something doable in under a week"
        )
        TodoData(
          title: "Create a new playlist"
        )
        TodoData(
          title: "Experiment with app icon concepts"
        )
      }
      TodoListData(
        name: "Morning routine",
        color: .yellow
      ) {
        TodoData(
          title: "Morning jog",
          notes: "2 laps around the block",
          deadline: now.setting(.init(hour: 7)),
          frequency: .init(unit: .day)
        )
        TodoData(
          title: "Check smoke detectors",
          deadline: now.setting(.init(month: 6, day: 1, hour: 9, minute: 11)),
          frequency: .init(unit: .year),
          completeDate: now,
          deleteDate: now
        )
        TodoData(
          title: "Prepare quarterly budget review",
          deadline: now.setting(.init(day: 1)).adding(.month, 1),
          frequency: .init(unit: .month, count: 3),
          completeDate: now,
          deleteDate: now
        )
        TodoData(
          title: "Polish dress shoes",
          notes: "Use the black polish kit",
          deadline: now.adding(.day, 8),
          completeDate: now
        )
        TodoData(
          title: "Buy new running shoes",
          deadline: now.setting(.init(hour: 0, minute: 0)),
          completeDate: now
        )
        TodoData(
          title: "Organize photo albums",
          deadline: now.adding(.day, 32)
        )
        TodoData(
          title: "List items to donate",
          notes: "Clothes, books, kitchen extras",
          deleteDate: now
        )
        TodoData(
          title: "List improvements for current apps"
        )
        TodoData(
          rank: .init(rawValue: .loremIpsum),
          title: .loremIpsum,
          notes: .loremIpsum,
          deadline: .distantFuture,
          frequency: .init(unit: .year, count: 999),
          createDate: .distantPast,
          modifyDate: .distantPast,
          deleteDate: now
        )
      }
      TodoListData(
        name: "Gift Shopping",
        color: .pink
      ) {
        TodoData(
          title: "Submit weekly progress report",
          notes: "Include blocker notes",
          deadline: now.adding(.day, 2),
          frequency: .init(unit: .week),
          completeDate: now
        )
        TodoData(
          title: "Clean out email inbox",
          notes: "Sort by sender and archive old receipts",
          deadline: now.adding(.day, 2),
          frequency: .init(unit: .week, count: 3)
        )
        TodoData(
          title: "Clean out garage shelves",
          deadline: now.adding(.day, 18),
          frequency: .init(unit: .month, count: 3),
          completeDate: now,
          deleteDate: now
        )
        TodoData(
          title: "Schedule eye exam",
          notes: "Prefer morning appointment",
          deadline: now.setting(.init(hour: 0, minute: 0)),
          completeDate: now,
          deleteDate: now
        )
        TodoData(
          title: "Rearrange living room furniture",
          deadline: now.adding(.day, 24).adding(.minute, 1)
        )
        TodoData(
          title: "Practice sketching app concepts",
          notes: "Focus on minimal layouts"
        )
        TodoData(
          title: "Research self-hosted tools"
        )
        TodoData(
          title: "Create phone home screen layout idea"
        )
      }
      TodoListData(
        name: "Pet Care",
        color: .purple
      ) {
        TodoData(
          title: "File taxes",
          deadline: now.setting(.init(month: 4, day: 16)),
          frequency: .init(unit: .year),
          completeDate: now
        )
        TodoData(
          title: "Backup smartphone photos",
          notes: "Transfer to external drive",
          deadline: now.adding(.day, 7),
          frequency: .init(unit: .month, count: 3)
        )
        TodoData(
          title: "Change air purifier filter",
          notes: "Replacement filters in hallway closet",
          deadline: now.adding(.day, 4),
          completeDate: now
        )
        TodoData(
          title: "Fix squeaky door hinge",
          notes: "Use silicone spray",
          deadline: now.setting(.init(hour: 0, minute: 0)),
          completeDate: now
        )
        TodoData(
          title: "Backup important documents",
          deadline: now.adding(.day, 28),
          deleteDate: now
        )
        TodoData(
          title: "Browse inspiration for home decor",
          notes: "Check Pinterest board"
        )
        TodoData(
          title: "Review long-term goals",
          completeDate: now,
          deleteDate: now
        )
        TodoData(
          title: "Don't worry, be happy"
        )
      }
      TodoListData(
        name: "Weekend projects and other big ideas",
        color: .purple
      ) {
        TodoData(
          title: "Water the office plants",
          notes: "Check soil moisture for each pot",
          deadline: now.adding(.month, 2).adding(.day, 2),
          frequency: .init(unit: .day),
          deleteDate: now
        )
        TodoData(
          title: "Water the carrots in the garden",
          notes: "Carrots are in the back-left corner",
          deadline: now.adding(.day, 3),
          frequency: .init(unit: .day, count: 2),
          completeDate: now
        )
        TodoData(
          title: "Schedule dentist checkup",
          deadline: now.adding(.day, 15),
          frequency: .init(unit: .month, count: 3)
        )
        TodoData(
          title: "Start new painting project",
          notes: "Try the new blue acrylic set",
          deadline: now.adding(.day, 10),
          deleteDate: now
        )
        TodoData(
          title: "Send thank-you email to mentor",
          deadline: now.adding(.day, 22),
          completeDate: now
        )
        TodoData(
          title: "Sort through old notebooks",
          notes: "Bunch of them in the bottom left desk drawer"
        )
        TodoData(
          title: "Sketch UI ideas for future features",
          notes: "Try three alternate layouts"
        )
        TodoData(
          title: "Declutter old bookmarks"
        )
      }
      TodoListData(
        name: .loremIpsum,
        color: .yellow
      ) {
        TodoData(
          title: "Pay rent",
          deadline: now.setting(.init(day: 1)),
          frequency: .init(unit: .month)
        )
        TodoData(
          title: "Organize bookshelf",
          notes: "Group by genre then author",
          deadline: now.setting(.init(hour: 0, minute: 0)).adding(.day, 5),
          frequency: .init(unit: .week, count: 2)
        )
        TodoData(
          title: "Read a chapter of a novel",
          notes: "Continue from chapter 7",
          deadline: now.adding(.day, 1),
          completeDate: now,
          deleteDate: now
        )
        TodoData(
          title: "Register for online course",
          notes: "Check if coupon codes are available",
          deadline: now.setting(.init(hour: 11, minute: 1)).adding(.weekOfYear, 1).adding(.day, 2)
        )
        TodoData(
          title: "Review insurance policies",
          deadline: now.adding(.day, 24),
          completeDate: now
        )
        TodoData(
          title: "Clean up downloads folder",
          notes: "Remove duplicate installers",
          completeDate: now,
          deleteDate: now
        )
        TodoData(
          title: "Read article drafts",
          notes: "Review introduction paragraphs"
        )
        TodoData(
          title: "Sort packaging boxes"
        )
      }
      TodoListData(
        name: "",
        color: ListColor(rawValue: "pizza")
      )
    }
  }
}
