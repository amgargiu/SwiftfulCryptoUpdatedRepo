//
//  HomeView.swift
//  SwiftfulCrypto
//
//  Created by Antonio Gargiulo on 1/30/26.
//

import SwiftUI

struct HomeView: View {
    
    @EnvironmentObject private var vm : HomeViewModel
    
    @State private var showPortfolio: Bool = false // animate right to show potfolio List
    @State private var showAddPortfolioView: Bool = false // pop-up the add to portfolio view
    @State private var showSettingsView: Bool = false // settings sheet
    @State var scale: CGFloat = 1
    
    var body: some View {
        
        
        ZStack {
            
            // bg layer
            Color.theme.background
                .ignoresSafeArea(edges: .all)
            
            
            
            // content layer
            VStack {
                homeHeader
                    .padding(.horizontal)
                HomeStatsView(showportfolio: $showPortfolio)
                SearchBarView(searchText: $vm.searchText)
                
                columnTitles
                
                if !showPortfolio {
                    allCoinsList
                        .transition(.move(edge: .leading))
                }
                
                if showPortfolio {
                    portfolioCoinsList
                        .transition(.move(edge: .trailing))
                }
                
                
                
                Spacer(minLength: 0)
            }
            
        }
        .navigationDestination(for: CoinModel.self) { coin in
            DetailView(coin: coin)
        }
        .sheet(isPresented: $showAddPortfolioView) {
            PortfolioView()
                .environmentObject(vm)
        }
        .sheet(isPresented: $showSettingsView) {
            SettingsView()
        }
        
        
        
        
    }
}




#Preview {
    NavigationStack{
        HomeView()
            .navigationBarHidden(true)
    }
    .environmentObject(DeveloperPreview.instance.homeVM)
}





extension HomeView {
    
    private var homeHeader : some View {
        HStack {
            CircleButtonView(iconName: showPortfolio ? "plus" : "info")
                .animation(.none)
                .onTapGesture {
                    if showPortfolio {
                        showAddPortfolioView.toggle()
                    } else {
                        showSettingsView.toggle()
                    }
                }
                .scaleEffect(scale)
                .onChange(of: showPortfolio, { oldValue, newValue in
                    withAnimation(.easeInOut) {
                        scale = 1.2
                        DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
                            withAnimation(Animation.easeInOut) {
                                scale = 1
                            }
                        }
                    }
                })
                .background(
                    CircleButtonAnimationView(animate: $showPortfolio)
                )
                    
            Spacer()
            Text(showPortfolio ? "Portfolio" : "Live Prices")
                .animation(.none)
                .font(.headline)
                .fontWeight(.heavy)
                .foregroundStyle(Color.theme.accent)
            Spacer()
            CircleButtonView(iconName: "chevron.right")
                .rotationEffect(Angle(degrees: showPortfolio ? 180 : 0))
                .onTapGesture {
                    withAnimation(.spring()) {
                        showPortfolio.toggle()
                    }
                }
        } // End HStack
    }
    
    
    private var allCoinsList : some View {
        List {
            ForEach(vm.allCoins) { coin in
                NavigationLink(value: coin) {
                    CoinRowView(coin: coin, showHoldingsColumn: false)
                        .listRowInsets(.init(top: 10, leading: 0, bottom: 5, trailing: 10))
                }
                .listRowInsets(.init(top: 0, leading: 0, bottom: 0, trailing: 10))
                .navigationLinkIndicatorVisibility(.hidden)
            }
        }
        .listStyle(PlainListStyle())
        .refreshable {
            vm.reloadData()
        }
    }
    
    
    private var portfolioCoinsList : some View {
        List {
            ForEach(vm.portfolioCoins) { coin in
                CoinRowView(coin: coin, showHoldingsColumn: true)
                    .listRowInsets(.init(top: 10, leading: 0, bottom: 5, trailing: 10))
            }
        }
        .listStyle(PlainListStyle())
        .refreshable {
            vm.reloadData()
        }
    }
    
    
    private var columnTitles : some View {
        HStack {
            
            HStack(spacing: 4) {
                Text("Coin")
                Image(systemName: "chevron.down")
                    .opacity(
                        (vm.sortOption == .rank || vm.sortOption == .rankReversed) ? 1.0 : 0.0)
                    .rotationEffect(Angle(degrees: vm.sortOption == .rank ? 0 : 180 ))
            }
            .onTapGesture {
                withAnimation(.default) {
                    vm.sortOption = vm.sortOption == .rank ? .rankReversed : .rank
                }
            }
            
            Spacer()
            
            if showPortfolio {
                HStack(spacing: 4) {
                    Text("Holdings")
                    Image(systemName: "chevron.down")
                        .opacity(
                            (vm.sortOption == .holdings || vm.sortOption == .holdingsReversed) ? 1.0 : 0.0)
                        .rotationEffect(Angle(degrees: vm.sortOption == .holdings ? 0 : 180 ))
                }
                .onTapGesture {
                    withAnimation(.default) {
                        vm.sortOption = vm.sortOption == .holdings ? .holdingsReversed : .holdings
                    }
                }
            }
            
            HStack(spacing: 4) {
                Text("Price")
                Image(systemName: "chevron.down")
                    .opacity(
                        (vm.sortOption == .price || vm.sortOption == .priceReversed) ? 1.0 : 0.0)
                    .rotationEffect(Angle(degrees: vm.sortOption == .price ? 0 : 180 ))

            }
            .frame(width: UIScreen.main.bounds.width / 3.5, alignment: .trailing)
            .onTapGesture {
                withAnimation(.default) {
                    vm.sortOption = vm.sortOption == .price ? .priceReversed : .price
                }
            }
            
            Button {
                withAnimation(.linear(duration: 2.0)) {
                    // function to reload the data
                    vm.reloadData()
                }
            } label: {
                Image(systemName: "goforward")
            }
            .rotationEffect((Angle(degrees: vm.isLoading ? 360 : 0)), anchor: .center)



        }
        .font(.caption)
        .foregroundStyle(Color.theme.secondaryText)
        .padding(.horizontal)
    }
    
    
}
