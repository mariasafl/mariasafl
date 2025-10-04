//
//  ContentView.swift
//  test 3 meteo app
//
//  Created by Maria Safl on 04/10/25.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        ZStack {
            LinearGradient(gradient: Gradient(colors: [.blue, .white]),
                           startPoint: .topLeading,
                           endPoint: .bottomTrailing)
                .ignoresSafeArea()
            VStack {
                Text("Athens, GR")
                    .font(.system(size: 30, weight: .medium, design: .default))
                    .foregroundColor(.white)
                    .padding()

                VStack(spacing: 10) {
                    Image(systemName: "cloud.sun.fill")
                        .renderingMode(.original)
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .frame(width: 180, height: 180)

                    Text("76°")
                        .font(.system(size: 70, weight: .medium))
                        .foregroundColor(.white)
                }

                Spacer()

                HStack(spacing: 20) {
                    Weatherdayview(dayOfWeek: "TUE",
                                   imageName: "cloud.sun.fill",
                                   temperature: 24)

                    Weatherdayview(dayOfWeek: "WED",
                                   imageName: "cloud.sun.fill",
                                   temperature: 24)

                    Weatherdayview(dayOfWeek: "THU",
                                   imageName: "cloud.sun.fill",
                                   temperature: 24)

                    Weatherdayview(dayOfWeek: "FRI",
                                   imageName: "cloud.sun.fill",
                                   temperature: 24)

                    Weatherdayview(dayOfWeek: "SAT",
                                   imageName: "cloud.sun.fill",
                                   temperature: 24)
                }

                Spacer()
            }
        }
    }
}

struct Weatherdayview: View {
    var dayOfWeek: String
    var imageName: String
    var temperature: Int

    var body: some View {
        VStack {
            Text(dayOfWeek)
                .font(.system(size: 16, weight: .medium, design: .default))
                .foregroundColor(.white)

            Image(systemName: imageName)
                .renderingMode(.original)
                .resizable()
                .aspectRatio(contentMode: .fit)
                .frame(width: 40, height: 40)

            Text("\(temperature)°")
                .font(.system(size: 28, weight: .medium))
                .foregroundColor(.white)
        }
    }
}

#Preview {
    ContentView()
}
