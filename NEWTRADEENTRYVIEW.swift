//import SwiftUI
//
//enum NewTradeEntryNavigation: Hashable {
//    case tradeReflection
//}
//
//struct NewTradeEntryView: View {
//    @StateObject var tradeModel: TradeEntryModel = TradeEntryModel.load() ?? TradeEntryModel()
//
//    @Environment(\.dismiss) private var dismiss
//    @Binding var path: NavigationPath  // <--- bind path here
//
//    var profitLoss: Double {
//        tradeModel.exitPrice - tradeModel.entryPrice
//    }
//
//    var body: some View {
//        ScrollView {
//            VStack(alignment: .leading, spacing: 16) {
//                // Header
//                HStack {
//                    Button(action: { dismiss() }) {
//                        Image(systemName: "chevron.left")
//                            .foregroundColor(.white)
//                    }
//                    Text("New Trade Entry")
//                        .foregroundColor(.white)
//                        .font(.headline)
//                    Spacer()
//                }
//                .padding(.bottom, 8)
//
//                // Symbol
//                LabeledTextField(label: "Symbol", placeholder: "Enter trading symbol", text: $tradeModel.symbol)
//
//                // Entry Price
//                LabeledNumberField(label: "Entry Price", value: $tradeModel.entryPrice, prefix: "₹")
//
//                // Exit Price
//                LabeledNumberField(label: "Exit Price", value: $tradeModel.exitPrice, prefix: "₹")
//
//                // Profit / Loss
//                VStack(alignment: .leading, spacing: 4) {
//                    Text("Profit/Loss")
//                        .foregroundColor(.gray)
//                        .font(.caption)
//
//                    TextField("Enter profit or loss", text: $tradeModel.profitLoss)
//                        .keyboardType(.decimalPad)
//                        .padding()
//                        .background(Color.white.opacity(0.05))
//                        .cornerRadius(10)
//                        .foregroundColor(
//                            (Double(tradeModel.profitLoss) ?? 0) >= 0 ? .green : .red
//                        )
//                }
//
//                // Buy or Sell
//                LabeledTextField(label: "Buy or Sell", placeholder: "Type Buy or Sell", text: $tradeModel.buyOrSell)
//
//                // Strategy
//                LabeledTextField(label: "Strategy", placeholder: "Enter trading strategy", text: $tradeModel.strategy)
//
//                // Position Size
//                LabeledTextField(label: "Position Size", placeholder: "Enter position size", text: $tradeModel.positionSize)
//                    .keyboardType(.numberPad)
//
//                // Exit Reason
//                LabeledTextField(label: "Exit Reason", placeholder: "Enter exit reason", text: $tradeModel.exitReason)
//
//                // RRR
//                LabeledTextField(label: "RRR (Risk:Reward Ratio)", placeholder: "Enter Risk:Reward ratio", text: $tradeModel.rrr)
//                    .keyboardType(.decimalPad)
//
//                // NEXT & CANCEL Buttons
//                VStack(spacing: 12) {
//                    Button(action: {
//                        path.append(NewTradeEntryNavigation.tradeReflection) // navigate by appending to path
//                    }) {
//                        Text("NEXT")
//                            .frame(maxWidth: .infinity)
//                            .padding()
//                            .background(Color.red)
//                            .foregroundColor(.white)
//                            .cornerRadius(10)
//                    }
//
//                    Button(action: {
//                        dismiss()
//                    }) {
//                        Text("Cancel")
//                            .frame(maxWidth: .infinity)
//                            .padding()
//                            .foregroundColor(.white)
//                            .overlay(RoundedRectangle(cornerRadius: 10).stroke(Color.white.opacity(0.2)))
//                    }
//                }
//                .padding(.top, 8)
//            }
//            .padding()
//        }
//        .background(Color.black.ignoresSafeArea())
//        .preferredColorScheme(.dark)
//        .navigationDestination(for: NewTradeEntryNavigation.self) { destination in
//            switch destination {
//            case .tradeReflection:
//                TradeReflectionView(tradeModel: tradeModel, path: $path)
//                    .navigationBarBackButtonHidden(true)
//            }
//        }
//    }
//}
//
//// MARK: - Reusable TextField
//struct LabeledTextField: View {
//    var label: String
//    var placeholder: String
//    @Binding var text: String
//
//    var body: some View {
//        VStack(alignment: .leading, spacing: 4) {
//            Text(label)
//                .foregroundColor(.gray)
//                .font(.caption)
//
//            TextField(placeholder, text: $text)
//                .padding()
//                .background(Color.white.opacity(0.05))
//                .cornerRadius(10)
//                .foregroundColor(.white)
//        }
//    }
//}
//
//struct LabeledNumberField: View {
//    var label: String
//    @Binding var value: Double
//    var prefix: String
//
//    var body: some View {
//        VStack(alignment: .leading, spacing: 4) {
//            Text(label)
//                .foregroundColor(.gray)
//                .font(.caption)
//
//            HStack {
//                Text(prefix)
//                TextField("0.00", value: $value, format: .number)
//                    .keyboardType(.decimalPad)
//            }
//            .padding()
//            .background(Color.white.opacity(0.05))
//            .cornerRadius(10)
//            .foregroundColor(.white)
//        }
//    }
//}
//
//// MARK: - Preview
//struct NewTradeEntryView_Previews: PreviewProvider {
//    static var previews: some View {
//        NavigationStack {
//            NewTradeEntryView(path: .constant(NavigationPath()))
//        }
//    }
//}


