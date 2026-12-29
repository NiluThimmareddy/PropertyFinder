//
//  LoginViewController.swift
//  PropertyFinder
//
//  Created by ToqSoft on 27/11/26.
//

import UIKit

class LoginViewController: UIViewController {
    
    @IBOutlet weak var logoImage: UIImageView!
    @IBOutlet weak var backView: UIView!
    @IBOutlet weak var invalidEmailErrorView: UIView!
    @IBOutlet weak var invalidEmailErrorViewHeight: NSLayoutConstraint!
    @IBOutlet weak var invalidErrorLabel: UILabel!
    @IBOutlet weak var loginEmailTextField: UITextField!
    @IBOutlet weak var otpView: UIView!
    @IBOutlet weak var otpViewHeight: NSLayoutConstraint!
    @IBOutlet weak var otpViewTop: NSLayoutConstraint!
    @IBOutlet weak var otpStackView: UIStackView!
    @IBOutlet weak var otpTextField1: UITextField!
    @IBOutlet weak var otpTextField2: UITextField!
    @IBOutlet weak var otpTextField3: UITextField!
    @IBOutlet weak var otpTextField4: UITextField!
    @IBOutlet weak var otpTextField5: UITextField!
    @IBOutlet weak var otpTextField6: UITextField!
    @IBOutlet weak var resendButton: UIButton!
    @IBOutlet weak var resendTimerLabel: UILabel!
    @IBOutlet weak var invalidOtpView: UIView!
    @IBOutlet weak var invalidOtpViewTop: NSLayoutConstraint!
    @IBOutlet weak var invalidOtpViewHeight: NSLayoutConstraint!
    @IBOutlet weak var createAccountStackView: UIStackView!
    @IBOutlet weak var loginButton: UIButton!
    @IBOutlet weak var createNewAccountButton: UIButton!
    
    
    var otpTextFields : [UITextField] = []
    var timer : Timer?
    var remainingSeconds = 60
    let validOTPNumber = "123456"
    
    let clearButton = UIButton(type: .system)
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        logoImage.image = UIImage(named: "ic_logo")?.withRenderingMode(.alwaysTemplate)
        
        loginButton.setTitle("Get OTP", for: .normal)
        
        clearButton.isHidden = true
        
        invalidEmailErrorView.isHidden = true
        invalidEmailErrorViewHeight.constant = 0
    
        otpView.isHidden = true
        otpViewHeight.constant = 0
        otpViewTop.constant = 0
        
        invalidOtpView.isHidden = true
        createAccountStackView.isHidden = false
        
