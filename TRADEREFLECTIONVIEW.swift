//import SwiftUI
//
//enum TradeReflectionNavigation: Hashable {
//    case remarksScreenshot
//}
//
//struct TradeReflectionView: View {
//    @ObservedObject var tradeModel: TradeEntryModel
//    @Binding var path: NavigationPath
//    @Environment(\.dismiss) private var dismiss
//
//    var body: some View {
//        ScrollView {
//            VStack(alignment: .leading, spacing: 24) {
//                ReasonSection(reasons: $tradeModel.reasons)
//                RulesSection(rulesFollowed: $tradeModel.rulesFollowed)
//
//                FeelingsSection(title: "What I Was Feeling Before the Trade",
//                                options: ["Calm", "Anxious", "Overconfident", "Neutral"],
//                                selection: $tradeModel.feelingsBefore,
//                                color: .green)
//
//                FeelingsSection(title: "What I Was Feeling During the Trade",
//                                options: ["Focused", "Fearful", "Excited", "Doubtful"],
//                                selection: $tradeModel.feelingsDuring,
//                                color: .blue)
//
//                FeelingsSection(title: "What I Was Feeling After the Trade",
//                                options: ["Satisfied", "Regretful", "Proud", "Indifferent"],
//                                selection: $tradeModel.feelingsAfter,
//                                color: .purple)
//
//                VStack(spacing: 16) {
//                    Button(action: { dismiss() }) {
//                        Text("Back")
//                            .frame(maxWidth: .infinity)
//                            .padding()
//                            .background(Color.clear)
//                            .foregroundColor(.white)
//                            .overlay(RoundedRectangle(cornerRadius: 10).stroke(Color.white.opacity(0.2)))
//                    }
//
//                    Button(action: {
//                        path.append(TradeReflectionNavigation.remarksScreenshot)
//                    }) {
//                        Text("Next")
//                            .frame(maxWidth: .infinity)
//                            .padding()
//                            .background(Color.red)
//                            .foregroundColor(.white)
//                            .cornerRadius(12)
//                    }
//                }
//            }
//            .padding()
//        }
//        .background(Color.black.ignoresSafeArea())
//        .preferredColorScheme(.dark)
//        .navigationDestination(for: TradeReflectionNavigation.self) { destination in
//            switch destination {
//            case .remarksScreenshot:
//                RemarksScreenshotView(tradeModel: tradeModel, path: $path)
//                    .navigationBarBackButtonHidden(true)
//            }
//        }
//    }
//}
//
//// MARK: - Subviews (unchanged)
//struct ReasonSection: View {
//    @Binding var reasons: [String]
//
//    var body: some View {
//        VStack(alignment: .leading, spacing: 8) {
//            SectionHeader(title: "Why Did I Take This Trade?")
//            MultiSelectGrid(options: ["Setup Match", "FOMO", "News Reaction", "Strategy Signal"],
//                            selection: Binding(get: {
//                                Set(reasons)
//                            }, set: {
//                                reasons = Array($0)
//                            }),
//                            color: .blue)
//        }
//    }
//}
//
//struct RulesSection: View {
//    @Binding var rulesFollowed: String
//
//    var body: some View {
//        VStack(alignment: .leading, spacing: 8) {
//            SectionHeader(title: "Rules Followed?")
//            HStack(spacing: 12) {
//                SelectableButton(title: "Yes", isSelected: rulesFollowed == "Yes", color: .green) {
//                    rulesFollowed = "Yes"
//                }
//                SelectableButton(title: "No", isSelected: rulesFollowed == "No", color: .red) {
//                    rulesFollowed = "No"
//                }
//            }
//        }
//    }
//}
//
//struct FeelingsSection: View {
//    let title: String
//    let options: [String]
//    @Binding var selection: [String]
//    let color: Color
//
//    var body: some View {
//        VStack(alignment: .leading, spacing: 8) {
//            SectionHeader(title: title)
//            MultiSelectGrid(options: options,
//                            selection: Binding(get: {
//                                Set(selection)
//                            }, set: {
//                                selection = Array($0)
//                            }),
//                            color: color)
//        }
//    }
//}
//
//// MARK: - Shared UI Components
//
//struct SectionHeader: View {
//    let title: String
//    var body: some View {
//        Text(title)
//            .foregroundColor(.white)
//            .font(.headline)
//    }
//}
//
//struct MultiSelectGrid: View {
//    let options: [String]
//    @Binding var selection: Set<String>
//    let color: Color
//
//    var body: some View {
//        LazyVGrid(columns: [GridItem(.adaptive(minimum: 120), spacing: 12)], spacing: 12) {
//            ForEach(options, id: \.self) { option in
//                SelectableButton(title: option, isSelected: selection.contains(option), color: color) {
//                    if selection.contains(option) {
//                        selection.remove(option)
//                    } else {
//                        selection.insert(option)
//                    }
//                }
//            }
//        }
//    }
//}
//
//struct SelectableButton: View {
//    let title: String
//    let isSelected: Bool
//    let color: Color
//    let action: () -> Void
//
//    var body: some View {
//        Button(action: action) {
//            Text(title)
//                .fontWeight(.medium)
//                .frame(maxWidth: .infinity)
//                .padding()
//                .background(isSelected ? color : Color.white.opacity(0.1))
//                .foregroundColor(.white)
//                .cornerRadius(12)
//        }
//    }
//}
//
import SwiftUI

