USE progetto;

-- 1. Storico ordini di un cliente con totale (Tutti gli ordini del cliente con id_utente = 1, con totale e stati)
select t.ID_ordine, o.data_ora_creazione, t.totale, t.stato_pagamento, t.stato_evasione
from totale_ordine t join ordine o on o.ID_ordine = t.ID_ordine where t.ID_cliente = 1
order by o.data_ora_creazione desc;

-- 2. Dettaglio di un singolo ordine con prodotti e venditori (Tutte le righe dell'ordine 1, con nome prodotto, venditore e prezzo riga)
select r.ID_ordine, p.nome as prodotto, v.ragione_sociale as venditore, of.prezzo as prezzo_unitario, r.quantita, of.prezzo * r.quantita as subtotale from rigaordine r join offerta of on of.partita_IVA = r.partita_IVA and of.ID_prodotto = r.ID_prodotto join prodotto p on p.ID = r.ID_prodotto join venditore v on v.partita_IVA  = r.partita_IVA where r.ID_ordine = 1;

-- 3. Prodotti disponibili con il prezzo minore tra tutti i venditori
select p.ID, p.nome, p.categoria_merce, min(of.prezzo) as prezzo_minimo, max(of.prezzo) as prezzo_massimo, count(of.partita_IVA) as num_venditori from prodotto p
join offerta of ON of.ID_prodotto = p.ID where of.giacenza > 0
group by p.ID, p.nome, p.categoria_merce order by p.ID, p.categoria_merce;

-- 4. Prodotti in esaurimento scorte per un venditore. Esempio con partita IVA "09876543210" con giacenza <= 10
select p.nome, p.categoria_merce, of.giacenza, of.prezzo from offerta of join prodotto p on p.ID = of.ID_prodotto where of.partita_IVA = '09876543210' and of.giacenza <= 10;

-- 5. Top 3 prodotti più venduti da Rossi Tech, solo ordini consegnati
select p.nome, p.categoria_merce, sum(r.quantita) as unita_vendute, sum(r.quantita * of.prezzo) as ricavo from rigaordine r join offerta of on of.partita_IVA = r.partita_IVA and of.ID_prodotto = r.ID_prodotto join prodotto p on p.ID = r.ID_prodotto join ordine o on o.ID_ordine = r.ID_ordine where r.partita_IVA = '01234567890' and o.stato_evasione = 'consegnato' group by p.ID order by unita_vendute desc limit 3;
