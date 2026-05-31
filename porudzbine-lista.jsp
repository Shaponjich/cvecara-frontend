<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="cvecara.model.Porudzbina" %>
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
    <title>Cvećara - Evidencija porudžbina</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">

    <nav class="navbar navbar-expand-lg navbar-dark bg-dark mb-4 shadow-sm">
        <div class="container">
            <a class="navbar-brand fw-bold text-success" href="proizvodi?akcija=lista">Aplikacija Ruža</a>
            <div class="d-flex align-items-center">
                <span class="navbar-text text-white me-3">
                    Prijavljeni ste kao: <strong><%= ulogovani.getIme() %> <%= ulogovani.getPrezime() %></strong>
                </span>
                <a href="login?akcija=odjava" class="btn btn-outline-danger btn-sm">Odjavi se</a>
            </div>
        </div>
    </nav>

    <div class="container">
        <div class="d-flex justify-content-between align-items-center mb-3">
            <h2>Pregled svih porudžbina</h2>
            <a href="proizvodi?akcija=lista" class="btn btn-secondary">Nazad na proizvode</a>
        </div>

        <div class="card shadow">
            <div class="card-body">
                <table class="table table-hover table-striped align-middle">
                    <thead class="table-dark">
                        <tr>
                            <th>ID Porudžbine</th>
                            <th>Kupac (Email)</th>
                            <th>Proizvod</th>
                            <th>Količina</th>
                            <th>Ukupna Cena</th>
                            <th>Datum i vreme</th>
                        </tr>
                    </thead>
                    <tbody>
                        <%
                            List<Porudzbina> lista = (List<Porudzbina>) request.getAttribute("listaPorudzbina");
                            if (lista != null && !lista.isEmpty()) {
                                for (Porudzbina p : lista) {
                        %>
                        <tr>
                            <td>#<%= p.getId() %></td>
                            <td><%= p.getKorisnik().getIme() %> <%= p.getKorisnik().getPrezime() %> (<%= p.getKorisnik().getEmail() %>)</td>
                            <td class="fw-bold text-success"><%= p.getProizvod() != null ? p.getProizvod().getNaziv() : "Obrisan proizvod" %></td>
                            <td><%= p.getKolicina() %> kom</td>
                            <td class="fw-bold"><%= p.getUkupnaCena() %> RSD</td>
                            <td class="text-muted"><%= p.getDatumPorudzbine() %></td>
                        </tr>
                        <%
                                }
                            } else {
                        %>
                        <tr>
                            <td colspan="6" class="text-center text-muted py-4">Trenutno nema evidentiranih porudžbina.</td>
                        </tr>
                        <%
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