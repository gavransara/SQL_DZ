# Plan Medallion arhitekture

## Bronze layer

Izvorni podaci se preuzimaju iz dnevnih fajlova koji se nalaze unutar volume-a na lokaciji /Volumes/workspace/source/sirovi_fajlovi/dnevno/.

Podaci se cuvaju u izvornom obliku, i prilikom ucitavanja dodaju se dve kolone : 
- izvorni_fajl - naziv izvornog fajla iz kog je podatak preuzet
- ucitano_u - datum i vreme ucitavanja podatka

Pored dnevnih fajlova koji sadrze podatke o dostavama, ucitavamo takodje i mapping tabele zone_dostave.csv i kurirske_sluzbe.csv.

## Silver layer

Silver layer sadrzi ociscene i transformisane podatke iz Bronze layer-a.

Primenjena su sledeca pravila za ciscenje podataka :
- uklanjanje identicnih redova (duplikata)
- uklanjanje dostava sa negativnom cenom dostave (delivery_fee)
- uklanjanje dostava kod kojih je vreme predaje pre vremena preuzimanja (dropoff_datetime, odnosno pickup_datetime)

Dodatno je kreirana kolona trajanje_min, koja predstavlja trajanje dostave u minutima, koje je dobijeno kao razlika izmedju vremena predaje i vremena preuzimanja.

## Gold layer

Gold layer sadrzi agregirane podatke namenjene poslovnoj analizi i izvestavanju.

Predlozene su dve gold tabele :
- dostave_po_danu : ova tabela sadrzi podatke agregirane po datumu preuzimanja dostave, o ukupnom broju dostava i ukupnoj vrednosti porudzbina.  
Poslovno pitanje na koje odgovara je : Kojim danima se realizuje najveci broj dostava i ostvaruje najveca ukupna vrednost porudzbina ?  
Nivo granularnosti je dnevni, tj jedan red predstavlja jedan kalendarski dan.  
Dnevna granularnost omogucava pracenje trendova, identifikaciju najprometnijih odnosno najmanje prometnih dana, kao i poredjenje obima poslovanja tokom razlicitih perioda. Takodje, ovako agregirana tabela se moze povezati sa kalendarskom tabelom, pa se moze vrsiti analiza po danima u nedelji. Podaci se mogu dodatno agregirati na nedeljnom, mesecnom i kvartalnom nivou.

- dostave_po_regionu : ova tabela sadrzi podatke agregirane po regionu i kurirskoj sluzbi, o ukupnom broju dostava, prosecnom trajanju dostave u minutima, procentu dostava koji kasne.  
Zakasnelom dostavom se smatraju dostave cije trajanje je vece od obecanog vremena dostave koje je definisano za odgovarajucu kurirsku sluzbu.  
Za odredjivanje regiona i obecanog vremena koriscene su tabele zone_dostave i kurirske_sluzbe.  
Poslovno pitanje na koje odgovara je : Koje kurirske sluzbe imaju najveci procenat zakasnelih dostava i kakve su performanse izmedju regiona ?  
Nivo granularnosti je region i kurirska sluzba, tj jedan red predstavlja jednu kombinaciju regiona i kurirske sluzbe za posmatani period. Regionom se smatra region magacina iz kog je dostava preuzeta (pickup_location_id).  
Ovakva granularnost omogucava poredjenje performansi razlicitih kurirskih sluzbi unutar istog regiona, kao i poredjenje performansi jedne kurirske sluzbe izmedju razlicitih regiona. Podaci se dalje mogu agregirati na nivou regiona ili kurirske sluzbe. Prilikom agregiranja prosecnog trajanja dostava u minutima i procentu dostava koje kasne, treba koristiti ponderisani prosek na osnovu broja dostava. Tabela se moze povezati sa drugim tabelama preko regiona i naziva kurirske sluzbe, ukoliko su odgovarajuci kljucevi jedinstveni u povezanim tabelama.
