/**
* Automatically extracts metadata from a selected PDF file
* and populates the corresponding form fields.
*/
document.addEventListener('DOMContentLoaded', function() {
	const fileInput = document.getElementById('pdffile');
	const filename = document.getElementById('selected-filename');
	const form = document.getElementById('pdf-form');
	const submitButton = document.getElementById('submit-button');
	const processingMessage = document.getElementById('processing-message');

	const currentFields = {
		title: document.querySelector('[name="title_current"]'),
		author: document.querySelector('[name="author_current"]'),
		subject: document.querySelector('[name="subject_current"]'),
		keywords: document.querySelector('[name="keywords_current"]'),
		creator: document.querySelector('[name="creator_current"]'),
		producer: document.querySelector('[name="producer_current"]')
	};

	const newFields = {
		title: document.querySelector('[name="title_new"]'),
		author: document.querySelector('[name="author_new"]'),
		subject: document.querySelector('[name="subject_new"]'),
		keywords: document.querySelector('[name="keywords_new"]'),
		creator: document.querySelector('[name="creator_new"]'),
		producer: document.querySelector('[name="producer_new"]')
	};

	const initialPlaceholder = 'Wird automatisch ermittelt';
	const loadingText = 'Metadaten werden ausgelesen...';
	const emptyText = 'Kein Wert vorhanden';

	fileInput.addEventListener('change', async function() {
		const file = this.files[0];

		submitButton.disabled = true;

		filename.textContent = file ? file.name : 'keine Datei ausgewählt';

		Object.values(newFields).forEach(field => {
			field.value = '';
		});

		Object.values(currentFields).forEach(field => {
			field.value = '';
			field.placeholder = file ? loadingText : initialPlaceholder;
		});

		const formData = new FormData();
		formData.append('file', file);

		try {
			const response = await fetch('/lzv-api/validate/pdfbox', {
				method: 'POST',
				headers: {
					'Accept': 'application/json'
				},
				body: formData
			});

			if (!response.ok) {
				throw new Error(`HTTP-Fehler: ${response.status}`);
			}

			const result = await response.json();
			const info = result.pdfInfo || {};

			Object.keys(currentFields).forEach(key => {
				const value = info[key];

				if (typeof value === 'string' && value.trim() !== '') {
					currentFields[key].value = value;
					currentFields[key].placeholder = '';
				} else {
					currentFields[key].value = '';
					currentFields[key].placeholder = emptyText;
				}
			});

		} catch (error) {
			console.error('Fehler beim Auslesen der PDF-Metadaten:', error);
			alert('Fehler beim Auslesen: ' + error.message);
		} finally {
			submitButton.disabled = false;
		}
	});

	form.addEventListener('submit', function(event) {

		if (!fileInput.files.length) {
			return;
		}
		submitButton.disabled = true;
		submitButton.textContent = 'Verarbeitung läuft ...';
		processingMessage.hidden = false;

	});
});