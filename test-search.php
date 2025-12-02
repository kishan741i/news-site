<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Search Test Page</title>
    <link rel="icon" href="https://cdn-icons-png.flaticon.com/512/21/21601.png" type="image/png" />
    <link rel="stylesheet" href="css/bootstrap.min.css" />
    <style>
        body {
            padding: 50px;
            background: #f8f9fa;
        }
        .test-container {
            max-width: 800px;
            margin: 0 auto;
            background: white;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 5px 15px rgba(0,0,0,0.1);
        }
        .search-box {
            margin: 20px 0;
            padding: 20px;
            background: #e9ecef;
            border-radius: 8px;
        }
        .test-links {
            margin-top: 30px;
        }
        .test-links a {
            display: inline-block;
            margin: 10px;
            padding: 10px 20px;
            background: #007bff;
            color: white;
            text-decoration: none;
            border-radius: 5px;
        }
        .test-links a:hover {
            background: #0056b3;
        }
    </style>
</head>
<body>
    <div class="test-container">
        <h1>🔍 Search Functionality Test</h1>
        <p>Is page mein aap search functionality test kar sakte hain:</p>
        
        <div class="search-box">
            <h4>Search Test:</h4>
            <form action="search.php" method="GET">
                <div class="form-group">
                    <input type="text" name="search" class="form-control" placeholder="Kuch search karein..." required>
                </div>
                <button type="submit" class="btn btn-primary">Search Karein</button>
            </form>
        </div>
        
        <div class="test-links">
            <h4>Quick Test Links:</h4>
            <p>Ye links click karke dekhein ki 404 page kaise show hota hai:</p>
            
            <a href="search.php?search=xyz123">Search "xyz123" (404 page dikhega)</a>
            <a href="search.php?search=randomtext">Search "randomtext" (404 page dikhega)</a>
            <a href="search.php?search=test">Search "test" (404 page dikhega)</a>
            <a href="nonexistent-page.php">Non-existent page (404 page dikhega)</a>
            <a href="404.php">Direct 404 page</a>
        </div>
        
        <div style="margin-top: 30px; padding: 20px; background: #d4edda; border-radius: 8px;">
            <h5>✅ Features:</h5>
            <ul>
                <li>Jab koi search result nahi milta, to 404 page show hota hai</li>
                <li>404 page mein search term display hota hai</li>
                <li>Hinglish mein user-friendly messages</li>
                <li>Search box with suggestions</li>
                <li>Home page aur back button</li>
                <li>Responsive design</li>
            </ul>
        </div>
        
        <div style="margin-top: 20px;">
            <a href="index.php" class="btn btn-success">🏠 Home Page Pe Jao</a>
        </div>
    </div>
</body>
</html>
