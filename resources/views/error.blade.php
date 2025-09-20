<!-- Pages Heder Area -->

@include('include.header')
@include('include.nav')
<div class="container">
    <div class="pages_heder">
        <h2>Error (404)</h2>
        <ol class="breadcrumb">
            <li><a href="index-2.html">Home</a></li>
            <li><a href="#">Pages</a></li>
            <li><a href="error.html" class="active">Error (404)</a></li>
        </ol>
    </div>
</div>
<!-- End Pages Heder Area -->

<!-- Error pages -->
<section class="error_area">
    <div class="container">
        <h1>Oops !</h1>
        <h2>Page Not Found!</h2>
        <p>The page you are looking for doesn't exist or has been moved.</p>
        <a href="index-2.html">Back to Main Page</a>
    </div>
</section>
<!-- Error pages -->

@include('include.footer')
