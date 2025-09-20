<!-- Pages Heder Area -->
@include('include.header')
@include('include.nav')
<div class="container">
    <div class="pages_heder">
        <h2>Login Page</h2>
        <ol class="breadcrumb">
            <li><a href="index-2.html">Home</a></li>
            <li><a href="#">Pages</a></li>
            <li><a href="login.html" class="active">Login</a></li>
        </ol>
    </div>
</div>
<!-- End Pages Heder Area -->

<!-- Login Area -->
<section class="login_area">
    <div class="container">
        <div class="login_inner">
            @include('include.error-page')

            <form class="row login_from" method="POST" action="{{ route('user.login') }}">
                {{ @csrf_field() }}
                <div class="form-group col-12">
                    <input type="email" class="form-control" name="email" placeholder="Email Address">
                </div>
                <div class="form-group col-12">
                    <input type="password" class="form-control" name="password" placeholder="Password">
                </div>

                <div class="form-group larg_btn col-12">
                    <button class="defult_btn" type="submit">Login</button>
                </div>
                <div class="form-group col-sm-6">
                    <a href="#" class="reset_btn">Reset Password</a>
                </div>
                <div class="form-group col-sm-6">
                    <a href="{{route('register')}}" class="reset_btn">Sign Up</a>
                </div>


            </form>
        </div>
    </div>
</section>
<!-- End Login Area -->


<!-- End Connect with us -->
@include('include.footer')
