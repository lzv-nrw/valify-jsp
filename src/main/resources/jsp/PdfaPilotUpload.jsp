<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>

<%=de.nrw.hbz.lzv.services.template.HtmlTemplate.getHtmlHead("PDF-Analyse und -Validierung (pdfaPilot) — ValiFY")%>

<header>
	<h1 class="documentFirstHeading">Analyse und Validierung von
		PDF-Dateien mit pdfaPilot</h1>
	<div class="documentDescription description">PDF-Datei auswählen,
		deren Version und vorhandene Metadaten ausgelesen sowie deren
		PDF/A-Standard und Konformitätsstufe ermittelt werden soll.</div>
</header>

<div class="pdfapilot-form version">
	<form id="pdf-form" action="/lzv-api/validate/pdfapilot" method="post"
		enctype="multipart/form-data">
		<div style="display: flex;">
			<%=de.nrw.hbz.lzv.services.template.HtmlTemplate.getPdfUploadSection()%>
			<button type="submit" class="submit-button" id="submit-button">abschicken</button>
		</div>
		<div id="processing-message" class="processing-message" hidden>
			<p>
				<i class="fa-solid fa-spinner fa-spin"></i>PDF-Datei wird
				analysiert. Bitte warten ...
			</p>
		</div>
	</form>
</div>

<script
	src="${fn:escapeXml(pageContext.request.contextPath)}/js/PdfProcessing.js"></script>

<%=de.nrw.hbz.lzv.services.template.HtmlTemplate.getHtmlFoot()%>
