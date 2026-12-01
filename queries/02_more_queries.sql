#1 this query to sort out the classical playlists from the playlist table 
select playlistID, Name from Playlist where name like '%classical%';

#2 invoiceid and billing country from invoice and invoiceline tables 
select l.InvoiceId, l.BillingCountry
 from Invoice l
 join InvoiceLine il on l.InvoiceId = il.InvoiceId
 ;

#3 total number for invoices in the invoice table 
 SELECT COUNT(*) AS total FROM Invoice;

#4 firstname, lastname and country from table customer only first 10 records
 select CustomerId, FirstName, Lastname, Country from Customer
 limit 10;

#5 customers from india and brazil from the customer table
 select CustomerId, FirstName, LastName, Country from
 Customer 
 where country in ('India', 'Brazil');

#6 track name, composer name more than 5 minutes from track table 
 select TrackId, Name, Composer, Milliseconds
 from Track
 where Milliseconds > 300000;

#7 number of track in which genre from track table and genre tables
 select g.GenreId, g.Name, COUNT(t.TrackId) AS track_count
 from Genre g
 join Track t on g.GenreId = t.GenreId
 group by g.GenreId, g.Name 
 order by track_count desc
 ;

 