        setupEmailTextField()
        setupOTPFields()
        
       
    }

    func setupEmailTextField() {
        
        let imageView = UIImageView()
        imageView.image = UIImage(systemName: "envelope")
        imageView.tintColor = .systemGray
        imageView.contentMode = .scaleAspectFit

        let imageContainerView = UIView(frame: CGRect(x: 0, y: 0, width: 40, height: 50))
        imageView.frame = CGRect(x: 15, y: 0, width: 20, height: 50)
        imageContainerView.clipsToBounds = true
        
        let buttonContainerView = UIView(frame: CGRect(x: 0, y: 0, width: 45, height: 50))

        clearButton.frame = CGRect(x: 0, y: 0, width: 40, height: 50)
        clearButton.setImage(UIImage(systemName: "xmark.circle.fill"),for: .normal)
        clearButton.tintColor = .darkGray

        clearButton.addTarget(self,action: #selector(closeButtonTapped),for: .touchUpInside )
        
        imageContainerView.addSubview(imageView)
        buttonContainerView.addSubview(clearButton)

        loginEmailTextField.leftView = imageContainerView
        loginEmailTextField.leftViewMode = .always
        loginEmailTextField.clipsToBounds = true
        
        loginEmailTextField.rightView = buttonContainerView
        loginEmailTextField.rightViewMode = .always
        
    }
    
    @objc func closeButtonTapped(){
        
        loginEmailTextField.text = ""
        invalidEmailErrorView.isHidden = true
        invalidEmailErrorViewHeight.constant = 0
        
    }
    
    func setupOTPFields(){
        
        otpTextFields = [
            otpTextField1,
            otpTextField2,
            otpTextField3,
            otpTextField4,
            otpTextField5,
            otpTextField6
        ]
        
        for textField in otpTextFields {
            textField.delegate = self
            textField.keyboardType = .numberPad
            textField.textAlignment = .center
            textField.textContentType = .oneTimeCode
            textField.autocorrectionType = .no
            textField.spellCheckingType = .no
            textField.clipsToBounds = true
        }
        
        //otpTextField1.becomeFirstResponder()
    }
    
    func isValidOTP(){
        
        let enteredOTP = otpTextFields.compactMap{$0.text}.joined()
        
        if otpTextFields.contains(where: { $0.text?.isEmpty == true }){
            
            errorAlert(title: "Property Finder", message: "Please fill all OTP fields")
    
        }
        
        if enteredOTP == validOTPNumber{

            invalidOtpView.isHidden = true
            invalidOtpViewHeight.constant = 0
            invalidOtpViewTop.constant = -32

            for textfield in otpTextFields{
                textfield.layer.borderColor = UIColor(hex: "64748B").cgColor
                textfield.layer.borderWidth = 1
            }
            
            navigateToHomeScreen()
            
        }else{
            
          
            
            invalidOtpView.isHidden = false
            invalidOtpViewHeight.constant = 60
            invalidOtpViewTop.constant = 20
           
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
            animation.isAdditive = true
            textField.layer.add(animation, forKey: "shake")
        }
    }
    
    func starResendTimer(){
        
        timer?.invalidate()

               remainingSeconds = 60
               resendButton.isEnabled = false

               updateTimerLabel()

               timer = Timer.scheduledTimer(
                   timeInterval: 1.0,
                   target: self,
                   selector: #selector(timerCountDown),
                   userInfo: nil,
                   repeats: true)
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
    
    func setupVerifyButton() {

            loginButton.isEnabled = false
            loginButton.alpha = 0.5
       }

    func updateVerifyButton() {

           let otp = otpTextFields.compactMap { $0.text }.joined()

           let isComplete = otp.count == 6 && otpTextFields.allSatisfy {$0.text?.isEmpty == false }

           loginButton.isEnabled = isComplete
           loginButton.alpha = isComplete ? 1.0 : 0.5
       }
    
    func navigateToHomeScreen() {
        
        guard let homeVC = UIStoryboard(name: "CustomTabBar",bundle: nil).instantiateViewController(withIdentifier: "CustomTabBarController") as? CustomTabBarController else {
                return
        }
    
        homeVC.modalPresentationStyle = .fullScreen
    
        present(homeVC, animated: true)
}
    
    func errorAlert(title : String, message : String){
        let alertController = UIAlertController(title: title, message: message, preferredStyle: .alert)
        alertController.addAction(UIAlertAction(title: "Ok", style: .default))
        alertController.addAction(UIAlertAction(title: "Cancel", style: .cancel))
        present(alertController, animated: true)
    }
    
    @IBAction func resentButtonTapped(_ sender: UIButton) {
        
        invalidOtpView.isHidden = true
        invalidOtpViewTop.constant = -32
        clearOTPFields()
        otpTextField1.becomeFirstResponder()
        starResendTimer()
        
        for textfield in otpTextFields{
            textfield.layer.borderColor = UIColor(hex: "64748B").cgColor
            textfield.layer.borderWidth = 1
        }

        print("OTP Resent")
    }
    
    
    
    @IBAction func loginButtonTapped(_ sender: UIButton) {
        
        let enteredEmailId = loginEmailTextField.text ?? ""
        
        let savedEmail = UserDefaults.standard.string(forKey: "userEmailId")
        
        UIView.animate(withDuration: 0.3) {
            
            if self.otpView.isHidden{
                
                if enteredEmailId.isEmpty{
                    self.loginEmailTextField.layer.borderColor = UIColor.red.cgColor
                    self.loginEmailTextField.borderWidth = 1.0
                    self.clearButton.isHidden = false
                    self.clearButton.tintColor = UIColor(hex: "#BA1A1A")
                    
                }else if !(savedEmail == enteredEmailId){
                    self.clearButton.isHidden = false
                    self.clearButton.tintColor = UIColor(hex: "#BA1A1A")
                    self.loginEmailTextField.layer.borderColor = UIColor.red.cgColor
                    self.loginEmailTextField.borderWidth = 1.0
                    self.invalidEmailErrorView.isHidden = false
                    self.invalidEmailErrorViewHeight.constant = 90
                    self.otpView.isHidden = true
                    self.otpViewHeight.constant = 0
                    self.otpViewTop.constant = 0
                    
                }else{
                    self.loginEmailTextField.layer.borderColor = UIColor(hex: "64748B").cgColor
                    self.loginEmailTextField.borderWidth = 1.0
                    self.loginEmailTextField.becomeFirstResponder()
                    self.otpView.isHidden = false
                    self.clearButton.isHidden = true
                    self.invalidEmailErrorView.isHidden = true
                    self.invalidEmailErrorViewHeight.constant = 0
                    self.loginButton.setTitle("Verify & Login", for: .normal)
                    self.otpViewHeight.constant = 210
                    self.otpViewTop.constant = 45
                    self.invalidOtpViewTop.constant = -32
                    self.createAccountStackView.isHidden = true
                    
                    self.starResendTimer()
                }
                
            }else{
                self.isValidOTP()
            }
            self.view.layoutIfNeeded()
        }
    }
    

    @IBAction func createNewAccountButtonTapped(_ sender: UIButton) {
        
        guard let newAccountVC = storyboard?.instantiateViewController(withIdentifier: "CreateAccountViewController")
                as? CreateAccountViewController else{
            return
        }
        newAccountVC.modalPresentationStyle = .fullScreen
        present(newAccountVC, animated: true)
    }
    
}
extension LoginViewController: UITextFieldDelegate {

    func textField(_ textField: UITextField,
                   shouldChangeCharactersIn range: NSRange,
                   replacementString string: String) -> Bool {

        guard let currentIndex = otpTextFields.firstIndex(of: textField) else {
            return false
        }

        // MARK: - Move to Previous TextField
        if string.isEmpty {
            
            if let currentText = textField.text, !currentText.isEmpty {

                textField.text = ""
               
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
        
        //updateVerifyButton()
        return false
    }
}
