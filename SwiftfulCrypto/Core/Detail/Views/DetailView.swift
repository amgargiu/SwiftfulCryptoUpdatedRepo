//
//  DetailView.swift
//  SwiftfulCrypto
//
//  Created by Antonio Gargiulo on 2/11/26.
//

import SwiftUI

struct DetailView: View {
    
    
    @StateObject var vm: DetailViewModel
    @State private var showFullDescription: Bool = false
    private let columns : [GridItem] = [
        GridItem(.flexible()),
        GridItem(.flexible())
    ]
    
    init(coin: CoinModel) {
        print("initalizing detail view for \(coin.name)")
        _vm = StateObject(wrappedValue: DetailViewModel(coin: coin))
    }
    
    
    var body: some View {
        ScrollView {
            
            VStack {
                ChartView(coin: vm.coin)
                    .padding(.vertical)

                
                VStack(spacing: 20) {
                    overviewTitle
                    Divider()
                    descriptionSection

                    overviewGrid
                    
                    additonalTitle
                    Divider()
                    additonalGrid
                    
                    websiteSection
                    
                }
                .padding()
            }
            
            
        }
        .navigationTitle(vm.coin.name)
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                navBarTrailingItems
            }

        }
    }
}



#Preview {
    NavigationStack {
        DetailView(coin: DeveloperPreview.instance.coin)
    }
}


extension DetailView {
    
    private var overviewTitle: some View {
        Text("Overview")
            .font(.title)
            .bold(true)
            .foregroundStyle(Color.theme.accent)
            .frame(maxWidth: .infinity, alignment: .leading)
    }
    
    private var additonalTitle: some View {
        Text("Additional Details")
            .font(.title)
            .bold(true)
            .foregroundStyle(Color.theme.accent)
            .frame(maxWidth: .infinity, alignment: .leading)
    }
    
    
    private var descriptionSection: some View {
        ZStack{
            if let coinDescription = vm.coinDescription, !coinDescription.isEmpty {
                VStack (alignment: .leading) {
                    Text(coinDescription)
                        .lineLimit(showFullDescription ? nil : 3)
                        .font(.callout)
                        .foregroundStyle(Color.theme.secondaryText)
                    Button {
                        withAnimation(.easeInOut) {
                            showFullDescription.toggle()
                        }
                    } label: {
                        Text(showFullDescription ? "Less" : "Read More")
                            .font(.caption)
                            .fontWeight(.bold)
                            .padding(.vertical, 4)
                    }
                    .accentColor(Color(.systemBlue))
                }
                .frame(maxWidth: .infinity, alignment: .leading)
            }
        }
    }
    
    private var overviewGrid: some View {
        LazyVGrid(
            columns: columns,
            alignment: .leading,
            spacing: 30) {
                ForEach(vm.overviewStatistics) { stat in
                    StatisticView(stat: stat)
                }
            }
    }
    
    private var additonalGrid: some View {
        LazyVGrid(
            columns: columns,
            alignment: .leading,
            spacing: 30) {
                ForEach(vm.additionalStatistics) { stat in
                    StatisticView(stat: stat)
            }
        }
    }
    
    private var websiteSection : some View {
        VStack (alignment: .leading, spacing: 20) {
            if let websiteString = vm.websiteURL, let url = URL(string: websiteString) {
                Link("Website", destination: url)
            }
            
            if let redditString = vm.reddtURL, let url = URL(string: redditString) {
                Link("Reddit", destination: url)
            }
        }
        .accentColor(.blue)
        .frame(maxWidth: .infinity, alignment: .leading)
    }
    
    private var navBarTrailingItems : some View {
        HStack {
            Text(vm.coin.symbol.uppercased())
                .font(.headline)
                .foregroundStyle(Color.theme.secondaryText)
            CoinImageView(coin: vm.coin)
                .frame(width: 25, height: 25)
        }
    }
}
