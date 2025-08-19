import SwiftUI

struct ReportsScreen: View {
    @AppStorage("userEmail") private var userEmail: String = ""
    @StateObject var viewModel: TradeViewModel
    
    @Environment(\.dismiss) private var dismiss
    @State private var sortKey: String = "P&L"
    @State private var sortAscending: Bool = true
    @State private var nav: Bool = false
    
    init(viewModel: TradeViewModel = TradeViewModel(userEmail: Manager.shared.userData?.email ?? "")) {
        _viewModel = StateObject(wrappedValue: viewModel)
    }
    
    let headers = [
        "Symbol", "Entry", "Exit", "P&L",
        "Buy/Sell", "Strategy", "Size", "Exit Reason", "RRR"
    ]
    
    var sortedTrades: [BackendTrade] {
        var trades = viewModel.trades
        
        switch sortKey {
        case "P&L":
            trades.sort { sortAscending ? $0.profitLoss < $1.profitLoss : $0.profitLoss > $1.profitLoss }
        case "Strategy":
            trades.sort { sortAscending ? $0.strategy < $1.strategy : $0.strategy > $1.strategy }
        case "RRR":
            trades.sort { sortAscending ? $0.rrr < $1.rrr : $0.rrr > $1.rrr }
        default:
            break
        }
        
        return trades
    }
    
    var body: some View {
        VStack(spacing: 16) {
            // Back Button
            HStack {
                Button(action: { dismiss() }) {
                    Image(systemName: "chevron.left")
                        .font(.headline)
                        .foregroundColor(.white)
                        .padding(8)
                        .background(Color.white.opacity(0.15))
                        .cornerRadius(12)
                }
                Spacer()
            }
            .padding(.horizontal)
            .padding(.top, 20)
            
            Text("Reports")
                .font(.largeTitle)
                .bold()
                .foregroundColor(.white)
            
            // Metrics
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 20) {
                    MetricCard(title: "Total Trades", value: "\(viewModel.trades.count)", color: .blue)
                    MetricCard(title: "Win Rate", value: calculateWinRate(), color: .green)
                    MetricCard(title: "Avg. P&L", value: averageProfitLoss(), color: .green)
                }
                .padding(.horizontal)
            }
            
            // Sort Buttons
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 14) {
                    ForEach(["P&L", "Strategy", "RRR"], id: \.self) { tag in
                        Button {
                            if sortKey == tag {
                                sortAscending.toggle()
                            } else {
                                sortKey = tag
                                sortAscending = true
                            }
                        } label: {
                            FilterTag(title: "\(tag) \(sortKey == tag ? (sortAscending ? "↑" : "↓") : "")")
                        }
                    }
                }
                .padding(.horizontal)
            }
            
            // Trades Table
            ScrollView(.horizontal) {
                VStack(spacing: 0) {
                    // Headers
                    HStack {
                        ForEach(headers, id: \.self) { header in
                            Text(header)
                                .font(.caption)
                                .bold()
                                .foregroundColor(.gray)
                                .frame(width: 120, alignment: .leading)
                                .padding(.vertical, 8)
                        }
                    }
                    .background(Color.white.opacity(0.1))
                    
                    Divider().background(Color.gray)
                    
                    // Rows
                    ScrollView(.vertical) {
                        ForEach(Array(sortedTrades.enumerated()), id: \.offset) { index, trade in
                            TradeRowView(trade: trade, index: index) {
                                Manager.shared.trades = trade
                                nav = true
                            }
                            Divider().background(Color.white.opacity(0.1))
                        }
                    }
                    .frame(maxHeight: 300)
                }
                .padding(.horizontal)
                .background(Color.white.opacity(0.05))
                .cornerRadius(12)
                .shadow(color: Color.black.opacity(0.6), radius: 8, x: 0, y: 4)
            }
            .padding(.horizontal)
            
            // Loading & Errors
            if viewModel.isLoading {
                ProgressView("Loading...").padding()
            }
            
            if let error = viewModel.errorMessage {
                Text(error).foregroundColor(.red).padding()
            }
            
            Spacer()
        }
        .onAppear {
            viewModel.fetchTrades()
        }
        .navigationBarBackButtonHidden(true)
        .background(Color.black.ignoresSafeArea())
        .preferredColorScheme(.dark)
        .navigationDestination(isPresented: $nav) {
            DetailsView()
        }
    }
    
    // MARK: - Helpers
    func calculateWinRate() -> String {
        let total = viewModel.trades.count
        let wins = viewModel.trades.filter { $0.profitLoss > 0 }.count
        guard total > 0 else { return "0%" }
        let rate = Double(wins) / Double(total) * 100
        return String(format: "%.0f%%", rate)
    }
    
    func averageProfitLoss() -> String {
        let profits = viewModel.trades.map { $0.profitLoss }
        guard !profits.isEmpty else { return "₹0.00" }
        let avg = profits.reduce(0, +) / Double(profits.count)
        let sign = avg >= 0 ? "+" : "-"
        return "\(sign)₹\(String(format: "%.2f", abs(avg)))"
    }
}

// MARK: - Components

struct MetricCard: View {
    let title: String
    let value: String
    let color: Color
    
    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(title)
                .font(.caption)
                .foregroundColor(.gray)
            Text(value)
                .font(.title3)
                .bold()
                .foregroundColor(color)
        }
        .padding()
        .frame(width: 150, height: 90)
        .background(Color.white.opacity(0.07))
        .cornerRadius(16)
        .shadow(color: color.opacity(0.5), radius: 6, x: 0, y: 3)
    }
}

struct FilterTag: View {
    let title: String
    
    var body: some View {
        Text(title)
            .font(.footnote)
            .foregroundColor(.white)
            .padding(.horizontal, 14)
            .padding(.vertical, 8)
            .background(Color.white.opacity(0.12))
            .cornerRadius(20)
            .shadow(color: Color.white.opacity(0.2), radius: 4, x: 0, y: 2)
    }
}

struct TradeRowText: View {
    let text: String
    var color: Color = .white
    
    init(_ text: String, color: Color = .white) {
        self.text = text
        self.color = color
    }
    
    var body: some View {
        Text(text)
            .foregroundColor(color)
            .font(.footnote)
            .frame(width: 120, alignment: .leading)
    }
}

// MARK: - Dedicated Trade Row Subview
struct TradeRowView: View {
    let trade: BackendTrade
    let index: Int
    let onTap: () -> Void

    var body: some View {
        HStack {
            TradeRowText(trade.symbol)
            TradeRowText(String(format: "%.2f", trade.entryPrice))
            TradeRowText(String(format: "%.2f", trade.exitPrice))
            TradeRowText("\(trade.profitLoss)", color: trade.profitLoss < 0 ? .red : .green)
            TradeRowText(trade.buySell)
            TradeRowText(trade.strategy)
            TradeRowText("\(trade.positionSize)")
            TradeRowText(trade.exitReason)
            TradeRowText("\(trade.rrr)")
        }
        .padding(.vertical, 8)
        .background(index % 2 == 0 ? Color.white.opacity(0.05) : Color.clear)
        .contentShape(Rectangle())
        .onTapGesture(perform: onTap)
    }
}
