import SwiftUI

struct DetailsView: View {
    // 🖼️ Sample image hosted online — replace with your own server image URL
    let imageUrl: String? = Manager.shared.trades?.screenshot ?? ""
  
 
    var body: some View {
        ScrollView {
            VStack(spacing: 24) {

                // MARK: - Trade Information
                GroupBox(label: Label("Trade Information", systemImage: "info.circle")) {
                    VStack(spacing: 12) {
                        TradeRow(title: "Symbol", value: Manager.shared.trades?.symbol ?? "")
                        TradeRow(title: "Entry Price", value: "\(Manager.shared.trades?.entryPrice ?? 0)")
                        TradeRow(title: "Exit Price", value: "\(Manager.shared.trades?.exitPrice ?? 0)")
                        TradeRow(title: "Profit/Loss", value: "\(Manager.shared.trades?.profitLoss ?? 0)", color: .green)
                        TradeRow(title: "Position", value: Manager.shared.trades?.positionSize.description ?? "", tagColor: .blue)
                        TradeRow(title: "Strategy", value: Manager.shared.trades?.strategy ?? "")
                        TradeRow(title: "Position Size", value: "\(Manager.shared.trades?.positionSize ?? 0)")
                        TradeRow(title: "Exit Reason", value: Manager.shared.trades?.exitReason ?? "")
                        TradeRow(title: "RRR", value: "\(Manager.shared.trades?.rrr ?? 00)")
//                        TradeRow(title: "Date & Time", value: Manager.shared.trades?.profitLoss ?? "")
                    }
                    .padding(.top, 8)
                }
                .groupBoxStyle(DarkGroupBox())

                // MARK: - Psychology & Decisions
                // MARK: - Psychology & Decisions
                GroupBox(label: Label("Psychology & Decisions", systemImage: "brain.head.profile"))
                { VStack(alignment: .leading, spacing: 12)
                    { TagRow(title: "Why Did I Take This Trade?",
                             tags: ["Strong Support Level"],
                             colors: [.blue])
                        TagRow(title: "Rules Followed?",
                               tags: ["Yes - All Rules"],
                               colors: [.green])
                        TagRow(title: "Emotional State",
                                tags: ["Before: Calm", "During: Focused", "After: Satisfied"],
                               colors: [.green, .orange, .yellow]) } .padding(.top, 8) }

                .groupBoxStyle(DarkGroupBox())

                // MARK: - Remarks & Analysis
                GroupBox(label: Label("Remarks & Analysis", systemImage: "text.bubble")) {
                    VStack(alignment: .leading, spacing: 12) {
                        Text("Strong technical setup with multiple confirmations. Waited for pullback before entry. Next time consider larger position size.")
                            .foregroundColor(.white)
                            .font(.body)

                        if let imageUrl = imageUrl, let url = URL(string: "http://localhost/tradetracker/"+imageUrl) {
                            AsyncImage(url: url) { image in
                                image
                                    .resizable()
                                    .aspectRatio(contentMode: .fit)
                                    .cornerRadius(12)
                            } placeholder: {
                                ProgressView()
                            }
                        } else {
                            Text("No screenshot available.")
                                .foregroundColor(.gray)
                                .font(.caption)
                        }
                    }
                    .padding(.top, 8)
                }
                .groupBoxStyle(DarkGroupBox())

                // MARK: - Buttons
                VStack(spacing: 12) {
//                    Button(action: {
//                        // Handle Edit
//                    }) {
//                        Text("Edit Entry")
//                            .fontWeight(.bold)
//                            .frame(maxWidth: .infinity)
//                            .padding()
//                            .background(Color.red)
//                            .foregroundColor(.white)
//                            .cornerRadius(12)
//                    }
//
//                    Button(action: {
//                        // Back to journal
//                    }) {
//                        Text("Back to Journal")
//                            .fontWeight(.bold)
//                            .frame(maxWidth: .infinity)
//                            .padding()
//                            .overlay(
//                                RoundedRectangle(cornerRadius: 12)
//                                    .stroke(Color.white, lineWidth: 1)
//                            )
//                    }
                }
            }
            .padding()
        }
        .background(Color.black.ignoresSafeArea())
        .navigationTitle("Trade Details")
        .navigationBarTitleDisplayMode(.inline)
    }
}

// MARK: - Components

struct TradeRow: View {
    var title: String
    var value: String
    var color: Color = .white
    var tagColor: Color? = nil

    var body: some View {
        HStack {
            Text(title)
                .foregroundColor(.gray)
            Spacer()
            if let tagColor = tagColor {
                Text(value)
                    .padding(.horizontal, 8)
                    .padding(.vertical, 4)
                    .background(tagColor.opacity(0.8))
                    .foregroundColor(.white)
                    .cornerRadius(8)
                    .font(.caption)
            } else {
                Text(value)
                    .foregroundColor(color)
            }
        }
        .font(.subheadline)
    }
}

struct TagRow: View {
    var title: String
    var tags: [String]
    var colors: [Color]

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(title)
                .foregroundColor(.gray)
                .font(.subheadline)

            HStack {
                ForEach(Array(tags.enumerated()), id: \.offset) { index, tag in
                    Text(tag)
                        .font(.caption)
                        .padding(.horizontal, 8)
                        .padding(.vertical, 4)
                        .background(colors[index % colors.count].opacity(0.8))
                        .foregroundColor(.white)
                        .cornerRadius(8)
                }
            }
        }
    }
}

struct DarkGroupBox: GroupBoxStyle {
    func makeBody(configuration: Configuration) -> some View {
        VStack(alignment: .leading, spacing: 12) {
            configuration.label
                .foregroundColor(.white)
                .font(.headline)

            configuration.content
        }
        .padding()
        .background(Color.gray.opacity(0.2))
        .cornerRadius(12)
    }
}

// MARK: - Preview

struct DetailsView_Previews: PreviewProvider {
    static var previews: some View {
       
            DetailsView()
       
    }
}
