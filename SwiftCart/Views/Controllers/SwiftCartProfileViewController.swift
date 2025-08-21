//
//  SwiftCartProfileViewController.swift
//  SwiftCart
//
//  Created by Sandeep on 19/08/25.
//

import UIKit

class SwiftCartProfileViewController: UIViewController {
    
    private let swiftCartTableView: UITableView = {
        let tableView = UITableView()
        tableView.translatesAutoresizingMaskIntoConstraints = false
        tableView.separatorStyle = .none
        return tableView
    }()
    
    private let menuItems = [
        "Orders",
        "Customer Care",
        "Invite Friends & Earn",
        "Swift cart Wallet",
        "Saved Cards",
        "My Rewards",
        "Address",
        "Notifications"
    ]
    
    override func viewDidLoad() {
        super.viewDidLoad()
        title = "My Account"
        view.backgroundColor = .systemBackground
        setupTableView()
    }
    
    private func setupTableView() {
        view.addSubview(swiftCartTableView)
        swiftCartTableView.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            swiftCartTableView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            swiftCartTableView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            swiftCartTableView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            swiftCartTableView.trailingAnchor.constraint(equalTo: view.trailingAnchor)
            
        ])
        
        swiftCartTableView.delegate = self
        swiftCartTableView.dataSource = self
        
        swiftCartTableView.register(UserProfileHeaderCell.self, forCellReuseIdentifier: "UserProfileHeaderCell")
        swiftCartTableView.register(MenuItemListCell.self, forCellReuseIdentifier: "MenuItemListCell")
        
        //  Addinng Logout button at tableview's footer.
        swiftCartTableView.tableFooterView = createLogoutButton()
    }
    
    // MARK: - Logout Button
    private func createLogoutButton() -> UIView {
        let footerView = UIView(frame: CGRect(x: 0, y: 0, width: view.frame.width, height: 100))
        
        let button = UIButton(type: .system)
        button.setTitle("Logout", for: .normal)
        button.setTitleColor(.white, for: .normal)
        button.backgroundColor = ThemeColor.hexStringToUIColor(hex: "000000")
        button.layer.cornerRadius = 8
        button.addTarget(self, action: #selector(logoutTapped), for: .touchUpInside)
        
        footerView.addSubview(button)
        button.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            button.centerXAnchor.constraint(equalTo: footerView.centerXAnchor),
            button.centerYAnchor.constraint(equalTo: footerView.centerYAnchor, constant: -30),
            button.widthAnchor.constraint(equalToConstant: 200),
            button.heightAnchor.constraint(equalToConstant: 44)
        ])
        
        return footerView
    }
    
    @objc private func logoutTapped() {
        let alert = UIAlertController(
            title: "Logout",
            message: "Are you sure you want to logout?",
            preferredStyle: .alert
        )
        let okAction = UIAlertAction(title: "OK", style: .destructive) { _ in
            // Performing logout
            UserDefaults.standard.set(false, forKey: "isLoggedIn")
            UserDefaults.standard.removeObject(forKey: "userEmail")
            UserDefaults.standard.removeObject(forKey: "username")
            UserDefaults.standard.removeObject(forKey: "userPassword")
            
            let loginVC = LoginViewController()
            let nav = UINavigationController(rootViewController: loginVC)
            nav.modalPresentationStyle = .fullScreen
            self.present(nav, animated: true)
        }
        
        let cancelAction = UIAlertAction(title: "Cancel", style: .cancel, handler: nil)
        alert.addAction(okAction)
        alert.addAction(cancelAction)
        present(alert, animated: true, completion: nil)
    }
}


// MARK: - UITableView Delegate & DataSource
extension SwiftCartProfileViewController: UITableViewDelegate, UITableViewDataSource {
    
    func numberOfSections(in tableView: UITableView) -> Int {
        return 2
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        if section == 0 {
            return 1 // This is for profile header
        } else {
            return menuItems.count
        }
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        if indexPath.section == 0 {
            let cell = tableView.dequeueReusableCell(withIdentifier: "UserProfileHeaderCell", for: indexPath) as! UserProfileHeaderCell
            cell.selectionStyle = .none
            cell.configure(name: "sandeep", email: "megavathsandeep5839@gmail.com", phone: "8639963942", initials: "SA")
            cell.editButton.addTarget(self, action: #selector(editTapped), for: .touchUpInside)
            return cell
        } else {
            let cell = tableView.dequeueReusableCell(withIdentifier: "MenuItemListCell", for: indexPath) as! MenuItemListCell
            cell.configure(with: menuItems[indexPath.row])
            return cell
        }
    }
    
    @objc private func editTapped() {
        //As of now, edit button does nothing.
    }
}
