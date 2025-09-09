import SwiftUI

struct ContentView: View {

    @State private var greenNumber: Double = 255
    @State private var redNumber: Double = 255
    @State private var blueNumber: Double = 255
    @State private var opacityNumber: Int = 10

    @State private var colorDiamond: Color = .white

    var body: some View {
        ZStack  {
            Color(.systemGray6)
                .ignoresSafeArea()

            VStack(spacing: 70) {

                Rectangle()
                    .fill(colorDiamond)
                    .frame(width: 200, height: 200)
                    .rotationEffect(.degrees(45))
                    .shadow(radius: 10)
                    .overlay(
                        Rectangle()
                            .stroke(Color.black.opacity(0.3), lineWidth: 2)
                            .rotationEffect(.degrees(45))
                    )


                VStack (spacing: 20){
                    ColorSlider(title: "Red", value: $redNumber, color: .red)
                    ColorSlider(title: "Green", value: $greenNumber, color: .green)
                    ColorSlider(title: "Blue", value: $blueNumber, color: .blue)

           
                    Text("Opacidade: \(Double(opacityNumber) / 10)")
                            .font(.subheadline)
                            .foregroundColor(.gray)
                    HStack {
                        Spacer()
                        Stepper("", value: $opacityNumber, in: 0...10)
                            .labelsHidden()
                        Spacer()
                    }
            
                    
                    Button(action: {
                        let red = redNumber / 255.0
                        let green = greenNumber / 255.0
                        let blue = blueNumber / 255.0
                        let opacity = Double(opacityNumber) / 10.0
                        
                        colorDiamond = Color(red: red, green: green, blue: blue, opacity: opacity)
                    }) {
                        Text("See Color!")
                            .bold()
                            .frame(minWidth: 150)
                            .padding()
                            .background(Color.blue.opacity(0.85))
                            .foregroundColor(.white)
                            .cornerRadius(5)
                    
                    }

                }

                

            }
            .padding(10)
        }
    }
}
struct ColorSlider: View {
    let title: String
    @Binding var value: Double
    let color: Color

    var body: some View {
        HStack {
            Text("\(title)  \(Int(value))")
                .frame(width: 70, alignment: .leading)
                .foregroundColor(color)
            Slider(value: $value, in: 0...255)
                .accentColor(color)
        }
        .padding(.horizontal)
    }
}


struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
