//
//  LoginView.swift
//  CineNow
//
//  Created by tarek ahmed on 16/07/2025.
//

import SwiftUI

struct LoginView: View {
    
    @StateObject var viewModel = LoginViewModel()
    @State var showPassword : Bool = false
    @EnvironmentObject var authManager: AuthenticationManager

    var body: some View {
        
        ZStack {
            
            AppColorGradient.appBackGround.gradient
                .edgesIgnoringSafeArea(.all)
            
            VStack(spacing: 30) {
                
                CreateHeaderView()
                
                CreateContent()
                
                Spacer()
            }
            
            
            if viewModel.isLoading {
               LoadingView()
            }
            
        }
        .alert(viewModel.errorMessage, isPresented: $viewModel.showAlert) {
            Button("Ok") {
                
            }
        }
    }
    
    fileprivate func CreateHeaderView() -> some View {
         //HEADER
        return VStack(spacing: 10) {
            Image("image_title")
                .resizable()
                .scaledToFill()
                .frame(width: 45, height: 45)
                .cornerRadius(4)
                .colorInvert()
                .background {
                    Circle()
                        .fill(AppColorGradient.mainComponent.gradient)
                        .frame(width: 90, height: 90)
                }
                .padding()
            
            Text("CineStream")
                .font(.largeTitle)
                .foregroundStyle(.white)
                .bold()
            
            Text("Your gateway to cinema")
                .font(.title3)
                .foregroundStyle(Color.gray)
        }
        .padding(.top)
    }
    
    fileprivate func CreateContentHeader() -> VStack<TupleView<(Text, some View)>> {
        return VStack(spacing: 10) {
            Text("Welcome Back")
                .font(.largeTitle)
                .foregroundStyle(.white)
                .bold()
            
            Text("Sign in to continue your movie journey")
                .lineLimit(1)
                .font(.headline)
                .foregroundStyle(Color.gray)
        }
    }
    
    fileprivate func CreateContent() -> some View {
         //CONTENT
        return VStack(spacing: 30) {
            CreateContentHeader()
            CreateContentForm()
        }
        .padding()
        .frame(maxWidth: .infinity)
        .background(Color(red: 17/255, green: 20/255, blue: 24/255))
        .clipShape(RoundedRectangle(cornerSize: CGSize(width: 20, height: 20))
        )
        .overlay(
            RoundedRectangle(cornerSize: CGSize(width: 20, height: 20))
                .stroke(Color.gray, lineWidth: 1)
        )
        .padding(.horizontal)
    }
    
    fileprivate func CreateContentForm() -> VStack<TupleView<(some View, _ConditionalContent<some View, some View>, some View)>> {
        return VStack(spacing: 30) {
            //Content
            TextField("Enter your email", text: $viewModel.userName)
                .textFieldStyle(AuthRoundedTextField(leadingIcon: "envelope"))
                .textInputAutocapitalization(.never)
            
            
            if showPassword {
                TextField("Enter your password", text: $viewModel.password)
                    .textInputAutocapitalization(.never)
                    .textFieldStyle(AuthRoundedTextField(leadingIcon: "lock",trailingIcon: "eye.slash",onTrailingIconTap: {
                        showPassword = !showPassword
                    }))
                
                
            }else {
                SecureField("Enter your password", text:  $viewModel.password)
                    .textInputAutocapitalization(.never)
                    .textFieldStyle(AuthRoundedTextField(leadingIcon: "lock",trailingIcon: "eye",onTrailingIconTap: {
                        showPassword = !showPassword
                    }))
                
            }
            
            Button("Sign In") {
                Task {
                    if await viewModel.login() {
                        authManager.state = .loggedIn
                    }
                }
            }
            .padding()
            .frame(maxWidth: .infinity)
            .background(AppColorGradient.mainComponent.gradient)
            .clipShape(RoundedRectangle(cornerSize: CGSize(width: 15, height: 15)))
            .foregroundStyle(Color.white)
        }
    }
    
    
}

#Preview {
    LoginView()
}
