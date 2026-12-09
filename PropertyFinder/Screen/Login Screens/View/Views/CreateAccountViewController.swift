//
//  CreateAccountViewController.swift
//  PropertyFinder
//
//  Created by ToqSoft on 30/11/26.
//

import UIKit

class CreateAccountViewController: UIViewController {
    
    @IBOutlet weak var logoImage: UIImageView!
    @IBOutlet weak var nameTextField: UITextField!
    @IBOutlet weak var emailTextField: UITextField!
    @IBOutlet weak var phoneNumberTextField: UITextField!
    @IBOutlet weak var agreeStackView: UIStackView!
    @IBOutlet weak var agreeButton: UIButton!
    @IBOutlet weak var termsAndPrivacyLabel: UILabel!
    @IBOutlet weak var otpView: UIView!
    @IBOutlet weak var otpViewHeight: NSLayoutConstraint!
    @IBOutlet var otpTextFields: [UITextField]!
    @IBOutlet weak var invalidOTPView: UIView!
    @IBOutlet weak var invalidOTPViewHeight: NSLayoutConstraint!
    @IBOutlet weak var resendButton: UIButton!
    @IBOutlet weak var resendTimerLabel: UILabel!
    @IBOutlet weak var createAccountButton: UIButton!
    @IBOutlet weak var loginStackView: UIStackView!
    @IBOutlet weak var loginButton: UIButton!
    
    var userDetailsTextFields : [UITextField] = []
    let flagLabel = UILabel()
    let countryCodeButton = UIButton(type: .system)
    let changeBUtton = UIButton(type: .system)
    var areAllTextFieldsFilled = false
    var isAgreeButtonTapped = false
    var isEmailEditingAllowed = true
    
    var timer : Timer?
    var remainingSeconds = 60
    let validOTPNumber = "123456"
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        nameTextField.delegate = self
        emailTextField.delegate = self
        phoneNumberTextField.delegate = self
        
        agreeStackView.isHidden = false
        loginStackView.isHidden = false
        
        otpView.isHidden = true
        otpViewHeight.constant = 0
        
        invalidOTPView.isHidden = true
        invalidOTPViewHeight.constant = 0
        
