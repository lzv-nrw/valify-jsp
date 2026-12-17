<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>

<%=de.nrw.hbz.lzv.services.template.HtmlTemplate.getHtmlHead("PDF-Analyse (PDFbox) — ValiFY")%>

<header>
	<h1 class="documentFirstHeading">Analyse von PDF-Dateien mit
		PDFbox</h1>
	<div class="documentDescription description">PDF-Datei auswählen,
		deren Version und vorhandene Metadaten ausgelesen werden sollen.</div>
</header>

<div class="pdfbox-form version">
	<form id="pdf-form" action="/lzv-api/validate/pdfbox" method="post"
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
