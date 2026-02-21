//
//  SettingsView.swift
//  SwiftfulCrypto
//
//  Created by Antonio Gargiulo on 2/15/26.
//

import SwiftUI

struct SettingsView: View {
    
    @Environment(\.dismiss) var dismiss
    let defaultURL = URL(string: "https://www.google.com")!
    let youtubeURL = URL(string: "https://www.youtube.com")!
    let coffeeURL = URL(string: "https://www.starbucks.com")!
    let coingeckoURL = URL(string: "https://www.coingecko.com")!
    let personalURL = URL(string: "https://github.com/amgargiu")!
    
    var body: some View {
        NavigationStack {
            List {
                intitalAppSection
                coinGeckoSection
                developerSection
                applicationSections
            }
            .listStyle(GroupedListStyle())
            .navigationTitle(Text("Settings"))
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    XMarkButton()
                }
            }
        }
    }
}

#Preview {
    SettingsView()
}


extension SettingsView {
    
    private var intitalAppSection: some View {
        Section {
            VStack (alignment: .leading) {
                Image("logo")
                    .resizable()
                    .frame(width: 100, height: 100)
                    .clipShape(RoundedRectangle(cornerRadius: 20))
                Text("Made by using SwiftFul Thinking - use MVVM advanced Arch, Combine framework to download data, and CoreData for local storage. 😎")
                    .font(.callout)
                    .fontWeight(.medium)
                    .foregroundStyle(Color.theme.accent)
            }
            .padding(.vertical)
            
            Link("Visit Youtube Channel 😒", destination: youtubeURL)
            Link("Visit Coffee Shop ☕", destination: coffeeURL)
            
        } header: {
            Text("SwiftFulThinking")
        }
    }
    
    private var coinGeckoSection: some View {
        Section {
            VStack (alignment: .leading) {
                Image("coingecko")
                    .resizable()
                    .scaledToFit()
                    .frame(height: 100)
                    .clipShape(RoundedRectangle(cornerRadius: 20))
                Text("Cryptocurrency data that is used in this app comes from a free api coming for coin gecko - prices may be slightly delayed")
                    .font(.callout)
                    .fontWeight(.medium)
                    .foregroundStyle(Color.theme.accent)
            }
            .padding(.vertical)
   
            Link("Visit CoinGecko 💰", destination: coingeckoURL)
            
        } header: {
            Text("CoinGecko")
        }
    }
    
    private var developerSection: some View {
        Section {
            VStack (alignment: .leading) {
                Image("logo")
                    .resizable()
                    .scaledToFit()
                    .frame(height: 100)
                    .clipShape(RoundedRectangle(cornerRadius: 20))
                Text("Hello this app was develped by me it uses swiftui and is written in swift - project benefits from multithreading - pubs and subs and data persistance with CoreData and the FileManager")
                    .font(.callout)
                    .fontWeight(.medium)
                    .foregroundStyle(Color.theme.accent)
            }
            .padding(.vertical)
   
            Link("Visit Personal Website 👻", destination: personalURL)

        } header: {
            Text("Developer")
        }
    }
    
    private var applicationSections: some View {
        Section {
   
            Link("Terms of Service", destination: defaultURL)
            Link("Privacy Policy", destination: defaultURL)
            Link("Company Website", destination: defaultURL)
            Link("LearnMore", destination: defaultURL)


        } header: {
            Text("Developer")
        }
    }
    

}
