import SwiftUI

// MARK: - Main View
struct TradeDetailsView: View {
    let trade: TradeDetailModel

    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: 24) {

                    // MARK: - Trade Information
                    VStack(alignment: .leading, spacing: 12) {
                        Text("Trade Information")
                            .font(.headline)
                            .foregroundColor(.white)

                        TradeInfoRow(title: "Symbol", value: trade.symbol)
                        TradeInfoRow(title: "Entry Price", value: "₹\(trade.entry_price)")
                        TradeInfoRow(title: "Exit Price", value: "₹\(trade.exit_price)")
                        TradeInfoRow(
                            title: "Profit/Loss",
                            value: formattedProfitLoss(trade.profit_loss),
                            valueColor: trade.profit_loss.contains("-") ? .red : .green
                        )
                        TradeInfoRow(title: "Position", value: trade.buy_sell ?? "N/A", tagColor: .blue)
                        TradeInfoRow(title: "Strategy", value: trade.strategy)
                        TradeInfoRow(title: "Position Size", value: trade.position_size)
                        TradeInfoRow(title: "Exit Reason", value: trade.exit_reason)
                        TradeInfoRow(title: "RRR", value: trade.rrr)
                        TradeInfoRow(title: "Date & Time", value: trade.created_at ?? "N/A")
                    }
                    .padding()
                    .frame(maxWidth: .infinity)
                    .background(Color(red: 0.15, green: 0.15, blue: 0.17))
                    .cornerRadius(16)

                    // MARK: - Remarks
                    if let remarks = trade.remarks, !remarks.isEmpty {
                        VStack(alignment: .leading, spacing: 12) {
                            Text("Remarks & Analysis")
                                .font(.headline)
                                .foregroundColor(.white)

                            Text(remarks)
                                .foregroundColor(.gray)
                                .font(.body)

                            if let screenshotURL = trade.screenshot_link,
                               let url = URL(string: screenshotURL) {
                                AsyncImage(url: url) { image in
                                    image
                                        .resizable()
                                        .aspectRatio(contentMode: .fit)
                                        .cornerRadius(10)
                                } placeholder: {
                                    ProgressView()
                                }
                            }
                        }
                        .padding()
                        .frame(maxWidth: .infinity)
                        .background(Color(red: 0.15, green: 0.15, blue: 0.17))
                        .cornerRadius(16)
                    }

                    // MARK: - Buttons
                    VStack(spacing: 12) {
                        Button(action: {
                            // TODO: Edit Trade action
                        }) {
                            Text("Edit Entry")
                                .frame(maxWidth: .infinity)
                                .padding()
                                .background(Color.red)
                                .foregroundColor(.white)
                                .cornerRadius(10)
                        }

                        Button(action: {
                            // TODO: Back to Journal
                        }) {
                            Text("Back to Journal")
                                .frame(maxWidth: .infinity)
                                .padding()
                                .overlay(
                                    RoundedRectangle(cornerRadius: 10)
                                        .stroke(Color.white.opacity(0.6), lineWidth: 1)
                                )
                        }
                    }
                    .padding(.bottom, 32)
                }
                .padding(.horizontal)
                .padding(.top, 16)
            }
            .background(Color.black.edgesIgnoringSafeArea(.all))
            .navigationBarTitle("Trade Details", displayMode: .inline)
            .navigationBarItems(leading:
                Image(systemName: "chevron.left")
                    .foregroundColor(.white)
            )
        }
    }

    func formattedProfitLoss(_ value: String) -> String {
        let number = Double(value) ?? 0
        let sign = number >= 0 ? "+" : "-"
        return "\(sign)₹\(String(format: "%.2f", abs(number)))"
    }
}

// MARK: - Trade Info Row
struct TradeInfoRow: View {
    var title: String
    var value: String
    var valueColor: Color = .white
    var tagColor: Color? = nil

    var body: some View {
        HStack(alignment: .top) {
            Text(title)
                .foregroundColor(.gray)
                .frame(width: 110, alignment: .leading)

            if let tagColor = tagColor {
                TagLabel(text: value, color: tagColor)
            } else {
                Text(value)
                    .foregroundColor(valueColor)
                    .multilineTextAlignment(.leading)
            }

            Spacer()
        }
        .font(.body)
    }
}

// MARK: - Tag Label
struct TagLabel: View {
    var text: String
    var color: Color

    var body: some View {
        Text(text)
            .font(.caption)
            .padding(.horizontal, 10)
            .padding(.vertical, 4)
            .background(color.opacity(0.2))
            .foregroundColor(color)
            .cornerRadius(8)
    }
}

// MARK: - Trade Detail Model
struct TradeDetailModel: Decodable {
    let id: Int
    let user_id: Int
    let symbol: String
    let entry_price: String
    let exit_price: String
    let profit_loss: String
    let buy_sell: String?
    let strategy: String
    let position_size: String
    let exit_reason: String
    let rrr: String
    let date: String?
    let created_at: String?
    let remarks: String?
    let screenshot_link: String?
}

// MARK: - API Response Wrapper
struct TradeDetailAPIResponse: Decodable {
    let status: String
    let data: TradeDetailModel
}
