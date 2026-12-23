<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="fn" uri="jakarta.tags.functions"%>


<%=de.nrw.hbz.lzv.services.template.HtmlTemplate.getHtmlHead("PDF/A-Erzeugung (pdfaPilot) — ValiFY")%>

<header>
	<h1 class="documentFirstHeading">PDF/A-Erzeugung mit pdfaPilot</h1>
	<div class="documentDescription description">
		PDF-Datei auswählen, die in eine PDF/A-Datei umgewandelt werden soll.<br>
		Anschließend den gewünschten PDF/A-Standard mit Konformitätsstufe
		wählen.
	</div>
	<br>
	<div class="documentDescription description">
		Weitergehende Informationen zu den jeweiligen Merkmalen der
		unterschiedlichen PDF/A-Standards sind auf der <a
			data-linktype="internal" href="/lzv-jsp/" title="Startseite">Startseite</a>
		zu finden.
	</div>
</header>
<div class="pdfapilot-form validation">
	<form id="pdf-form" action="/lzv-api/convert/pdfapilot" method="post"
		enctype="multipart/form-data">
		<div class="pdf-upload-row">
			<%=de.nrw.hbz.lzv.services.template.HtmlTemplate.getPdfUploadSection()%>
		</div>
		<div class="flavour-section">
			<label for="flavour">Standard und Konformitätsstufe:</label> <select
				name="flavour" id="flavour" required>
				<option value="" disabled selected hidden>Bitte
					auswählen...</option>
				<option value="1a">1a</option>
				<option value="1b">1b</option>
				<option value="2a">2a</option>
				<option value="2u">2u</option>
				<option value="2b">2b</option>
				<option value="3a">3a</option>
				<option value="3u">3u</option>
				<option value="3b">3b</option>
				<option value="auto">Automatisch (erster erfolgreicher)</option>
			</select>
			<button type="submit" class="submit-button" id="submit-button">abschicken</button>
		</div>
		<div id="processing-message" class="processing-message" hidden>
			<p>
				<i class="fa-solid fa-spinner fa-spin"></i>PDF-Datei wird
				konvertiert. Bitte warten ...
			</p>
		</div>
	</form>
</div>

<script
	src="${fn:escapeXml(pageContext.request.contextPath)}/js/PdfProcessing.js"></script>

<%=de.nrw.hbz.lzv.services.template.HtmlTemplate.getHtmlFoot()%>
