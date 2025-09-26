//
//  ContentView.swift
//  discussion3
//
//  Created by Dylan Chhum on 7/26/24.
//  Edited by Gabriel SAVINAUD on 9/25/25

import SwiftUI

struct ContentView: View {

    var body: some View {
        ZStack {
            albumView()
                
            
            BlurView(style: .systemMaterialDark)
                .ignoresSafeArea(.all)
//
            VStack {
                albumView()
                titleView()
                playbackView()
                controlButtonsView()
                additionalButtonsView()
            }
        }
    }
     
}

// Do not worry about this
struct BlurView: UIViewRepresentable {
    var style: UIBlurEffect.Style

    func makeUIView(context: Context) -> UIVisualEffectView {
        let view = UIVisualEffectView(effect: UIBlurEffect(style: style))
        return view
    }

    func updateUIView(_ uiView: UIVisualEffectView, context: Context) {
        uiView.effect = UIBlurEffect(style: style)
    }
}

struct albumView: View {
    var body: some View {
        Image("SremmLife")
            .resizable().padding(.horizontal,5)
            .frame(maxWidth: .infinity, maxHeight: 400)
            .cornerRadius(10)
    }
}


struct titleView: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 5) {  // Alignement à gauche
            Text("No Type")
                .foregroundColor(.white)
                .font(.title2)
                .fontWeight(.bold)
            
            Text("Rae Sremmurd")
                .foregroundColor(.gray)
                .font(.title3)
        }
        .frame(maxWidth: .infinity, alignment: .leading)  // Force l'alignement à gauche
        .padding(.horizontal, 20)  // Espace sur les côtés
        .padding(.top, 20)         // Espace avec l'image du dessus
    }
}

struct playbackView: View {
    var body: some View {
        VStack {
            ZStack {
                Circle()
                    .frame(height:10)
                    .foregroundColor(.white)
                    .padding([.trailing], 370)
                Rectangle()
                    .cornerRadius(/*@START_MENU_TOKEN@*/3.0/*@END_MENU_TOKEN@*/)
                    .frame(height: 5)
                    .padding([.leading, .trailing], 10)
                    .foregroundColor(.white)
                    .opacity(0.3)
            }
            
            HStack {
                Text("0:00")
                    .opacity(0.6)
                    .foregroundColor(.white)
                Spacer()
                Text("-3:19")
                    .opacity(0.6)
                    .foregroundColor(.white)
            }
            .padding([.trailing, .leading], 10)
        }
    }
}

        struct controlButtonsView: View {
            var body: some View {
                HStack(spacing: 40) {
                    // Bouton shuffle/repeat
                    Button(action: {}) {
                        Image(systemName: "shuffle")  // Icône shuffle plus commune
                            .font(.title2)
                            .foregroundColor(.white)
                    }
                    
                    // Bouton précédent
                    Button(action: {}) {
                        Image(systemName: "backward.fill")
                            .font(.title)
                            .foregroundColor(.white)
                    }
                    
                    // Bouton play/pause
                    Button(action: {}) {
                        ZStack {
                            Circle()
                                .fill(Color.white)
                                .frame(width: 60, height: 60)
                            
                            Image(systemName: "play.fill")
                                .font(.title2)
                                .foregroundColor(.black)
                        }
                    }
                    
                    // Bouton suivant
                    Button(action: {}) {
                        Image(systemName: "forward.fill")
                            .font(.title)
                            .foregroundColor(.white)
                    }
                    
                    // Bouton AirPlay
                    Button(action: {}) {
                        Image(systemName: "airplayaudio")
                            .font(.title2)
                            .foregroundColor(.white)
                    }
                }
                .padding(.vertical, 20)
            }
        }
    
                
struct additionalButtonsView : View {
    var body: some View {
        HStack(alignment: .center, spacing: 10) {
            Spacer()
            
            Button(action: {}) {
                Image(systemName: "square.and.arrow.up")
                    .font(.title2)
                    .foregroundColor(.white)
            }
            
            Button(action: {}) {
                Image(systemName: "list.bullet.circle")
                    .font(.title2)
                    .foregroundColor(.white)
                Image("list.bullet")
            }
        }
        .padding(.vertical,10)
        .padding(.horizontal,10)
    
    }
}

#Preview {
    ContentView()
}
