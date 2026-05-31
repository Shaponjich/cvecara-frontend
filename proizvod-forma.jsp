<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="cvecara.model.Kategorija" %>
<%@ page import="cvecara.model.Proizvod" %>
<%@ page import="cvecara.model.Korisnik" %>
<%
    Korisnik ulogovani = (Korisnik) session.getAttribute("ulogovaniKorisnik");
    if (ulogovani == null || "Kupac".equals(ulogovani.getRole().getNazivRole())) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Cvećara - Forma za proizvod</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">

    <%
        Proizvod p = (Proizvod) request.getAttribute("proizvod");
        List<Kategorija> kategorije = (List<Kategorija>) request.getAttribute("listaKategorija");
        boolean izmena = (p != null);
    %>

    <div class="container mt-5" style="max-width: 600px;">
        <div class="card shadow">
            <div class="card-header bg-dark text-white">
                <h4 class="mb-0"><%= izmena ? "Izmena proizvoda" : "Dodavanje novog proizvoda" %></h4>
            </div>
            <div class="card-body">
                
                <form action="proizvodi" method="POST">
                    <input type="hidden" name="akcija" value="<%= izmena ? "izmeni" : "ubaci" %>">
                    <% if(izmena) { %>
                        <input type="hidden" name="id" value="<%= p.getId() %>">
                    <% } %>

                    <div class="mb-3">
                        <label class="form-label">Naziv proizvoda</label>
                        <input type="text" name="naziv" class="form-control" value="<%= izmena ? p.getNaziv() : "" %>" required>
                    </div>

                    <div class="mb-3">
                        <label class="form-label">Opis</label>
                        <textarea name="opis" class="form-control" rows="3"><%= izmena ? p.getOpis() : "" %></textarea>
                    </div>

                    <div class="row">
                        <div class="col-md-6 mb-3">
                            <label class="form-label">Cena (RSD)</label>
                            <input type="number" step="0.01" name="cena" class="form-control" value="<%= izmena ? p.getCena() : "" %>" required>
                        </div>
                        <div class="col-md-6 mb-3">
                            <label class="form-label">Količina</label>
                            <input type="number" name="kolicina" class="form-control" value="<%= izmena ? p.getKolicinaNaStanju() : "" %>" required>
                        </div>
                    </div>

                    <div class="mb-4">
                        <label class="form-label">Kategorija cveća</label>
                        <select name="kategorijaId" class="form-select" required>
                            <option value="">-- Izaberite kategoriju --</option>
                            <%
                                if (kategorije != null) {
                                    for (Kategorija k : kategorije) {
                                        String selektovano = (izmena && k.getId() == p.getKategorija().getId()) ? "selected" : "";
                            %>
                            <option value="<%= k.getId() %>" <%= selektovano %>><%= k.getNazivKategorije() %></option>
                            <%
                                    }
                                }
                            %>
                        </select>
                    </div>

                    <div class="d-flex justify-content-between">
                        <a href="proizvodi?akcija=lista" class="btn btn-secondary">Nazad na listu</a>
                        <button type="submit" class="btn btn-success"><%= izmena ? "Sačuvaj izmene" : "Dodaj proizvod" %></button>
                    </div>
                </form>
                
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>