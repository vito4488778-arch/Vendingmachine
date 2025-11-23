//
//  ContentView.swift
//  Vendingmachine
//
//  Created by 114iosClassStudent04 on 2025/11/23.
//

import SwiftUI

struct ContentView: View {
    @State private var isOn = true
    @State private var choose: String = ""
    @State private var finish: String = "拿取商品中，請稍後"
    @State private var showFinish: Bool = false

    var body: some View {
        VStack(spacing: 16) {
            ZStack{
                RoundedRectangle(cornerRadius: 26, style: .continuous)
                    .fill(Color(.systemGray6))
                    .frame(width: 300, height: 100)
                VStack{
                    Text(isOn ? (choose.isEmpty ? "請輸入編號：" : "請輸入編號：\(choose)") : "維修中...")
                        .font(.headline)
                        .foregroundColor(isOn ? .black : .red)
                        .padding(8)
                    
                    if showFinish {
                        Text(finish)
                            .font(.subheadline)
                            .foregroundColor(.blue)
                            .transition(.opacity)
                    }
                }
            }

            LazyVGrid(columns: Array(repeating: .init(.flexible()), count: 3), spacing: 15) {
                ForEach(1..<10) { num in
                    Button("\(num)") {
                        if isOn {
                            choose.append(String(num))
                            showFinish = false
                        }
                    }
                    .buttonStyle(.bordered)
                }

                Button("訂正") {
                    if isOn {
                        choose = ""
                        showFinish = false
                    }
                }
                .buttonStyle(.bordered)

                Button("0") {
                    if isOn {
                        choose.append("0")
                        showFinish = false
                    }
                }
                .buttonStyle(.bordered)

                Button("購入") {
                    if isOn, !choose.isEmpty {
                        showFinish = true

                        // 可選：幾秒後自動隱藏訊息與清空輸入
                        DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
                            withAnimation {
                                showFinish = false
                            }
                             choose = ""
                        }
                    }
                }
                .buttonStyle(.bordered)
            }
        }
        .padding()
        .animation(.default, value: showFinish)
    }
}

#Preview {
    ContentView()
}