        setupInitialElements()
        setupTextFieldTargets()
        setupEmailTextField()
        setupCountryCodeButton()
        setupAgreeButton()
        setupTermsAndPrivacyPolicy()
        setupOTPFields()
    }
    
    func setupInitialElements(){
        
        
        [agreeButton, createAccountButton].forEach { disable in
            disable?.isEnabled = false
        }
        
        createAccountButton.setTitle("Send OTP to Email", for: .normal)
        createAccountButton.setTitle("Send OTP to Email", for: .disabled)

        createAccountButton.setTitleColor(.white, for: .normal)
        createAccountButton.setTitleColor(.white, for: .disabled)
        
        agreeButton.setImage( UIImage(systemName: "square"),for: .normal)
        
        let buttonImage = UIImage(systemName: "arrow.right")?
                   .withTintColor(.white, renderingMode: .alwaysOriginal)
        createAccountButton.setImage(buttonImage, for: .normal)
        createAccountButton.setImage(buttonImage, for: .disabled)
        
        createAccountButton.backgroundColor = UIColor(red: 30/255, green: 58/255, blue: 95/255, alpha: 0.3)
    }
    
    
    func setupTextFieldTargets() {

        nameTextField.addTarget( self, action: #selector(textFieldDidChange),for: .editingChanged)

        emailTextField.addTarget( self,action: #selector(textFieldDidChange),for: .editingChanged)

        phoneNumberTextField.addTarget(self,action: #selector(textFieldDidChange),for: .editingChanged)
    }
    
    @objc func textFieldDidChange() {

        let name = nameTextField.text ?? ""
        let email = emailTextField.text ?? ""
        let mobile = phoneNumberTextField.text ?? ""

        let isNameFilled = !name.trimmingCharacters(in: .whitespaces).isEmpty
        let isEmailFilled = !email.trimmingCharacters(in: .whitespaces).isEmpty
        let isMobileFilled = !mobile.trimmingCharacters(in: .whitespaces).isEmpty

        areAllTextFieldsFilled = isNameFilled && isEmailFilled && isMobileFilled

        // Reset agreement if any field becomes empty
        if !areAllTextFieldsFilled {
            
                isAgreeButtonTapped = false
                agreeButton.setImage( UIImage(systemName:"square"),for: .normal )
            
        }else{
            agreeStackView.isHidden = false
            otpView.isHidden = true
            otpViewHeight.constant = 0
            
            invalidOTPView.isHidden = true
            invalidOTPViewHeight.constant = 0
        }
        
        updateUI()
    }
    
    func updateUI() {

        let borderColor = UIColor(hex: "#64748B").cgColor

        // TextField Borders
        userDetailsTextFields = [nameTextField!,emailTextField!,phoneNumberTextField!]

        for textField in userDetailsTextFields {

            textField.layer.borderWidth = 1

            textField.layer.borderColor = borderColor
        }

        // Agree Button
        agreeButton.isEnabled = areAllTextFieldsFilled
        agreeButton.alpha = areAllTextFieldsFilled ? 1.0 : 0.5

        // Create Account Button
        let canCreateAccount = areAllTextFieldsFilled && isAgreeButtonTapped

        createAccountButton.isEnabled = canCreateAccount

        createAccountButton.backgroundColor = canCreateAccount
                   ? UIColor(hex: "#1E3A5F")
                   : UIColor(red: 30/255, green: 58/255, blue: 95/255, alpha: 0.3)
    }
    
    func setupEmailTextField() {

        let imageView = UIImageView()
        imageView.image = UIImage(systemName: "envelope")
        imageView.tintColor = .systemGray
        imageView.contentMode = .scaleAspectFit
        
        
        nameTextField.leftView = UIView(frame: CGRect(x: 0, y: 0, width: 15, height: 50))
        nameTextField.leftViewMode = .always
        

        let imageContainerView = UIView(frame: CGRect(x: 0, y: 0, width: 40, height: 50))

        imageView.frame = CGRect(x: 15, y: 0, width: 20, height: 50)
        
        
        let buttonContainerView = UIView(frame: CGRect(x: 0, y: 0, width: 80, height: 50))
        
        let attributes: [NSAttributedString.Key: Any] = [
            .underlineStyle: NSUnderlineStyle.single.rawValue,
            .foregroundColor: UIColor(hex: "#006A63"),
            .font: UIFont.systemFont(ofSize: 12, weight: .semibold)
        ]
        let attributedTitle = NSAttributedString( string: "Change",attributes: attributes)
        changeBUtton.setAttributedTitle(attributedTitle, for: .normal)

        changeBUtton.frame = CGRect( x: 0, y: 0, width: 65,  height: 50)
    
        changeBUtton.addTarget( self, action: #selector(changeButtonTapped),for: .touchUpInside)

        imageContainerView.addSubview(imageView)
        buttonContainerView.addSubview(changeBUtton)

        emailTextField.leftView = imageContainerView
        emailTextField.leftViewMode = .always
        
        emailTextField.rightView = buttonContainerView
        emailTextField.rightViewMode = .always
        
        changeBUtton.isHidden = true
    }

    @objc func changeButtonTapped(){
             
        nameTextField.isEnabled = false
        phoneNumberTextField.isEnabled = false
        emailTextField.isEnabled = true
        isEmailEditingAllowed = true
        changeBUtton.isHidden = true
        emailTextField.becomeFirstResponder()
        
        timer?.invalidate()
        
        UIView.animate(withDuration: 0.3) {
            
            for textfield in self.otpTextFields{
                textfield.layer.borderColor = UIColor(hex: "64748B").cgColor
                textfield.layer.borderWidth = 1
            }
            
            self.clearOTPFields()
            self.otpView.isHidden = true
            self.otpViewHeight.constant = 0
            self.invalidOTPView.isHidden = true
            self.invalidOTPViewHeight.constant = 0
            self.agreeStackView.isHidden = false
            self.createAccountButton.setTitle( "Create Account", for: .normal)
            self.view.layoutIfNeeded()
            }
    }
    
    func setupCountryCodeButton() {

            let containerView = UIView(frame:CGRect(x: 0, y: 0, width: 165, height: 80))
    
            //containerView.backgroundColor = UIColor(hex: "#EFF4FF")
            flagLabel.text = "🇸🇾"
            flagLabel.font = .systemFont(ofSize: 20)
            flagLabel.textAlignment = .center
        
            countryCodeButton.setTitle("+963 (SY)", for: .normal)
            countryCodeButton.titleLabel?.font = .systemFont( ofSize: 12, weight: .semibold)
            countryCodeButton.setTitleColor(UIColor(hex: "#131B2E"), for: .normal)
            countryCodeButton.titleLabel?.textAlignment = .center
        
            let countryButton = UIButton(type: .system)
            let iconConfig = UIImage.SymbolConfiguration(scale: .medium)
            countryButton.setImage( UIImage(systemName: "chevron.down")?.withConfiguration(iconConfig),for: .normal)
            countryButton.tintColor = UIColor(hex: "#131B2E")
        
            containerView.addSubview(flagLabel)
            containerView.addSubview(countryCodeButton)
            containerView.addSubview(countryButton)
        
            countryButton.addTarget(self,action: #selector(countryCodeButtonTapped),for: .touchUpInside)
            countryCodeButton.addTarget(self, action: #selector(countryCodeButtonTapped), for: .touchUpInside)

            flagLabel.translatesAutoresizingMaskIntoConstraints = false
            countryCodeButton.translatesAutoresizingMaskIntoConstraints = false
            countryButton.translatesAutoresizingMaskIntoConstraints = false

            NSLayoutConstraint.activate([

            flagLabel.leadingAnchor.constraint( equalTo: containerView.leadingAnchor,constant: 10),
            flagLabel.centerYAnchor.constraint( equalTo: containerView.centerYAnchor),
            flagLabel.widthAnchor.constraint(equalToConstant: 25),
            countryCodeButton.leadingAnchor.constraint( equalTo: flagLabel.trailingAnchor, constant: 3),
            countryCodeButton.centerYAnchor.constraint( equalTo: containerView.centerYAnchor),
            countryCodeButton.widthAnchor.constraint(equalToConstant: 75),
            countryButton.leadingAnchor.constraint(equalTo: countryCodeButton.trailingAnchor, constant: 3),
            countryButton.trailingAnchor.constraint(equalTo: containerView.trailingAnchor,constant: -5),
            countryButton.centerYAnchor.constraint(equalTo: containerView.centerYAnchor),
            countryButton.widthAnchor.constraint(equalToConstant: 30),
            countryButton.heightAnchor.constraint(equalToConstant: 40)
            
           ])
        
            phoneNumberTextField.leftView = containerView
            phoneNumberTextField.leftViewMode = .always
    }
    
    @objc func countryCodeButtonTapped() {

        let alert = UIAlertController(title: "Select Country",message: "Choose your country code",preferredStyle: .actionSheet)

        let countries: [(name: String, flag: String, code: String, isoCode: String)] = [

            ("India", "🇮🇳", "+91", "IN"),
            ("UAE", "🇦🇪", "+971", "AE"),
            ("Saudi Arabia", "🇸🇦", "+966", "SA"),
            ("Syria", "🇸🇾", "+963", "SY"),
            ("USA", "🇺🇸", "+1", "US"),
            ("UK", "🇬🇧", "+44", "GB"),
            ("Canada", "🇨🇦", "+1", "CA"),
            ("Australia", "🇦🇺", "+61", "AU"),
            ("Singapore", "🇸🇬", "+65", "SG"),
            ("Malaysia", "🇲🇾", "+60", "MY"),
            ("Qatar", "🇶🇦", "+974", "QA"),
            ("Kuwait", "🇰🇼", "+965", "KW"),
            ("Oman", "🇴🇲", "+968", "OM")
        ]

        for country in countries {

            let action = UIAlertAction(title: "\(country.flag) \(country.name) (\(country.code))",style: .default) { [weak self] _ in

                self?.updateCountryCode(flag: country.flag,code: country.code, isoCode: country.isoCode)
            }

            alert.addAction(action)
        }
            alert.addAction(UIAlertAction(title: "Cancel", style: .cancel))

            // iPad Support
            if let popover = alert.popoverPresentationController {

                popover.sourceView = phoneNumberTextField
                popover.sourceRect = phoneNumberTextField.bounds
            }

            present(alert, animated: true)
    }
    
    func updateCountryCode(flag: String, code: String,isoCode: String) {

        flagLabel.text = flag

        countryCodeButton.setTitle("\(code) (\(isoCode))", for: .normal)
    }
    
    func setupTermsAndPrivacyPolicy(){
        
        let tremsAndPrivacy = "I agree to the Terms of Service and Privacy Policy."

           let attributedString = NSMutableAttributedString(
               string: tremsAndPrivacy
           )

           let regularFont = UIFont.systemFont(ofSize: 12, weight: .regular)
           let semiboldFont = UIFont.systemFont(ofSize: 11, weight: .semibold)

           let regularColor = UIColor(hex: "43474E")
           let highlightColor = UIColor(hex: "#022448")

           // Apply default style
           attributedString.addAttributes([
               .font: regularFont,
               .foregroundColor: regularColor
           ], range: NSRange(location: 0, length: attributedString.length))

           // Highlight Terms of Service
           let termsRange = (tremsAndPrivacy as NSString).range(of: "Terms of Service")

           attributedString.addAttributes([
               .font: semiboldFont,
               .foregroundColor: highlightColor,
               .underlineStyle: NSUnderlineStyle.single.rawValue,
               .underlineColor: UIColor(red: 2/255, green: 36/255, blue: 72/255, alpha: 0.3)
           ], range: termsRange)

           // Highlight Privacy Policy
           let privacyRange = (tremsAndPrivacy as NSString).range(of: "Privacy Policy")

           attributedString.addAttributes([
               .font: semiboldFont,
               .foregroundColor: highlightColor,
               .underlineStyle: NSUnderlineStyle.single.rawValue,
               .underlineColor :UIColor(red: 2/255, green: 36/255, blue: 72/255, alpha: 0.3)
           ], range: privacyRange)

           termsAndPrivacyLabel.attributedText = attributedString
        
    }
    
    func setupAgreeButton() {

        agreeButton.setImage( UIImage(systemName: "checkmark.square.fill"),for: .selected)

        agreeButton.setImage( UIImage(systemName: "square"),for: .normal)
        
        agreeButton.layer.cornerRadius = 4
    }
    
    func updateLoginButton() {

        let name = nameTextField.text?.trimmingCharacters(in: .whitespacesAndNewlines) ?? ""
        let email = emailTextField.text?.trimmingCharacters(in: .whitespacesAndNewlines) ?? ""
        let phone = phoneNumberTextField.text?.trimmingCharacters(in: .whitespacesAndNewlines) ?? ""

        let isNameValid = !name.isEmpty
        let isEmailValid = isValidEmail(email)
        let isPhoneValid = isValidPhoneNumber(phone)

        let isFormValid = isNameValid && isEmailValid && isPhoneValid

        createAccountButton.isEnabled = isFormValid && agreeButton.isSelected

        createAccountButton.backgroundColor = createAccountButton.isEnabled
            ? UIColor(hex: "#1E3A5F")
            : UIColor(red: 30/255, green: 58/255, blue: 95/255, alpha: 0.3)
    }
    
    func isValidEmail(_ email: String) -> Bool {
        let emailRegex = "^[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,}$"

        return email.range(of: emailRegex,options: .regularExpression) != nil
    }

    func isValidPhoneNumber(_ phoneNumber: String) -> Bool {
        
        let mobileRegex = "^[0-9]{10}$"
        
        return phoneNumber.range(of: mobileRegex,options: .regularExpression) != nil
    }
    
    func setupOTPFields(){
    
        for textField in otpTextFields {
            textField.delegate = self
            textField.keyboardType = .numberPad
            textField.textAlignment = .center
            textField.textContentType = .oneTimeCode
            textField.autocorrectionType = .no
            textField.spellCheckingType = .no
            textField.clipsToBounds = true
        }
        
        //otpTextFields.first?.becomeFirstResponder()
    }
    
    func isValidOTP(){
        
        let enteredOTP = otpTextFields.compactMap{$0.text}.joined()
        
        if otpTextFields.contains(where: { $0.text?.isEmpty == true }){
            
            errorAlert(title: "Property Finder", message: "Please fill all OTP fields")
        }
        
        if enteredOTP == validOTPNumber{
                invalidOTPView.isHidden = true
                invalidOTPViewHeight.constant = 0
            
                for textfield in otpTextFields{
                    textfield.layer.borderColor = UIColor(hex: "64748B").cgColor
                    textfield.layer.borderWidth = 1
            }
                savedUserDate()
                navigateToLoginScreen()
        }else{
                invalidOTPView.isHidden = false
                invalidOTPViewHeight.constant = 60
           
                for textfield in otpTextFields{
                    textfield.layer.borderColor = UIColor.red.cgColor
                    textfield.layer.borderWidth = 1
            }
            view.layoutIfNeeded()
            shakeOTPFields()
        }
    }
    
    func clearOTPFields(){
        
        for textField in otpTextFields {
                   textField.text = ""
               }
        
        otpTextFields.first?.becomeFirstResponder()
        
    }
    
    func shakeOTPFields() {

        for textField in otpTextFields {

            let animation = CAKeyframeAnimation(keyPath: "transform.translation.x")
            animation.timingFunction = CAMediaTimingFunction(name: .easeInEaseOut)
            animation.values = [0, -10, 10, -8, 8, -5, 5, 0]
            animation.duration = 0.4
            textField.layer.add(animation, forKey: "shake")
        }
    }
    
    func starResendTimer(){
        
            timer?.invalidate()

            remainingSeconds = 60
            resendButton.isEnabled = false

            updateTimerLabel()

            timer = Timer.scheduledTimer( timeInterval: 1.0,target: self,selector: #selector(timerCountDown), userInfo: nil,repeats: true)
           }

           @objc func timerCountDown() {

               remainingSeconds -= 1

               updateTimerLabel()

               if remainingSeconds <= 0 {

                   timer?.invalidate()
                   timer = nil
                   resendButton.isEnabled = true
                   resendTimerLabel.text = ""
               }
           }

    func updateTimerLabel() {

            resendTimerLabel.text = "(\(remainingSeconds)s)"
        }
    
    func navigateToLoginScreen(){
        
        guard let loginVC = storyboard?.instantiateViewController(withIdentifier: "LoginViewController") as? LoginViewController else{
            return
        }
        loginVC.modalPresentationStyle = .fullScreen
        present(loginVC, animated: true)
    }
    
    func savedUserDate(){
        
        UserDefaults.standard.set(nameTextField.text ?? "", forKey: "userName")
        UserDefaults.standard.set(emailTextField.text ?? "", forKey: "userEmailId")
        UserDefaults.standard.set(phoneNumberTextField.text ?? "", forKey: "userPhoneNumber")
    
        print("Saved all user details successfully")
    }
    
    
    func disableAllUserDetailsTextFields() {

        userDetailsTextFields = [ nameTextField, emailTextField, phoneNumberTextField]

        for textField in userDetailsTextFields {
            textField.isEnabled = false
        }

        changeBUtton.isHidden = false
    }
    
    func errorAlert(title: String, message: String) {
        
        let alert = UIAlertController(title: title, message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default, handler: nil))
        present(alert, animated: true, completion: nil)
    }
    
    @IBAction func agreeButtonTapped(_ sender: UIButton) {
        
        guard areAllTextFieldsFilled else { return }

               isAgreeButtonTapped.toggle()

               let imageName = isAgreeButtonTapped ? "checkmark.square.fill" : "square"

               agreeButton.setImage(UIImage(systemName: imageName), for: .normal)
        
        updateUI()
      
    }
    
    @IBAction func resendButtonTapped(_ sender: UIButton) {
        
        invalidOTPView.isHidden = true
        clearOTPFields()
        otpTextFields.first?.becomeFirstResponder()
        starResendTimer()
        
        for textfield in otpTextFields{
            textfield.layer.borderColor = UIColor(hex: "64748B").cgColor
            textfield.layer.borderWidth = 1
        }

    }
    
    @IBAction func createAccountButtonTapped(_ sender: UIButton) {
        
        let emailId = emailTextField.text ?? ""
        let phoneNumber = phoneNumberTextField.text ?? ""
        
        UIView.animate(withDuration: 0.3) {
            
            if self.otpView.isHidden{
              
                if !self.isValidEmail(emailId){
                    
                    self.errorAlert(title: "Property Finder", message: "Enter a valid email address")
                    
                }else if !self.isValidPhoneNumber(phoneNumber){
                    
                    self.errorAlert(title: "Property Finder", message: "Mobile number should be 10 digits long")
                    
                }else{
                    self.nameTextField.isEnabled = false
                    self.emailTextField.isEnabled = true
                    self.isEmailEditingAllowed = false
                    self.emailTextField.resignFirstResponder()
                    self.phoneNumberTextField.isEnabled = false
                    self.changeBUtton.isHidden = false
                    self.loginStackView.isHidden = true
                   
                    self.otpView.isHidden = false
                    self.otpViewHeight.constant = 210
                    self.agreeStackView.isHidden = true
                    self.createAccountButton.setTitle("Verify & Create Account", for: .normal)
                    
                    self.starResendTimer()
                }
                   
            }else{
              
                self.isValidOTP()

            }
            self.view.layoutIfNeeded()
        }
    
    }
    
    @IBAction func loginButtonTapped(_ sender: UIButton) {
        
        guard let loginVC = storyboard?.instantiateViewController(withIdentifier: "LoginViewController") as? LoginViewController else{
            return
        }
        loginVC.modalPresentationStyle = .fullScreen
        present(loginVC, animated: true)
    }
}
extension CreateAccountViewController : UITextFieldDelegate{
    
    func textFieldShouldBeginEditing(_ textField: UITextField) -> Bool {
        
        if textField == emailTextField {
            return isEmailEditingAllowed
        }
        
        return true
    }
    
    func textField( _ textField: UITextField, shouldChangeCharactersIn range: NSRange,replacementString string: String ) -> Bool {
        
        // MARK: - Mobile Number Validation
        
        if textField == phoneNumberTextField{
            
            // Allow backspace
            if string.isEmpty {
                return true
            }

            // Allow only numbers
            let allowedCharacters = CharacterSet.decimalDigits

            if string.rangeOfCharacter(
                from: allowedCharacters.inverted
            ) != nil {
                return false
            }

            // Check maximum 10 digits
            guard let currentText = textField.text,
                  let stringRange = Range(range, in: currentText) else {
                return false
            }

            let updatedText = currentText.replacingCharacters(
                in: stringRange,
                with: string
            )

            return updatedText.count <= 10
        }

        
        // MARK: - OTP Validation
        
        guard let currentIndex = otpTextFields.firstIndex(of: textField) else {
            return true
        }

        // MARK: - Move to Previous TextField

        if string.isEmpty {
            
            if let currentText = textField.text, !currentText.isEmpty {

                textField.text = ""
               
                // Move to previous field and delete its digit
                if currentIndex > 0 {
                otpTextFields[currentIndex - 1].becomeFirstResponder()
            }
        }else if currentIndex > 0 {
            
            let previousTextField = otpTextFields[currentIndex - 1]
                    previousTextField.text = ""
                    previousTextField.becomeFirstResponder()
            }

                  return false
        }


        // MARK: - Allow Only Numbers

        let filteredString = string.filter { $0.isNumber }

        guard !filteredString.isEmpty else {
            return false
        }

        // MARK: - Handle OTP

        let digits = Array(filteredString)

        for (offset, digit) in digits.enumerated() {

            let index = currentIndex + offset

            guard index < otpTextFields.count else {
                break
            }

            otpTextFields[index].text = String(digit)
        }

        // MARK: - Move to Next TextField

        let nextIndex = currentIndex + digits.count

        if nextIndex < otpTextFields.count {

            otpTextFields[nextIndex].becomeFirstResponder()

        } else {

            otpTextFields.last?.resignFirstResponder()
        }
        
        return false
    }
}
