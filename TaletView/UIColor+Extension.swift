//
//  UIColor+Extension.swift
//  TaletView
//
//  Created by 김승희 on 11/3/25.
//

import UIKit


extension UIColor {
    
    /// HexCode로 UIColor 생성
    /// - Parameter hex: "#FF5733" 또는 "FF5733" 형식의 hex 코드
    /// - Parameter alpha: 투명도 (0.0 ~ 1.0)
    convenience init(hex: String, alpha: CGFloat = 1.0) {
        var hexFormatted = hex.trimmingCharacters(in: CharacterSet.whitespacesAndNewlines)
        hexFormatted = hexFormatted.replacingOccurrences(of: "#", with: "")
        
        var rgbValue: UInt64 = 0
        Scanner(string: hexFormatted).scanHexInt64(&rgbValue)
        
        let red = CGFloat((rgbValue & 0xFF0000) >> 16) / 255.0
        let green = CGFloat((rgbValue & 0x00FF00) >> 8) / 255.0
        let blue = CGFloat(rgbValue & 0x0000FF) / 255.0
        
        self.init(red: red, green: green, blue: blue, alpha: alpha)
    }
    
    /// 간편한 hex 생성
    static func hex(_ hexString: String, alpha: CGFloat = 1.0) -> UIColor {
        return UIColor(hex: hexString, alpha: alpha)
    }
}
