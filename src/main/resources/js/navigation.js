
document.addEventListener("DOMContentLoaded", function() {

	const navigation = document.querySelector(".navigation");
	const dropdowns = document.querySelectorAll(".navigation .dropdown");

	// Tracks whether the user is currently navigating with the keyboard
	let keyboardNavigation = false;

	function closeAllDropdowns(except = null) {

		dropdowns.forEach(function(dropdown) {

			if (dropdown !== except) {
				// Remove the open class to hide the dropdown
				dropdown.classList.remove("open");

				const button = dropdown.querySelector(".menu-trigger");

				// Update the accessibility state of the menu button
				if (button) {
					button.setAttribute("aria-expanded", "false");
				}
			}
		});
	}

	dropdowns.forEach(function(dropdown) {

		const button = dropdown.querySelector(".menu-trigger");

		// Set accessibility attribute for the dropdown button
		button.setAttribute("aria-expanded", "false");

		// Handle mouse interaction
		dropdown.addEventListener("mouseenter", function() {

			// Switch to mouse navigation mode
			keyboardNavigation = false;
			closeAllDropdowns(dropdown);

			dropdown.classList.add("open");
			button.setAttribute("aria-expanded", "true");

		});

		// Handle keyboard interaction when the button receives focus
		button.addEventListener("focus", function() {

			// Only open the dropdown when keyboard navigation is active
			if (!keyboardNavigation) {
				return;
			}

			closeAllDropdowns(dropdown);

			dropdown.classList.add("open");
			button.setAttribute("aria-expanded", "true");

		});

	});

	// Detect keyboard navigation based on key presses
	document.addEventListener("keydown", function(event) {
		if (event.key === "Tab" ||
			event.key.startsWith("Arrow")) {
			keyboardNavigation = true;
		}
	});

	// Mouse movement indicates that the user is navigating with the mouse
	document.addEventListener("mousemove", function() {
		keyboardNavigation = false;
	});

	// Close all dropdown menus when the mouse leaves the navigation area
	if (navigation) {
		navigation.addEventListener("mouseleave", function() {
			closeAllDropdowns();
		});
	}

	// Close all dropdown menus when focus moves outside the navigation area
	document.addEventListener("focusin", function(event) {
		if (!event.target.closest(".navigation")) {
			closeAllDropdowns();
		}
	});

});
