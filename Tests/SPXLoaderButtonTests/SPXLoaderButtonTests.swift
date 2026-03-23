import XCTest
@testable import SPXLoaderButton

final class SPXLoaderButtonTests: XCTestCase {

    var button: SPXLoaderButton!

    override func setUp() {
        super.setUp()
        button = SPXLoaderButton(frame: CGRect(x: 0, y: 0, width: 200, height: 50))
    }

    override func tearDown() {
        button = nil
        super.tearDown()
    }

    func testInitialState() {
        XCTAssertFalse(button.isLoading, "Button should not be loading initially")
        XCTAssertTrue(button.isEnabled, "Button should be enabled initially")
        XCTAssertEqual(button.titleLabel?.alpha, 1.0, "Title should be visible initially")
    }

    func testLoadingStateTrue() {
        button.isLoading = true

        XCTAssertTrue(button.spinner.isAnimating, "Spinner should be animating")
        XCTAssertFalse(button.isEnabled, "Button should be disabled while loading")
        XCTAssertEqual(button.titleLabel?.alpha, 0, "Title should be hidden while loading")
        XCTAssertEqual(button.imageView?.alpha, 0, "Image should be hidden while loading")
    }

    func testLoadingStateFalse() {
        button.isLoading = true
        button.isLoading = false

        XCTAssertFalse(button.spinner.isAnimating, "Spinner should stop animating")
        XCTAssertTrue(button.isEnabled, "Button should be re-enabled")
        XCTAssertEqual(button.titleLabel?.alpha, 1, "Title should be visible again")
        XCTAssertEqual(button.imageView?.alpha, 1, "Image should be visible again")
    }

    func testSpinnerColor() {
        button.spinnerColor = .red
        XCTAssertEqual(button.spinner.color, .red, "Spinner color should update")
    }

    func testSpinnerStyle() {
        button.spinnerStyle = .large
        XCTAssertEqual(button.spinner.style, .large, "Spinner style should update")
    }

    func testSpinnerIsSubview() {
        XCTAssertTrue(button.subviews.contains(button.spinner), "Spinner should be a subview of the button")
    }
}
