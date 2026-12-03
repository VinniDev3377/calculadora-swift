import SwiftUI

import Playgrounds


struct ContentView : View {
    
    @State var previous = 0
    @State var result = 0
    
    
    @State var operation = 0
    @State var prewiousOperation = 0
    
    
    func reset(){
        previous = 0
        result = 0
        prewiousOperation = 0
        operation = 0
    }
    
    
    func process(digit: Int){
        if operation > 0 {
            result = 0
            prewiousOperation = operation
            operation = -1
            
        }
        
        result = (result * 10 ) + digit
    }
    func calculate(){
        if prewiousOperation == 1 {
           result = previous + result
            prewiousOperation = 0
            
        }else if prewiousOperation == 2 {
            result = previous - result
            prewiousOperation = 0
        }else if prewiousOperation == 3 {
            result = previous * result
            prewiousOperation = 0
        }else if prewiousOperation == 4 {
            result = previous / result
            prewiousOperation = 0
        }
        previous = result
        
    
    
        
    }
    
    var body: some View {
        VStack(alignment: .trailing, spacing: 0)  {
            Spacer()
            HStack{
                Text(String(result))
                    .padding()
                    .lineLimit(1)
                    .font(.system(size: 640 / CGFloat(String(result).count + 8)))
                    .foregroundColor(Color.white)
                    .frame(maxWidth: .infinity)
                    .fixedSize(horizontal: true, vertical: false)
            
            }
        
            HStack{
                Button("AC"){
                  reset()
                        
                
                }.padding()
                    .frame(maxWidth:.infinity)
                    .background(Color(red: 165/255, green: 165/255, blue: 165/255)     )
                    .clipShape(Circle())
        
                
                Button("+/-"){
                    
                }.padding()
                    .frame(maxWidth:.infinity)
                    .background(Color(red: 165/255, green: 165/255, blue: 165/255))
                    .clipShape(Circle())
                   
                
                Button("%"){
                    
                }.padding()
                    .frame(maxWidth:.infinity)
                    .background(Color(red: 165/255, green: 165/255, blue: 165/255))
                    .clipShape(Circle())
                  
                
                Button("/"){
                    calculate()
                    operation = 4
                    
                }.padding(.vertical, 40)
                    .frame(maxWidth:.infinity)
                    .background(Color.orange)
                    .clipShape(Circle())
                    
            }.foregroundColor(Color.white)
        
            HStack{
                Button("7"){
                    process(digit: 7)
                }.padding()
                    .frame(maxWidth:.infinity)
                    .background(Color(red: 51/255, green: 51/255, blue: 51/255)     )
                    .clipShape(Circle())
        
                
                Button("8"){
                    process(digit: 8)
                }.padding()
                    .frame(maxWidth:.infinity)
                    .background(Color(red: 51/255, green: 51/255, blue: 51/255))
                    .clipShape(Circle())
                   
                
                Button("9"){
                    process(digit: 9)
                }.padding()
                    .frame(maxWidth:.infinity)
                    .background(Color(red: 51/255, green: 51/255, blue: 51/255) )
                    .clipShape(Circle())
                  
                
                Button("X"){
                    calculate()
                    operation = 3
                    
                }.padding(.vertical, 40)
                    .frame(maxWidth:.infinity)
                    .background(Color.orange)
                    .clipShape(Circle())
                    
            }.foregroundColor(Color.white)
            
            HStack{
                Button("4"){
                   process(digit: 4)
                    
                }.padding()
                    .frame(maxWidth:.infinity)
                    .background(Color(red: 51/255, green: 51/255, blue: 51/255))
                    .clipShape(Circle())
        
                
                Button("5"){
                    process(digit: 5)
                    
                }.padding()
                    .frame(maxWidth:.infinity)
                    .background(Color(red: 51/255, green: 51/255, blue: 51/255))
                    .clipShape(Circle())
                   
                
                Button("6"){
                    process(digit: 6)
                    
                }.padding()
                    .frame(maxWidth:.infinity)
                    .background(Color(red: 51/255, green: 51/255, blue: 51/255))
                    .clipShape(Circle())
                  
                
                Button("-"){
                    calculate()
                    operation = 2
                    
                }.padding(.vertical,40)
                    .frame(maxWidth:.infinity)
                    .background(Color.orange)
                    .clipShape(Circle())
                    
            }.foregroundColor(Color.white)
            
            HStack{
                Button("1"){
                    process(digit: 1)
                    
                }.padding()
                    .frame(maxWidth:.infinity)
                    .background(Color(red: 51/255, green: 51/255, blue: 51/255))
                    .clipShape(Circle())
        
                
                Button("2"){
                    process(digit: 2)
                    
                }.padding()
                    .frame(maxWidth:.infinity)
                    .background(Color(red: 51/255, green: 51/255, blue: 51/255))
                    .clipShape(Circle())
                
                Button("3"){
                    process(digit: 3)
                }.padding()
                    .frame(maxWidth:.infinity)
                    .background(Color(red: 51/255, green: 51/255, blue: 51/255))
                    .clipShape(Circle())
                  
                
                Button("+"){
                    calculate()
                    operation = 1
                }.padding(.vertical,40)
                    .frame(maxWidth:.infinity)
                    .background(Color.orange)
                    .clipShape(Circle())
                
                    
            }.foregroundColor(Color.white)
            GeometryReader{ geometry in
                HStack{
                    Button("0"){
                        process(digit: 0)
                        
                    }.padding()
                        .frame(minWidth:geometry.size.width / 2)
                        .background(Color(red: 51/255, green: 51/255, blue: 51/255))
                        .clipShape(Circle())
                    
                    Button(","){
                        
                    }.padding()
                        .frame(maxWidth:.infinity)
                        .background(Color(red: 51/255, green: 51/255, blue: 51/255))
                        .clipShape(Circle())
                    
                    Button("="){
                        
                    calculate()
                        prewiousOperation = 99999
                        operation = 99999
                        
                    }.padding(.vertical, 40 )
                        .frame(maxWidth:.infinity)
                        .background(Color.orange)
                        .clipShape(Circle())
                    
                }.foregroundColor(Color.white)
            }.frame(maxHeight : 94)
        
        }
        .frame(maxWidth:.infinity, maxHeight: .infinity)
        .background(Color.black)
        
    }
}

#Preview {
    ContentView()
}
