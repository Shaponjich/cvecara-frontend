<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="cvecara.model.Proizvod" %>
<%@ page import="cvecara.model.Korisnik" %>
<%
    Korisnik ulogovani = (Korisnik) session.getAttribute("ulogovaniKorisnik");
    if (ulogovani == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    
    boolean daLiJeKupac = "Kupac".equals(ulogovani.getRole().getNazivRole());
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Cvećara - Upravljanje proizvodima</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">

    <nav class="navbar navbar-expand-lg navbar-dark bg-dark mb-4 shadow-sm">
        <div class="container">
            <a class="navbar-brand fw-bold text-success" href="proizvodi?akcija=lista">Cvećara Biljojed</a>
            <div class="collapse navbar-collapse">
                <ul class="navbar-nav me-auto mb-2 mb-lg-0">
                    <% if (!daLiJeKupac) { %>
                        <li class="nav-item">
                            <a class="nav-link text-warning" href="porudzbine?akcija=lista">Pregled porudžbina</a>
                        </li>
                    <% } %>
                </ul>
            </div>
            <div class="d-flex align-items-center">
                <span class="navbar-text text-white me-3">
                    Prijavljeni ste kao: <strong><%= ulogovani.getIme() %> <%= ulogovani.getPrezime() %></strong> 
                    (<span class="badge bg-info text-dark"><%= ulogovani.getRole().getNazivRole() %></span>)
                </span>
                <a href="login?akcija=odjava" class="btn btn-outline-danger btn-sm">Odjavi se</a>
            </div>
        </div>
    </nav>

    <div class="container">
        
        <%
            String status = request.getParameter("status");
            if ("uspeh".equals(status)) {
        %>
            <div class="alert alert-success alert-dismissible fade show text-center" role="alert">
                <strong>Uspeh!</strong> Porudžbina je uspešno kreirana. Količina na stanju je ažurirana.
                <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
            </div>
        <% } else if ("greska".equals(status)) { %>
            <div class="alert alert-danger alert-dismissible fade show text-center" role="alert">
                <strong>Greška!</strong> Nemoguće izvršiti porudžbinu. Proverite da li ima dovoljno cveća na stanju!
                <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
            </div>
        <% } %>

        <div class="card shadow">
            <div class="card-header bg-primary text-white d-flex justify-content-between align-items-center">
                <h3 class="mb-0">Lista proizvoda cvećare</h3>
                <% if (!daLiJeKupac) { %>
                    <a href="proizvodi?akcija=novaForma" class="btn btn-light btn-sm fw-bold">Dodaj novi proizvod</a>
                <% } %>
            </div>
            <div class="card-body">
                
                <table class="table table-hover table-striped align-middle">
                    <thead class="table-dark">
                        <tr>
                            <th style="width: 70px;">R.br.</th> <th>Naziv</th>
                            <th>Opis</th>
                            <th>Cena</th>
                            <th>Količina na stanju</th>
                            <th>Kategorija</th>
                            <th>Akcije / Kupovina</th>
                        </tr>
                    </thead>
                    <tbody>
                        <%
                            List<Proizvod> lista = (List<Proizvod>) request.getAttribute("listaProizvoda");
                            if (lista != null) {
                                int redniBroj = 1; // Brojač za tabelu
                                for (Proizvod p : lista) {
                        %>
                        <tr>
                            <td class="text-muted fw-bold"><%= redniBroj++ %></td>
                            <td class="fw-bold"><%= p.getNaziv() %></td>
                            <td><%= p.getOpis() %></td>
                            <td><%= p.getCena() %> RSD</td>
                            <td>
                                <span class="badge <%= p.getKolicinaNaStanju() > 10 ? "bg-success" : "bg-danger" %>">
                                    <%= p.getKolicinaNaStanju() %> kom
                                </span>
                            </td>
                            <td><%= p.getKategorija().getNazivKategorije() %></td>
                            <td>
                                <% if (!daLiJeKupac) { %>
                                    <a href="proizvodi?akcija=izmeniForma&id=<%= p.getId() %>" class="btn btn-warning btn-sm text-white">Izmeni</a>
                                    <a href="proizvodi?akcija=obrisi&id=<%= p.getId() %>" class="btn btn-danger btn-sm" onclick="return confirm('Da li ste sigurni da želite da obrišete ovaj proizvod?')">Obriši</a>
                                <% } else { %>
                                    <form action="porudzbine" method="POST" class="d-flex align-items-center gap-2">
                                        <input type="hidden" name="proizvodId" value="<%= p.getId() %>">
                                        <input type="number" name="kolicina" value="1" min="1" max="<%= p.getKolicinaNaStanju() %>" class="form-control form-control-sm" style="width: 70px;" <%= p.getKolicinaNaStanju() == 0 ? "disabled" : "" %>>
                                        <button type="submit" class="btn btn-success btn-sm" <%= p.getKolicinaNaStanju() == 0 ? "disabled" : "" %>>
                                            <%= p.getKolicinaNaStanju() == 0 ? "Rasprodato" : "Kupi" %>
                                        </button>
                                    </form>
                                <% } %>
                            </td>
                        </tr>
                        <%
                                }
                            }
                        %>
                    </tbody>
                </table>
                
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>