import SwiftUI

struct NewTradeEntryView: View {
    @StateObject var tradeModel: TradeEntryModel = TradeEntryModel.load() ?? TradeEntryModel()
    
    @Environment(\.dismiss) private var dismiss
    
    @State private var navigateToReflection = false

    var profitLoss: Double {
        tradeModel.exitPrice - tradeModel.entryPrice
    }

    var body: some View {
      
            ScrollView {
                VStack(alignment: .leading, spacing: 16) {
                    // Header
                    HStack {
                        //                        Image(systemName: "chevron.left")
                        //                            .foregroundColor(.white)
                        Text("New Trade Entry")
                            .foregroundColor(.white)
                            .font(.headline)
                        Spacer()
                    }
                    .padding(.bottom, 8)
                    
                    // Symbol
                    LabeledTextField(label: "Symbol", placeholder: "Enter trading symbol", text: $tradeModel.symbol)
                    
                    // Entry Price
                    VStack(alignment: .leading, spacing: 4) {
                        Text("Entry Price")
                            .foregroundColor(.gray)
                            .font(.caption)
                        
                        HStack {
                            Text("₹")
                            TextField("0.00", value: $tradeModel.entryPrice, format: .number)
                                .keyboardType(.decimalPad)
                        }
                        .padding()
                        .background(Color.white.opacity(0.05))
                        .cornerRadius(10)
                        .foregroundColor(.white)
                    }
                    
                    // Exit Price
                    VStack(alignment: .leading, spacing: 4) {
                        Text("Exit Price")
                            .foregroundColor(.gray)
                            .font(.caption)
                        
                        HStack {
                            Text("₹")
                            TextField("0.00", value: $tradeModel.exitPrice, format: .number)
                                .keyboardType(.decimalPad)
                        }
                        .padding()
                        .background(Color.white.opacity(0.05))
                        .cornerRadius(10)
                        .foregroundColor(.white)
                    }
                    
                    // Profit / Loss
                    VStack(alignment: .leading, spacing: 4) {
                        Text("Profit/Loss")
                            .foregroundColor(.gray)
                            .font(.caption)
                        
                        TextField("Enter profit or loss", text: $tradeModel.profitLoss)
                            .keyboardType(.decimalPad)
                            .padding()
                            .background(Color.white.opacity(0.05))
                            .cornerRadius(10)
                            .foregroundColor(
                                (Double(tradeModel.profitLoss) ?? 0) >= 0 ? .green : .red
                            )
                    }
                    
                    
                    // Buy or Sell
                    LabeledTextField(label: "Buy or Sell", placeholder: "Type Buy or Sell", text: $tradeModel.buyOrSell)
                    
                    // Strategy
                    LabeledTextField(label: "Strategy", placeholder: "Enter trading strategy", text: $tradeModel.strategy)
                    
                    // Position Size
                    LabeledTextField(label: "Position Size", placeholder: "Enter position size", text: $tradeModel.positionSize)
                        .keyboardType(.numberPad)
                    
                    // Exit Reason
                    LabeledTextField(label: "Exit Reason", placeholder: "Enter exit reason", text: $tradeModel.exitReason)
                    
                    // RRR
                    LabeledTextField(label: "RRR (Risk:Reward Ratio)", placeholder: "Enter Risk:Reward ratio", text: $tradeModel.rrr)
                        .keyboardType(.decimalPad)
                    
                    // Navigation Links
                    VStack(spacing: 12) {
                        //                        NavigationLink(
                        //                            destination: TradeReflectionView(tradeModel: tradeModel)
                        //                                .navigationBarBackButtonHidden(true),
                        //                            isActive: $navigateToReflection
                        //                        ) {
                        //                            EmptyView()
                        //                        }
                        
                        // NEXT Button
                        Button(action: {
                            //                            tradeModel.profitLoss = tradeModel.exitPrice - tradeModel.entryPrice
                            navigateToReflection = true
                        }) {
                            Text("NEXT")
                                .frame(maxWidth: .infinity)
                                .padding()
                                .background(Color.red)
                                .foregroundColor(.white)
                                .cornerRadius(10)
                        }
                        
                        // CANCEL Button (goes back)
                        Button(action: {
                            dismiss()
                        }) {
                            Text("Cancel")
                                .frame(maxWidth: .infinity)
                                .padding()
                                .foregroundColor(.white)
                                .overlay(RoundedRectangle(cornerRadius: 10).stroke(Color.white.opacity(0.2)))
                        }
                    }
                    .padding(.top, 8)
                }
                .padding()
            }
            .background(Color.black.ignoresSafeArea())
            .preferredColorScheme(.dark)
            .navigationDestination(isPresented: $navigateToReflection) {
                TradeReflectionView(tradeModel: tradeModel)
            }
        }
    
    }


// MARK: - Reusable TextField
struct LabeledTextField: View {
    var label: String
    var placeholder: String
    @Binding var text: String

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(label)
                .foregroundColor(.gray)
                .font(.caption)

            TextField(placeholder, text: $text)
                .padding()
                .background(Color.white.opacity(0.05))
                .cornerRadius(10)
                .foregroundColor(.white)
        }
    }
}

// MARK: - Preview
struct NewTradeEntryView_Previews: PreviewProvider {
    static var previews: some View {
        NewTradeEntryView()
    }
}
