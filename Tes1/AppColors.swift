//
//  AppColors.swift
//  Tes1
//
//  Created by Abhishek on 11/02/26.
//

import UIKit

enum AppColors {

    static let screenBackground = UIColor { trait in
        trait.userInterfaceStyle == .dark
            ? UIColor.black
            : UIColor.white
    }

    static let cardBackground = UIColor { trait in
        trait.userInterfaceStyle == .dark
            ? UIColor(red: 0.12, green: 0.12, blue: 0.14, alpha: 1)
            : UIColor(red: 0.96, green: 0.97, blue: 0.98, alpha: 1)
    }

    static let rowBackground = UIColor { trait in
        trait.userInterfaceStyle == .dark
            ? UIColor(red: 0.16, green: 0.16, blue: 0.18, alpha: 1)
            : UIColor(red: 0.96, green: 0.97, blue: 0.98, alpha: 1)
    }

    static let border = UIColor { trait in
        trait.userInterfaceStyle == .dark
            ? UIColor.systemGray4
            : UIColor.systemGray5
    }
}
