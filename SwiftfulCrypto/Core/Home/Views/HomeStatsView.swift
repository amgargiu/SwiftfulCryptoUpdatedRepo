//
//  HomeStatsView.swift
//  SwiftfulCrypto
//
//  Created by Antonio Gargiulo on 2/3/26.
//

import SwiftUI

struct HomeStatsView: View {
    
    @EnvironmentObject var vm: HomeViewModel
    @Binding var showportfolio: Bool
    
    var body: some View {
        HStack {
            ForEach(vm.statistics) { stat in
                StatisticView(stat: stat)
                    .frame(width: UIScreen.main.bounds.width / 3)
            }
        }
        .frame(maxWidth: UIScreen.main.bounds.width,
               alignment: showportfolio ? .trailing : .leading)
    }
}

#Preview {
    HomeStatsView(showportfolio: .constant(false))
        .environmentObject(DeveloperPreview.instance.homeVM)
}
