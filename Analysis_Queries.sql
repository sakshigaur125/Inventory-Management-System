-- Query 1: View all departments
SELECT *
FROM Departments;


-- Query 2: View all sub-departments with department names
SELECT sd.Sub_Department_ID,
       sd.Sub_Department_Name,
       d.Department_Name
FROM Sub_Departments sd
JOIN Departments d
ON sd.Department_ID = d.Department_ID;


-- Query 3: View all faculty with their department and sub-department
SELECT f.Faculty_ID,
       f.Faculty_Name,
       f.Designation,
       f.Email,
       d.Department_Name,
       sd.Sub_Department_Name
FROM Faculty f
JOIN Departments d
ON f.Department_ID = d.Department_ID
JOIN Sub_Departments sd
ON f.Sub_Department_ID = sd.Sub_Department_ID;


-- Query 4: View all recommendation forms with faculty and course details
SELECT rf.Form_ID,
       rf.School_Name,
       rf.Course_Name,
       rf.Semester,
       rf.Person_Type,
       f.Faculty_Name,
       d.Department_Name,
       sd.Sub_Department_Name
FROM Recommendation_Forms rf
JOIN Faculty f
ON rf.Faculty_ID = f.Faculty_ID
JOIN Departments d
ON rf.Department_ID = d.Department_ID
JOIN Sub_Departments sd
ON rf.Sub_Department_ID = sd.Sub_Department_ID;


-- Query 5: View all recommended books with form and faculty details
SELECT rb.Book_ID,
       rb.Book_Title,
       rb.Author_Name,
       rb.Publisher,
       rb.Year_Of_Publication,
       rb.ISBN,
       rb.Price_Per_Copy,
       rb.No_Of_Copies,
       rf.Form_ID,
       f.Faculty_Name
FROM Recommended_Books rb
JOIN Recommendation_Forms rf
ON rb.Form_ID = rf.Form_ID
JOIN Faculty f
ON rf.Faculty_ID = f.Faculty_ID;


-- Query 6: Count books recommended by each faculty member
SELECT f.Faculty_Name,
       COUNT(rb.Book_ID) AS Total_Recommended_Books
FROM Faculty f
JOIN Recommendation_Forms rf
ON f.Faculty_ID = rf.Faculty_ID
JOIN Recommended_Books rb
ON rf.Form_ID = rb.Form_ID
GROUP BY f.Faculty_Name
ORDER BY Total_Recommended_Books DESC;


-- Query 7: Count books recommended by each department
SELECT d.Department_Name,
       COUNT(rb.Book_ID) AS Total_Recommended_Books
FROM Departments d
JOIN Recommendation_Forms rf
ON d.Department_ID = rf.Department_ID
JOIN Recommended_Books rb
ON rf.Form_ID = rb.Form_ID
GROUP BY d.Department_Name
ORDER BY Total_Recommended_Books DESC;


-- Query 8: Show budget details by department
SELECT d.Department_Name,
       b.Academic_Year,
       b.Allocated_Amount,
       b.Used_Amount,
       b.Remaining_Amount
FROM Budget b
JOIN Departments d
ON b.Department_ID = d.Department_ID
ORDER BY b.Academic_Year, d.Department_Name;


-- Query 9: Show all vendors
SELECT *
FROM Vendors;


-- Query 10: Show purchases with book, vendor, and recommendation form details
SELECT p.Purchase_ID,
       p.Purchase_Date,
       p.Quantity,
       p.Unit_Price,
       p.Total_Amount,
       p.Book_Title,
       rb.Author_Name,
       v.Vendor_Name,
       rf.Form_ID,
       f.Faculty_Name
FROM Purchases p
JOIN Recommended_Books rb
ON p.Book_ID = rb.Book_ID
JOIN Vendors v
ON p.Vendor_ID = v.Vendor_ID
JOIN Recommendation_Forms rf
ON p.Form_ID = rf.Form_ID
JOIN Faculty f
ON rf.Faculty_ID = f.Faculty_ID;


-- Query 11: Total purchase amount by vendor
SELECT v.Vendor_Name,
       SUM(p.Total_Amount) AS Total_Purchase_Amount
FROM Vendors v
JOIN Purchases p
ON v.Vendor_ID = p.Vendor_ID
GROUP BY v.Vendor_Name
ORDER BY Total_Purchase_Amount DESC;


-- Query 12: Find recommended books that were not purchased
SELECT rb.Book_ID,
       rb.Book_Title,
       rb.Author_Name
FROM Recommended_Books rb
LEFT JOIN Purchases p
ON rb.Book_ID = p.Book_ID
WHERE p.Book_ID IS NULL;


-- Query 13: Department-wise budget utilization with recommendation and purchase count
SELECT 
    d.Department_Name,
    b.Academic_Year,
    b.Allocated_Amount,
    b.Used_Amount,
    b.Remaining_Amount,
    COUNT(DISTINCT rf.Form_ID) AS Total_Forms,
    COUNT(DISTINCT rb.Book_ID) AS Total_Recommended_Books,
    COUNT(DISTINCT p.Purchase_ID) AS Total_Purchases,
    SUM(COALESCE(p.Total_Amount, 0)) AS Total_Purchase_Value
FROM Departments d
LEFT JOIN Budget b
    ON d.Department_ID = b.Department_ID
LEFT JOIN Recommendation_Forms rf
    ON d.Department_ID = rf.Department_ID
LEFT JOIN Recommended_Books rb
    ON rf.Form_ID = rb.Form_ID
LEFT JOIN Purchases p
    ON rb.Book_ID = p.Book_ID
GROUP BY 
    d.Department_Name,
    b.Academic_Year,
    b.Allocated_Amount,
    b.Used_Amount,
    b.Remaining_Amount
ORDER BY b.Academic_Year DESC, d.Department_Name;


-- Query 14: Faculty-wise Book Recommendation and Purchase Analysis
SELECT 
    f.Faculty_ID,
    f.Faculty_Name,
    d.Department_Name,
    sd.Sub_Department_Name,
    COUNT(DISTINCT rf.Form_ID) AS Total_Forms,
    COUNT(DISTINCT rb.Book_ID) AS Total_Recommended_Books,
    SUM(rb.No_Of_Copies) AS Total_Copies_Recommended,
    SUM(COALESCE(p.Total_Amount, 0)) AS Total_Purchase_Value
FROM Faculty f
JOIN Departments d
    ON f.Department_ID = d.Department_ID
JOIN Sub_Departments sd
    ON f.Sub_Department_ID = sd.Sub_Department_ID
LEFT JOIN Recommendation_Forms rf
    ON f.Faculty_ID = rf.Faculty_ID
LEFT JOIN Recommended_Books rb
    ON rf.Form_ID = rb.Form_ID
LEFT JOIN Purchases p
    ON rb.Book_ID = p.Book_ID
GROUP BY 
    f.Faculty_ID,
    f.Faculty_Name,
    d.Department_Name,
    sd.Sub_Department_Name
ORDER BY Total_Purchase_Value DESC;