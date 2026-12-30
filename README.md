# OpenMarket

Database di un e-commerce in cui più venditori possono offrire lo stesso prodotto, ognuno con il suo prezzo e la sua giacenza.

Progetto per l'esame di Basi di Dati, Università degli Studi di Bergamo, 2025/26.
Fatto da Matteo Baccanelli, Michele Bisignano e Matteo Poli.

## File

- `progetto.sql`: tabelle, dati di prova e vista `totale_ordine`, esportati da phpMyAdmin
- `query.sql`: cinque query, dallo storico ordini di un cliente ai prodotti più venduti
- `img/`: schema ER e schema logico

I dati (utenti, email, partite IVA) sono inventati.

## Come provarlo

Serve MariaDB, va bene quello di XAMPP. Da phpMyAdmin si importa `progetto.sql`, che crea da solo il database `progetto`. Da terminale:

```
mysql -u root < progetto.sql
mysql -u root --table < query.sql
```

Provato con MariaDB 10.4.32.

## Schema ER

![Schema ER](img/schema-er.png)

- Un utente può essere cliente, venditore o tutti e due.
- `offerta` collega un prodotto a un venditore e contiene prezzo e giacenza.
- Il totale di un ordine non è salvato: lo calcola la vista `totale_ordine`, che applica anche lo sconto della categoria del cliente (Standard, Premium o VIP).

## Schema logico

![Schema logico](img/schema-logico.png)
