//
//  LoginViewController.swift
//  SwiftCart
//
//  Created by Sandeep on 19/08/25.
//

import UIKit

final class LoginViewController: UIViewController {
    private let welcomeLabel: UILabel = {
        let label = UILabel()
        label.text = "Welcome Back,"
        label.font = UIFont(name: "Poppins-Bold", size: 20)
        label.textColor = .black
        return label
    }()
    
    private let subtitleLabel: UILabel = {
        let label = UILabel()
        label.text = "Sign in to continue"
        label.font = .systemFont(ofSize: 14)
        label.textColor = .gray
        return label
    }()
    
    private let emailLabel: UILabel = {
        let label = UILabel()
        label.text = "Username or Email"
        label.font = .systemFont(ofSize: 14, weight: .medium)
        label.textColor = .darkGray
        return label
    }()
    
    private let emailTextField: UITextField = {
        let textField = UITextField()
        textField.placeholder = "Enter your email"
        textField.keyboardType = .emailAddress
        textField.autocapitalizationType = .none
        textField.borderStyle = .none
        return textField
    }()
    
    private let passwordLabel: UILabel = {
        let label = UILabel()
        label.text = "Password"
        label.font = .systemFont(ofSize: 14, weight: .medium)
        label.textColor = .darkGray
        return label
    }()
    
    private let passwordTextField: UITextField = {
        let textField = UITextField()
        textField.placeholder = "Enter your password"
        textField.borderStyle = .none
        textField.autocapitalizationType = .none
        return textField
    }()
    
    private lazy var togglePasswordButton: UIButton = {
        let button = UIButton(type: .system)
        button.setImage(UIImage(systemName: "eye.slash"), for: .normal)
        button.tintColor = .gray
        button.addTarget(self, action: #selector(didTapEyeButton), for: .touchUpInside)
        return button
    }()
    
    private let forgotPasswordButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("Forgot Password?", for: .normal)
        button.setTitleColor(.systemGray, for: .normal)
        button.titleLabel?.font = .systemFont(ofSize: 14)
        button.contentHorizontalAlignment = .right
        return button
    }()
    
    private let loginButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("Login", for: .normal)
        button.backgroundColor = .systemPurple
        button.setTitleColor(.white, for: .normal)
        button.layer.cornerRadius = 8
        button.addTarget(self, action: #selector(handleLogin), for: .touchUpInside)
        button.titleLabel?.font = .boldSystemFont(ofSize: 16)
        return button
    }()
    
    private let signupButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("Create an account", for: .normal)
        button.setTitleColor(ThemeColor.hexStringToUIColor(hex: "FF00FF"), for: .normal)
        button.layer.cornerRadius = 8
        button.titleLabel?.font = .boldSystemFont(ofSize: 16)
        button.addTarget(self, action: #selector(goToSignup), for: .touchUpInside)
        return button
    }()
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white
        setupLayout()
    }
        
    private func setupLayout() {
        let emailStack = UIStackView(arrangedSubviews: [emailLabel, emailTextField])
        emailStack.axis = .vertical
        emailStack.spacing = 4
        addUnderline(to: emailTextField)
        
        let passwordStack = UIStackView(arrangedSubviews: [passwordLabel, passwordTextField])
        passwordStack.axis = .vertical
        passwordStack.spacing = 4
        addUnderline(to: passwordTextField)
        
        passwordTextField.rightView = togglePasswordButton
        passwordTextField.rightViewMode = .always
        
        let stack = UIStackView(arrangedSubviews: [
            welcomeLabel,
            subtitleLabel,
            emailStack,
            passwordStack,
            forgotPasswordButton,
            loginButton,
            signupButton
        ])
        stack.axis = .vertical
        stack.spacing = 20
        
        view.addSubview(stack)
        stack.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            stack.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 24),
            stack.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -24),
            stack.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            
            loginButton.heightAnchor.constraint(equalToConstant: 48)
        ])
    }
    
    private func addUnderline(to textField: UITextField) {
        let underline = UIView()
        underline.backgroundColor = .lightGray
        textField.addSubview(underline)
        underline.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            underline.heightAnchor.constraint(equalToConstant: 1),
            underline.leadingAnchor.constraint(equalTo: textField.leadingAnchor),
            underline.trailingAnchor.constraint(equalTo: textField.trailingAnchor),
            underline.bottomAnchor.constraint(equalTo: textField.bottomAnchor, constant: 6)
        ])
    }
        
    @objc private func didTapEyeButton() {
        passwordTextField.isSecureTextEntry.toggle()
        let icon = passwordTextField.isSecureTextEntry ? "eye.slash" : "eye"
        togglePasswordButton.setImage(UIImage(systemName: icon), for: .normal)
    }
    
    @objc private func goToSignup() {
        let signupVC = CreateAccountViewController()
        navigationController?.pushViewController(signupVC, animated: true)
    }
    
    @objc private func handleLogin() {
        guard let enteredValue = emailTextField.text,
              let password = passwordTextField.text, !enteredValue.isEmpty, !password.isEmpty else {
            let alert = UIAlertController(title: "Error", message: "Please enter Username/Email and password", preferredStyle: .alert)
            alert.addAction(UIAlertAction(title: "Ok", style: .default))
            present(alert, animated: true)
            return
        }
        
        let defaults = UserDefaults.standard
        let savedEmail = defaults.string(forKey: "userEmail")
        let saveUserName = defaults.string(forKey: "username")
        let savedPassword = defaults.string(forKey: "userPassword")
        
        if (enteredValue == savedEmail || enteredValue == saveUserName) && (password == savedPassword) {
            defaults.set(true, forKey: "isLoggedIn")
            let tabBarVC = SwiftCartTabBarController()
                tabBarVC.modalPresentationStyle = .fullScreen
                present(tabBarVC, animated: true)
        } else {
            let alert = UIAlertController(title: "Error", message: "Invalid username or password", preferredStyle: .alert)
            alert.addAction(UIAlertAction(title: "OK", style: .default))
            present(alert, animated: true)
        }
    }
}
