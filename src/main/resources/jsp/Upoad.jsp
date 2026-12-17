<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%=de.nrw.hbz.lzv.services.template.HtmlTemplate.getHtmlHead("ValiFY") %>

	<h1>Datei Upload</h1>
		<div styleclass="pdfapilot-form validation">
			<form action="/lzv-api/loadfile" method="post" enctype="multipart/form-data">
        		<label for="file"><h3>PDF wählen</h3></label><br/>
				<input styleclass="file-upload" type="file" id="file" name="file" />				
				<input type="submit" value="Abschicken"></input>
			</form>
		</div>

<%=de.nrw.hbz.lzv.services.template.HtmlTemplate.getHtmlFoot() %>
 