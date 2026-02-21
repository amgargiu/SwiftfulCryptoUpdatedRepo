//
//  ChartView.swift
//  SwiftfulCrypto
//
//  Created by Antonio Gargiulo on 2/14/26.
//

import SwiftUI

struct ChartView: View {
    
    private let data: [Double]
    private let maxY: Double
    private let minY: Double
    private let lineColor: Color
    private let startingDate: Date
    private let endingDate: Date
    @State private var percentage : CGFloat = 0
    
    init(coin: CoinModel) {
        data = coin.sparklineIn7D?.price ?? []
        maxY = data.max() ?? 0
        minY = data.min() ?? 0
        
        let priceChange = (data.last ?? 0) - (data.first ?? 0)
        lineColor = priceChange > 0 ? Color.theme.green : Color.theme.red
        
        endingDate = Date(coinGeckoString: coin.lastUpdated ?? "")
        startingDate = endingDate.addingTimeInterval(-7*24*60*60)

    }
    
    
    
    var body: some View {
        VStack {
            chartView
                .frame(height: 200)
                .background(chartBackground)
                .overlay(alignment: .leading) {
                    chartYAxis
                        .padding(.horizontal, 4)
                }
            
            chartDateLabel
                .padding(.horizontal, 4)
        }
        .font(.caption)
        .foregroundStyle(Color.theme.secondaryText)
        .onAppear {
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.2) {
                withAnimation(.linear(duration: 2)) {
                    percentage = 1.0
                }
            }
        }
    }
}

#Preview {
    ChartView(coin: DeveloperPreview.instance.coin)
}


extension ChartView {
    
    private var chartView: some View {
        GeometryReader { geometry in
            Path { path in
                for index in data.indices { // index 0, 1, 2, 3 - so for item at that index...
                    
                    let xPosition = geometry.size.width / CGFloat(data.count) * CGFloat(index + 1)
                    
                    let yAxis = maxY - minY
                    let yPostion = (1-CGFloat((data[index] - minY) / yAxis)) * geometry.size.height
                    
                    
                    // Drawing the line
                    if index == 0 {
                        path.move(to: CGPoint(x: xPosition, y: yPostion))
                    }
                    path.addLine(to: CGPoint(x: xPosition, y: yPostion))
                    
                    
                }
                
            } // End Path
            .trim(from: 0, to: percentage)
            .stroke(lineColor, style: StrokeStyle(lineWidth: 2, lineCap: .round, lineJoin: .round))
            .shadow(color: lineColor, radius: 5, x: 0, y: 10)
            .shadow(color: lineColor.opacity(0.5), radius: 5, x: 0, y: 20)
            .shadow(color: lineColor.opacity(0.2), radius: 5, x: 0, y: 30)
            .shadow(color: lineColor.opacity(0.1), radius: 5, x: 0, y: 40)
        }
    }
    
    
    
    private var chartBackground : some View {
        VStack {
            Divider()
            Spacer()
            Divider()
            Spacer()
            Divider()
        }
    }
    
    private var chartYAxis : some View {
        VStack {
            Text(maxY.formattedWithAbbreviations())
            Spacer()
            let price = (((maxY + minY) / 2)).formattedWithAbbreviations()
            Text(price)
            Spacer()
            Text(minY.formattedWithAbbreviations())
        }
    }
    
    private var chartDateLabel: some View {
        HStack {
            Text(startingDate.asShortDateString())
            Spacer()
            Text(endingDate.asShortDateString())
        }
    }
    
}
