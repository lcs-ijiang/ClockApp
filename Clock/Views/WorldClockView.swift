//
//  WorldClockView.swift
//  ClockApp
//l
//  Created by Student on 24/2/2026.
//

import SwiftUI

struct WorldClockView: View {
    var body: some View {
        NavigationStack{
            Text ("")
                .navigationTitle(Text("World Clock"))
                .toolbar {
                    
                    ToolbarItem(placement: .topBarLeading) {
                        
                        Button("Edit") {
                            // Does nothing right now
                        }
                        
                    }
                    
                }
            
            VStack{
                
        
                //Ottowa
    CityView ( timeZoneOffset:"Today,+0HRS",city: "Ottawa",time: "6:35", amOrPM: "AM"
                )
        
                //Vancover
    CityView (timeZoneOffset:"Today,-3HRS", city: "Vancover", time: "3:35", amOrPM: "AM")
              
                //Hamburg
    CityView (timeZoneOffset:"Today,+6HRS", city: "Hamburg", time: "12:35", amOrPM: "PM")
                //sydney
    CityView (timeZoneOffset:"Today,+16HRS", city: "Sydney", time: "10:35", amOrPM: "PM")
                        
                 Spacer()
                   }
            }
        }
    }


#Preview {
    LandingView()
}

struct CityView: View {
    //MARK: Stored property

    let timeZoneOffset: String
    let city: String
    let time: String
    let amOrPM: String
    
        // MARK: computed Property Stored (displayed user interface recieved into stored property)
        
    var body: some View {
            HStack{
                //leftSide
                VStack{
                    Text (timeZoneOffset)
                    Text (city)
                        .font(.system(.largeTitle,design: .default,weight: .thin))
                }
                Spacer()
                //RightSide
                Text(time)
                    .font(.system(size:78.0, weight: .thin, design: .default))
                Text (amOrPM)
                    .font(.system(size:42.0, weight: .thin, design: .default))
        }
        
    }
    
}
