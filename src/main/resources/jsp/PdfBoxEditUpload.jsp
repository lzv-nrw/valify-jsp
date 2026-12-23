<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="fn" uri="jakarta.tags.functions"%>


<%=de.nrw.hbz.lzv.services.template.HtmlTemplate.getHtmlHead("PDF-Metadatenänderung (PDFbox) — ValiFY")%>

<header>
	<h1 class="documentFirstHeading">PDF-Metadatenänderung mit PDFbox</h1>
	<div class="documentDescription description">
		Die Werte sechs unterschiedlicher Metadaten einer PDF-Datei können
		hier bearbeitet werden.<br>Sofern das entsprechende Metadatenfeld
		noch keinen Wert enthält, kann eine Angabe hinzugefügt werden.
	</div>
</header>

<div class="pdfbox-form version">
	<form id="pdf-form" action="/lzv-api/editmd/pdfbox" method="post"
		enctype="multipart/form-data">
		<div class="pdf-upload-row">
			<%=de.nrw.hbz.lzv.services.template.HtmlTemplate.getPdfUploadSection()%>
		</div>
		<div class="metadata-list">

			<fieldset class="metadata-card">
				<legend>Titel</legend>

				<div class="metadata-field">
					<label for="title-current">Aktueller Wert</label> <input
						type="text" id="title-current" name="title_current"
						placeholder="Wird automatisch ermittelt" readonly>
				</div>

				<div class="metadata-field">
					<label for="title-new">Neuer Wert</label> <input type="text"
						id="title-new" name="title_new">
				</div>
			</fieldset>

			<fieldset class="metadata-card">
				<legend>Autor</legend>

				<div class="metadata-field">
					<label for="author-current">Aktueller Wert</label> <input
						type="text" id="author-current" name="author_current"
						placeholder="Wird automatisch ermittelt" readonly>
				</div>

				<div class="metadata-field">
					<label for="author-new">Neuer Wert</label> <input type="text"
						id="author-new" name="author_new">
				</div>
			</fieldset>

			<fieldset class="metadata-card">
				<legend>Betreff</legend>

				<div class="metadata-field">
					<label for="subject-current">Aktueller Wert</label> <input
						type="text" id="subject-current" name="subject_current"
						placeholder="Wird automatisch ermittelt" readonly>
				</div>

				<div class="metadata-field">
					<label for="subject-new">Neuer Wert</label> <input type="text"
						id="subject-new" name="subject_new">
				</div>
			</fieldset>

			<fieldset class="metadata-card">
				<legend>Schlagwörter</legend>

				<div class="metadata-field">
					<label for="keywords-current">Aktueller Wert</label> <input
						type="text" id="keywords-current" name="keywords_current"
						placeholder="Wird automatisch ermittelt" readonly>
				</div>

				<div class="metadata-field">
					<label for="keywords-new">Neuer Wert</label> <input type="text"
						id="keywords-new" name="keywords_new">
				</div>
			</fieldset>

			<fieldset class="metadata-card">
				<legend>PDF erstellt mit</legend>

				<div class="metadata-field">
					<label for="creator-current">Aktueller Wert</label> <input
						type="text" id="creator-current" name="creator_current"
						placeholder="Wird automatisch ermittelt" readonly>
				</div>

				<div class="metadata-field">
					<label for="creator-new">Neuer Wert</label> <input type="text"
						id="creator-new" name="creator_new">
				</div>
			</fieldset>

			<fieldset class="metadata-card">
				<legend>PDF erzeugt mit</legend>

				<div class="metadata-field">
					<label for="producer-current">Aktueller Wert</label> <input
						type="text" id="producer-current" name="producer_current"
						placeholder="Wird automatisch ermittelt" readonly>
				</div>

				<div class="metadata-field">
					<label for="producer-new">Neuer Wert</label> <input type="text"
						id="producer-new" name="producer_new">
				</div>
			</fieldset>

		</div>

		<button type="submit" class="submit-button" id="submit-button">abschicken</button>
		<div id="processing-message" class="processing-message" hidden>
			<p>
				<i class="fa-solid fa-spinner fa-spin"></i>PDF-Datei wird
				bearbeitet. Bitte warten ...
			</p>
		</div>
	</form>
</div>

<script
	src="${fn:escapeXml(pageContext.request.contextPath)}/js/PdfBoxMetadata.js"></script>

<%=de.nrw.hbz.lzv.services.template.HtmlTemplate.getHtmlFoot()%>