enum TradeReflectionNavigation: Hashable {
    case newTradeEntry
    case remarksScreenshot
}

struct TradeReflectionView: View {
    @StateObject var tradeModel: TradeEntryModel
    @State private var navigationPath = NavigationPath()
    @Environment(\.dismiss) private var dismiss
    
    @State private var navigation = false
   

    var body: some View {
        NavigationStack(path: $navigationPath) {
            ScrollView {
                VStack(alignment: .leading, spacing: 24) {
                    ReasonSection(reasons: $tradeModel.reasons)
                    RulesSection(rulesFollowed: $tradeModel.rulesFollowed)

                    FeelingsSection(title: "What I Was Feeling Before the Trade",
                                    options: ["Calm", "Anxious", "Overconfident", "Neutral"],
                                    selection: $tradeModel.feelingsBefore,
                                    color: .green)

                    FeelingsSection(title: "What I Was Feeling During the Trade",
                                    options: ["Focused", "Fearful", "Excited", "Doubtful"],
                                    selection: $tradeModel.feelingsDuring,
                                    color: .blue)

                    FeelingsSection(title: "What I Was Feeling After the Trade",
                                    options: ["Satisfied", "Regretful", "Proud", "Indifferent"],
                                    selection: $tradeModel.feelingsAfter,
                                    color: .purple)

                   

                        Button(action: {
                          //  navigationPath.append(TradeReflectionNavigation.remarksScreenshot)
                            
                            navigation = true
                        })
 {
                            Text("Next")
                                .frame(maxWidth: .infinity)
                                .padding()
                                .background(Color.red)
                                .foregroundColor(.white)
                                .cornerRadius(12)
                        }
                    }
                }
                .padding()
            }
            .navigationDestination(isPresented: $navigation){
                RemarksScreenshotView(tradeModel: tradeModel)
            }
            .background(Color.black.ignoresSafeArea())
            .preferredColorScheme(.dark)
            .navigationDestination(for: TradeReflectionNavigation.self) { destination in
                switch destination {
                case .newTradeEntry:
                    NewTradeEntryView(tradeModel: tradeModel)
                case .remarksScreenshot:
                    RemarksScreenshotView(tradeModel: tradeModel)
                }
            }
        }
}

// MARK: - Subviews

struct ReasonSection: View {
    @Binding var reasons: [String]

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            SectionHeader(title: "Why Did I Take This Trade?")
            MultiSelectGrid(options: ["Setup Match", "FOMO", "News Reaction", "Strategy Signal"],
                            selection: Binding(get: {
                                Set(reasons)
                            }, set: {
                                reasons = Array($0)
                            }),
                            color: .blue)
        }
    }
}

struct RulesSection: View {
    @Binding var rulesFollowed: String

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            SectionHeader(title: "Rules Followed?")
            HStack(spacing: 12) {
                SelectableButton(title: "Yes", isSelected: rulesFollowed == "Yes", color: .green) {
                    rulesFollowed = "Yes"
                }
                SelectableButton(title: "No", isSelected: rulesFollowed == "No", color: .red) {
                    rulesFollowed = "No"
                }
            }
        }
    }
}

struct FeelingsSection: View {
    let title: String
    let options: [String]
    @Binding var selection: [String]
    let color: Color

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            SectionHeader(title: title)
            MultiSelectGrid(options: options,
                            selection: Binding(get: {
                                Set(selection)
                            }, set: {
                                selection = Array($0)
                            }),
                            color: color)
        }
    }
}

// MARK: - Shared UI Components

struct SectionHeader: View {
    let title: String
    var body: some View {
        Text(title)
            .foregroundColor(.white)
            .font(.headline)
    }
}
struct MultiSelectGrid: View {
    let options: [String]
    @Binding var selection: Set<String>
    let color: Color

    var body: some View {
        LazyVGrid(columns: [GridItem(.adaptive(minimum: 120), spacing: 12)], spacing: 12) {
            ForEach(options, id: \.self) { option in
                SelectableButton(title: option, isSelected: selection.contains(option), color: color) {
                    if selection.contains(option) {
                        selection.remove(option)
                    } else {
                        selection.insert(option)
                    }
                }
            }
        }
    }
}

struct SelectableButton: View {
    let title: String
    let isSelected: Bool
    let color: Color
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Text(title)
                .fontWeight(.medium)
                .frame(maxWidth: .infinity)
                .padding()
                .background(isSelected ? color : Color.white.opacity(0.1))
                .foregroundColor(.white)
                .cornerRadius(12)
        }
    }
}

// MARK: - Preview

struct TradeReflectionView_Previews: PreviewProvider {
    static var previews: some View {
        TradeReflectionView(tradeModel: TradeEntryModel())
    }
}
