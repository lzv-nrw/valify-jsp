
document.addEventListener("DOMContentLoaded", function() {

	const navigation = document.querySelector(".navigation");
	const dropdowns = document.querySelectorAll(".navigation .dropdown");
	const burgerButton = document.querySelector(".burger-menu");

	if (!navigation || !burgerButton) {
		return;
	}

	const mobileView = window.matchMedia("(max-width: 768px)");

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

	// Open and close burger menu
	function toggleBurgerMenu(open) {

		navigation.hidden = !open;
		burgerButton.setAttribute("aria-expanded", String(open));
		burgerButton.setAttribute("aria-label", open ? "Menü schließen" : "Menü öffnen");

		const icon = burgerButton.querySelector("i");

		if (icon) {
			icon.classList.toggle("fa-bars", !open);
			icon.classList.toggle("fa-xmark", open);
		}
		if (!open) {
			closeAllDropdowns();
		}
	}

	// Layout depends on the available width
	function updateNavigation() {

		const isMobile = mobileView.matches;

		navigation.hidden = isMobile;
		burgerButton.hidden = !isMobile;

		burgerButton.setAttribute("aria-expanded", "false");
		burgerButton.setAttribute("aria-label", "Menü öffnen");

		closeAllDropdowns();
	}

	// Burger button
	burgerButton.addEventListener("click", function() {
		const isOpen = burgerButton.getAttribute("aria-expanded") === "true";
		toggleBurgerMenu(!isOpen);
	});

	// Dropdown menu
	dropdowns.forEach(function(dropdown) {

		const button = dropdown.querySelector(".menu-trigger");

		// Set accessibility attribute for the dropdown button
		button.setAttribute("aria-expanded", "false");

		// Handle mouse interaction
		button.addEventListener("click", function() {

			if (!mobileView.matches) {
				return;
			}

			const isOpen = dropdown.classList.contains("open");

			closeAllDropdowns();

			if (!isOpen) {
				dropdown.classList.add("open");
				button.setAttribute("aria-expanded", "true");
			}

		});

		dropdown.addEventListener("mouseenter", function() {

			if (mobileView.matches) {
				return;
			}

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

		if (event.key === "Escape") {
			if (mobileView.matches &&
				burgerButton.getAttribute("aria-expanded") === "true") {
				toggleBurgerMenu(false);
				burgerButton.focus();
			} else {
				closeAllDropdowns();

			}
		}
	});

	// Mouse movement indicates that the user is navigating with the mouse
	document.addEventListener("mousemove", function() {
		keyboardNavigation = false;
	});

	// Close all dropdown menus when the mouse leaves the navigation area
	if (navigation) {
		navigation.addEventListener("mouseleave", function() {
			if (!mobileView.matches) {
				closeAllDropdowns();
			}
		});
	}

	// Close all dropdown menus when focus moves outside the navigation area
	document.addEventListener("focusin", function(event) {
		if (!event.target.closest(".navigation") && !event.target.closest(".burger-menu")) {
			closeAllDropdowns();
		}
	});

	// Close burger menu after selecting a link
	navigation.querySelectorAll(".submenu a").forEach(function(link) {

		link.addEventListener("click", function() {
			if (mobileView.matches) {
				toggleBurgerMenu(false);
			}
		});
	});

	// Update navigation when the window size changes
	mobileView.addEventListener("change", updateNavigation);

	// Initialization
	updateNavigation();

});
