//
//  toast.swift
//  FantasyParaguay
//
//  Created by Sebas on 2023-04-16.
//
import UIKit

class ToastView: UIView {

    let label = UILabel()

    init(frame: CGRect, message: String) {
        super.init(frame: frame)

        label.text = message
        label.textAlignment = .center
        label.font = UIFont.systemFont(ofSize: 14)
        label.textColor = UIColor.white
        label.backgroundColor = UIColor(white: 0, alpha: 0.7)
        label.clipsToBounds = true
        label.layer.cornerRadius = 10
        addSubview(label)
    }

    required init?(coder aDecoder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    func show() {
        alpha = 0
        UIView.animate(withDuration: 0.3, delay: 0, options: .curveEaseOut, animations: {
            self.alpha = 1
        }, completion: { (completed) in
            UIView.animate(withDuration: 0.3, delay: 2, options: .curveEaseOut, animations: {
                self.alpha = 0
            }, completion: { (completed) in
                self.removeFromSuperview()
            })
        })
    }
}
