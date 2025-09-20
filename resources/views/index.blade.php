<!-- Pages Heder Area -->

@section('title', 'Gloremo News')
@include('include.header')
@include('include.nav')
<div class="container">
    <div class="pages_heder">
        <h2>News</h2>
        <ol class="breadcrumb">
            <li><a href="index-2.html">Home</a></li>
            <li><a href="#">Blog</a></li>
            <li><a href="news-2.html" class="active">Latest news</a></li>
        </ol>
    </div>
</div>
<!-- End Pages Heder Area -->

<!-- Post section -->
<section class="post_section news_post_2">
    <div class="container">
        <div class="row post_section_inner">
            <!-- Left_sidebar -->
            <div class="col-lg-8 left_sidebar">
                <!-- Feature Post Area-->
                <div class="row feature_post_area">
                    <div class="col-12">
                        <div class="feature_tittle">
                            <h2>Latest Post</h2>
                            <div class="post_select_button">
                                <select class="post_select">
                                    <option>Travel Post</option>
                                    <option>Finance Post</option>
                                    <option>Trading Post</option>
                                    <option>Tech Post</option>
                                    <option>Vodeo Post</option>
                                </select>
                            </div>
                        </div>
                    </div>
                    @forelse ($blogs as $blog)

                    <div class="col-12">
                        <div class="media feature_post">
                            <div class="feture_img">
                                <a href="news-details.html"><img src="{{asset($blog->image)}}" alt=""></a>
                                <ul class=" special_share">
                                    <li><a href="#"><i class="fa fa-twitter"></i></a></li>
                                    <li><a href="#"><i class="fa fa-facebook"></i></a></li>
                                    <li><a href="#"><i class="fa fa-google-plus"></i></a></li>
                                </ul>
                            </div>
                            <div class="media-body feture_content">
                                <a href="{{route('blog',['id' => $blog->id])}}" class="f_heding">{{$blog->title}}</a>
                                <h6>{{$blog->created_at}}<span>|</span><a href=" http://emran-khan.com/">{{$blog->user->name}}</a></h6>
                                <p>{{$blog->description}}</p>
                            </div>
                        </div>
                    </div>
                    @empty
                    <h2>No Blog available</h2>
                    @endforelse


                    <div class="col-12">
                        <nav class="pagination_area pa_2">
                            <ul class="pagination">
                                <li class="page-item disabled"><a class="page-link active" href="#" tabindex="-1">1</a></li>
                                <li class="page-item"><a class="page-link" href="#">2</a></li>
                                <li class="page-item"><a class="page-link" href="#">3</a></li>
                                <li class="page-item"><a class="page-link" href="#"><i class="fa fa-arrow-right"></i></a></li>
                            </ul>
                        </nav>
                    </div>
                </div>
            </div>
            <!-- End left_sidebar -->
            <div class="col-lg-4 right_sidebar">
                <div class="input-group">
                    <input type="text" class="form-control" placeholder="Search">
                    <div class="input-group-append">
                        <span class="input-group-text"><i class="fa fa-search"></i></span>
                    </div>
                </div>
                <div class="categories">
                    <h3>Post Categories</h3>
                    <ul class="cpost_categories">
                        @forelse ($categories as $category)
                        <li><a href="#" class="active">{{$category->name}}<span>{{rand('10', '100')}}</span></a></li>
                        @empty
                        <h2>Nlog Category available</h2>
                        @endforelse
                    </ul>
                </div>


            </div>
        </div>
    </div>
</section>
<!-- End Post section -->
@include('include.footer')
