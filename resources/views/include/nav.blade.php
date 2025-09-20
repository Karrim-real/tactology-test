<body>

    <!-- Header Top Area -->
    <div class="header_top_area">
        <div class="container">
            <div class="header_top_inner d-sm-flex justify-content-sm-between">
                <ul class="left_info">
                    <li><a href="{{route('index')}}">Home</a></li>
                    <li><a href="{{route('contact')}}">Contact Us</a></li>
                    <li><a href="{{route('about')}}">About Us</a></li>
                    <li><a href="{{route('register')}}">Register</a></li>
                    <li><a href="{{route('login')}}">Login</a></li>
                </ul>
                <ul class="header_social">
                    <li><a href="#"><i class="fa fa-facebook"></i></a></li>
                    <li><a href="#"><i class="fa fa-twitter"></i></a></li>
                    <li><a href="#"><i class="fa fa-linkedin"></i></a></li>
                    <li><a href="#"><i class="fa fa-vine"></i></a></li>
                    <li><a href="#" class="shop_btn"><i class="flaticon-shopping-bag"></i> <span>0</span></a></li>
                    <li><a href="#" class="quote_btn">Get Free Quote <i class="fa fa-arrow-right"></i></a></li>
                </ul>
            </div>
        </div>
    </div>
    <!-- Header Top Area -->

    <!-- Header Area -->
    <header class="main_header_area" id="header">
        <div class="container">
            <div class="header_menu">
                <nav class="navbar navbar-expand-lg">
                    <a class="navbar-brand" href="{{route('index')}}"><img src="images/logo.png" alt=""></a>
                    <!-- Small Divice Menu-->
                    <button class="navbar-toggler" type="button" data-toggle="collapse" data-target=".navbar_supported" aria-expanded="false" aria-label="Toggle navigation">
                        <i class="fa fa-bars" aria-hidden="true"></i>
                    </button>

                    <div class="collapse navbar-collapse navbar_supported">
                        <ul class="navbar-nav">
                            <li class="dropdown">
                                <a class="nav-link dropdown-toggle" href="{{route('index')}}">Home</a>

                            </li>
                            <li><a class="nav-link" href="{{route('blogs')}}">Blogs</a></li>
                            <li class="dropdown">
                                <a class="nav-link dropdown-toggle" href="{{route('about')}}">About us</a>

                            </li>
                            <li class="dropdown">
                                <a class="nav-link dropdown-toggle" href="{{route('login')}}">Login</a>

                            </li>
                            <li class="dropdown">
                                <a class="nav-link dropdown-toggle" href="{{route('register')}}">Sign up</a>

                            </li>
                            <li><a class="nav-link" href="{{route('contact')}}">Contact us</a></li>
                            <li class="search_box">
                                <div class="input-group">
                                    <input type="text" class="form-control" placeholder="Type and hit enter">
                                    <div class="input-group-prepend">
                                        <span class="input-group-text"><i class="fa fa-search"></i></span>
                                    </div>
                                </div>
                            </li>
                        </ul>
                    </div>
                </nav>
                <ul class="search_button_content nav">
                    <li class="dropdown search_dropbown">
                        <a class="nav-link dropdown-toggle" href="#" role="button" data-toggle="dropdown" aria-expanded="false"><i class="fa fa-search"></i></a>
                        <ul class="dropdown-menu">
                            <li>
                                <input type="text" placeholder="Search..">
                                <span><i class="fa fa-search"></i></span>
                            </li>
                        </ul>
                    </li>
                </ul>
            </div>
        </div>
    </header>
    <!-- Header Area -->
