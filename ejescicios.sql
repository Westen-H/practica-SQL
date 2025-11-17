-- Ejercicio 1:

-- Ejersicio 2:
    SELECT lastname, firstname, title FROM employees WHERE title = 'Sales Support Agent'

-- Ejercicio 3:
    SELECT name FROM tracks WHERE composer = 'AC/DC'

-- Ejercicio 4:
    select customers.Company, 
    customers.FirstName, 
    customers.LastName 
    FROM customers 
    WHERE NOT Country != 'USA'

-- Ejecicio 5:
    select * FROM employees WHERE title = 'Sales Support Agent'

    select firstname || ' ' || lastname AS Nombre_completo FROM employees WHERE title = 'Sales Support Agent'x

-- Ejecicio 6: (DISTINCT EVITA REPETICIÓN)
    SELECT DISTINCT billingaddress FROM invoices 

-- Ejecicio 7:
    SELECT COUNT(*), state FROM customers WHERE company = 'USA' GROUP by state

-- Ejecicio 8:
    select * 
    FROM invoice_items 
    WHERE invoiceid = 37;

    SELECT i.InvoiceId,
        c.FirstName,
        c.LastName,
        i.InvoiceDate,
        i.Total
    FROM invoices i
    JOIN customers c ON i.CustomerId = c.CustomerId
    WHERE i.InvoiceId = 37;

-- Ejercicio 9
    SELECT COUNT(*) AS TotalCanciones
    FROM tracks
    join albums ON tracks.AlbumId = albums.AlbumId
    JOIN artists ON albums.AlbumId = artists.ArtistId
    WHERE artists.Name = 'AC/DC'

-- Ejecicio 10:
    select tracks.Name
    FROM tracks
    JOIN albums on tracks.TrackId = albums.AlbumId
    JOIN artists on albums.AlbumId = artists.ArtistId
    WHERE artists.Name = 'AC/DC'

-- Ejercicio 11:
    SELECT
        BillingCountry,
        COUNT(*) AS NumFacturas
    FROM invoices
    GROUP BY BillingCountry;

-- Ejercicio 12:
    SELECT
        strftime('%Y', InvoiceDate) AS Anio,
        COUNT(*) AS NumFacturas
    FROM invoices
    WHERE strftime('%Y', InvoiceDate) IN ('2009','2011')
    GROUP BY Anio;

    -- Ejercicio 13:
    SELECT COUNT(*) AS NumFacturas
    FROM invoices
    WHERE strftime('%Y', InvoiceDate) BETWEEN '2009' AND '2011';

-- Ejercicio 14:
    SELECT
        Country,
        COUNT(*) AS NumClientes
    FROM customers
    WHERE Country IN ('Spain','Brazil')
    GROUP BY Country;

    -- Ejercicio 15:
    SELECT *
    FROM tracks
    WHERE Name LIKE 'You%';



-- =============================================
    -------------- SEGUNDA PARTE --------------
-- =============================================

-- Ejercicio 1:
    SELECT
        c.FirstName || ' ' || c.LastName AS Cliente,
        i.InvoiceId,
        i.InvoiceDate,
        i.BillingCountry
    FROM customers c
    JOIN invoices i ON c.CustomerId = i.CustomerId
    WHERE c.Country = 'Brazil';

-- Ejercicio 2:
    SELECT
        i.InvoiceId,
        i.InvoiceDate,
        e.FirstName || ' ' || e.LastName AS Agente
    FROM invoices i
    JOIN customers c ON i.CustomerId = c.CustomerId
    JOIN employees e ON c.SupportRepId = e.EmployeeId
    WHERE e.Title = 'Sales Support Agent';

-- Ejercicio 3:
    SELECT
        c.FirstName || ' ' || c.LastName AS Cliente,
        c.Country,
        e.FirstName || ' ' || e.LastName AS Agente,
        i.Total
    FROM invoices i
    JOIN customers c ON i.CustomerId = c.CustomerId
    JOIN employees e ON c.SupportRepId = e.EmployeeId;

-- Ejercicio 4:
    SELECT
        ii.InvoiceLineId,
        t.Name AS Cancion,
        ii.UnitPrice,
        ii.Quantity
    FROM invoice_items ii
    JOIN tracks t ON ii.TrackId = t.TrackId;

-- Ejercicio 5:
    SELECT
        t.Name AS Cancion,
        mt.Name AS Formato,
        a.Title AS Album,
        g.Name AS Genero
    FROM tracks t
    JOIN media_types mt ON t.MediaTypeId = mt.MediaTypeId
    JOIN albums a ON t.AlbumId = a.AlbumId
    JOIN genres g ON t.GenreId = g.GenreId;

-- Ejercicio 6:
    SELECT
        p.PlaylistId,
        p.Name AS Playlist,
        COUNT(pt.TrackId) AS NumCanciones
    FROM playlists p
    LEFT JOIN playlist_track pt ON p.PlaylistId = pt.PlaylistId
    GROUP BY p.PlaylistId;

-- Ejercicio 7:
    SELECT
        e.EmployeeId,
        e.FirstName || ' ' || e.LastName AS Empleado,
        SUM(i.Total) AS TotalVendido
    FROM employees e
    LEFT JOIN customers c ON c.SupportRepId = e.EmployeeId
    LEFT JOIN invoices i ON i.CustomerId = c.CustomerId
    GROUP BY e.EmployeeId
    ORDER BY TotalVendido DESC;

-- Ejercicio 8:
    SELECT
        e.EmployeeId,
        e.FirstName || ' ' || e.LastName AS Agente,
        SUM(i.Total) AS Total2009
    FROM employees e
    JOIN customers c ON c.SupportRepId = e.EmployeeId
    JOIN invoices i ON i.CustomerId = c.CustomerId
    WHERE e.Title = 'Sales Support Agent'
    AND strftime('%Y', i.InvoiceDate) = '2009'
    GROUP BY e.EmployeeId
    ORDER BY Total2009 DESC
    LIMIT 1;

-- Ejercicio 9:
    SELECT
        ar.ArtistId,
        ar.Name AS Artista,
        SUM(ii.UnitPrice * ii.Quantity) AS TotalVendido
    FROM invoice_items ii
    JOIN tracks t ON ii.TrackId = t.TrackId
    JOIN albums a ON t.AlbumId = a.AlbumId
    JOIN artists ar ON a.ArtistId = ar.ArtistId
    GROUP BY ar.ArtistId
    ORDER BY TotalVendido DESC
    LIMIT 3;
