//
//  SPXLoaderButton.swift
//  SPXLoaderButton
//
//  A UIButton subclass that shows an activity indicator while loading.
//

import UIKit

/// A UIButton subclass that displays a spinner overlay when in loading state.
/// Set `isLoading = true` to show the spinner and disable the button,
/// and `isLoading = false` to restore the button to its normal state.
open class SPXLoaderButton: UIButton {

    // MARK: - Properties

    /// The activity indicator displayed during loading.
    public var spinner = UIActivityIndicatorView()

    /// Controls the loading state of the button.
    /// Setting this to `true` shows the spinner and disables user interaction.
    /// Setting it to `false` hides the spinner and re-enables the button.
    public var isLoading = false {
        didSet {
            updateView()
        }
    }

    /// Color of the spinner. Defaults to `.white`.
    public var spinnerColor: UIColor = .white {
        didSet {
            spinner.color = spinnerColor
        }
    }

    /// Style of the spinner. Defaults to `.medium`.
    public var spinnerStyle: UIActivityIndicatorView.Style = .medium {
        didSet {
            spinner.style = spinnerStyle
        }
    }

    // MARK: - Initializers

    override public init(frame: CGRect) {
        super.init(frame: frame)
        setupView()
    }

    required public init?(coder: NSCoder) {
        super.init(coder: coder)
        setupView()
    }

    // MARK: - Setup

    /// Configures the spinner and adds it as a subview centered in the button.
    open func setupView() {
        spinner.hidesWhenStopped = true
        spinner.color = spinnerColor
        spinner.style = spinnerStyle

        addSubview(spinner)
        spinner.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            spinner.centerXAnchor.constraint(equalTo: self.centerXAnchor),
            spinner.centerYAnchor.constraint(equalTo: self.centerYAnchor)
        ])
    }

    // MARK: - State Update

    /// Updates the button's visual state based on `isLoading`.
    open func updateView() {
        if isLoading {
            spinner.startAnimating()
            titleLabel?.alpha = 0
            imageView?.alpha = 0
            isEnabled = false
        } else {
            spinner.stopAnimating()
            titleLabel?.alpha = 1
            imageView?.alpha = 1
            isEnabled = true
        }
    }
}
