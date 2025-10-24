//
//  AddItem.swift
//  TodoApp
//
//  Created by Apple on 16/10/25.
//

import SwiftUI

struct AddItem: View {
    
    @Environment(\.presentationMode) var presentationMode
    @EnvironmentObject var listViewModel : ListViewModel
    @State var textFieldText : String = ""
    @State var titleError = ""
    @State var alertTitle = false
    
    var body: some View {
        ScrollView {
            VStack {
                TextField("Add an Item", text: $textFieldText)
                    .padding(.horizontal)
                    .frame(height:55)
                    .background(Color(#colorLiteral(red: 0.8039215803, green: 0.8039215803, blue: 0.8039215803, alpha: 1)))
                    .cornerRadius(10)
                
                Button(action :
                        saveButtonPressed ,
                 label: {
                    Text("Save".uppercased())
                        .foregroundStyle(.white)
                        .font(.headline)
                        .frame(height : 55)
                        .frame(maxWidth : .infinity)
                        .background(Color.accentColor)
                        .clipShape(.buttonBorder)
                })

            }
            .padding(14)
        }
        
        .navigationTitle("Add an Item 🖋️")
        .alert(isPresented: $alertTitle, content: alertErr)
    }
    
    func saveButtonPressed() {
     if textAppropriate() {
            listViewModel.addItem(title: textFieldText)
            presentationMode.wrappedValue.dismiss()
        }
   }
    
    func textAppropriate()-> Bool {
        if textFieldText.count < 3 {
            alertTitle.toggle()
            titleError = "Please Enter alteast 3 charecters 😰 🤯‼️"
            return false
        }
        return true
    }
    
    func alertErr()-> Alert {
        let alert = Alert(title: Text(titleError))
        return alert
    }
    
   
}

#Preview {
    NavigationStack {
        AddItem(textFieldText: "")
    }
    .environmentObject(ListViewModel())
}
