document.addEventListener('DOMContentLoaded', function() {

	const fileInput = document.getElementById('pdffile');
	const filename = document.getElementById('selected-filename');
	const form = document.getElementById('pdf-form');
	const submitButton = document.getElementById('submit-button');
	const processingMessage = document.getElementById('processing-message');

	if (!fileInput || !filename || !form || !submitButton || !processingMessage) {
		console.error('PDFBox: Benötigte HTML-Elemente wurden nicht gefunden.');
		return;
	}

	fileInput.addEventListener('change', function() {
		filename.textContent = this.files.length
			? this.files[0].name
			: 'Keine Datei ausgewählt';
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
