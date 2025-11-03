<!DOCTYPE html>
<html lang="en">

<head>
  <meta charset="utf-8">
  <meta content="width=device-width, initial-scale=1.0" name="viewport">

  <title>OBS Order Tracking</title>
  <meta content="" name="description">
  <meta content="" name="keywords">

  <!-- Favicons -->
  <link href="{{asset('admin')}}/img/favicon.png" rel="icon">
  <link href="{{asset('admin')}}/img/apple-touch-icon.png" rel="apple-touch-icon">

  <!-- Google Fonts -->
  <link href="https://fonts.gstatic.com" rel="preconnect">
  <link href="https://fonts.googleapis.com/css?family=Open+Sans:300,300i,400,400i,600,600i,700,700i|Nunito:300,300i,400,400i,600,600i,700,700i|Poppins:300,300i,400,400i,500,500i,600,600i,700,700i" rel="stylesheet">

  <!-- Vendor CSS Files -->
  <link href="{{asset('admin')}}/vendor/bootstrap/css/bootstrap.min.css" rel="stylesheet">
  <link href="{{asset('admin')}}/vendor/bootstrap-icons/bootstrap-icons.css" rel="stylesheet">
  <link href="{{asset('admin')}}/vendor/boxicons/css/boxicons.min.css" rel="stylesheet">
  <link href="{{asset('admin')}}/vendor/quill/quill.snow.css" rel="stylesheet">
  <link href="{{asset('admin')}}/vendor/quill/quill.bubble.css" rel="stylesheet">
  <link href="{{asset('admin')}}/vendor/remixicon/remixicon.css" rel="stylesheet">
  <link href="{{asset('admin')}}/vendor/simple-datatables/style.css" rel="stylesheet">

  <!-- Template Main CSS File -->
  <link href="{{asset('admin')}}/css/style.css" rel="stylesheet">

  <style>
    .toggle-eye { cursor: pointer; }
  </style>

</head>

<body>

  <main>

      <section class="section register min-vh-100 d-flex flex-column align-items-center justify-content-center py-4 lognPanel">
        <div class="container">
          <div class="row justify-content-center">
            <div class="col-lg-4 col-md-6 col-sm-9 mxWD450 d-flex flex-column align-items-center justify-content-center">

              <div class="card mb-3">

                <div class="card-body">
                  <a href="{{ url('login') }}" class="logo d-flex align-items-center w-auto">
                    <img src="{{asset('admin')}}/img/obs-logo.png" alt="">
                  </a>
                  <div class="TitleTop">
                    <h5 class="card-title text-center pb-0 fs-4">Create Your Account</h5>
                  </div>

                  <form method="POST" action="{{ route('register') }}" class="lognFrm row g-3 needs-validation">
                    @csrf
                    <div class="col-12">
                      <label for="name" class="form-label">Full Name</label>
                      <div class="input-group has-validation inPtGp">
                        <span class="icInpt"></span>
                        <input id="name" type="text" name="name" class="form-control setPd @error('name') is-invalid @enderror" value="{{ old('name') }}" required autocomplete="name" autofocus>
                        @error('name')
                          <span class="invalid-feedback" role="alert"><strong>{{ $message }}</strong></span>
                        @enderror
                      </div>
                    </div>

                    <div class="col-12">
                      <label for="email" class="form-label">Email Address</label>
                      <div class="input-group has-validation inPtGp">
                        <span class="icInpt"></span>
                        <input id="email" type="email" name="email" class="form-control setPd @error('email') is-invalid @enderror" value="{{ old('email') }}" required autocomplete="email">
                        @error('email')
                          <span class="invalid-feedback" role="alert"><strong>{{ $message }}</strong></span>
                        @enderror
                      </div>
                    </div>

                    <div class="col-12">
                      <label for="password" class="form-label">Password</label>
                      <div class="input-group has-validation inPtGp position-relative">
                        <input id="password" type="password" name="password" class="form-control setPd @error('password') is-invalid @enderror" required autocomplete="new-password">
                        <i class="bi bi-eye-slash position-absolute end-0 me-3 meZro top-50 translate-middle-y toggle-eye" data-target="#password"></i>
                        @error('password')
                          <span class="invalid-feedback" role="alert"><strong>{{ $message }}</strong></span>
                        @enderror
                      </div>
                    </div>

                    <div class="col-12">
                      <label for="password-confirm" class="form-label">Confirm Password</label>
                      <div class="input-group has-validation inPtGp position-relative">
                        <input id="password-confirm" type="password" name="password_confirmation" class="form-control setPd" required autocomplete="new-password">
                        <i class="bi bi-eye-slash position-absolute end-0 me-3 meZro top-50 translate-middle-y toggle-eye" data-target="#password-confirm"></i>
                      </div>
                    </div>

                    <div class="col-12">
                      <button class="btn btn-primary w-100 comnBtn" type="submit">Register</button>
                    </div>

                    <div class="col-12">
                      <div class="form-check">
                        <input class="form-check-input" type="checkbox" value="1" id="show_password" name="show_password" {{ old('show_password') ? 'checked' : '' }}>
                        <label class="form-check-label" for="show_password">Show password on login forms (not recommended)</label>
                      </div>
                    </div>

                    <div class="col-12 text-center">
                      <a href="{{ route('login') }}" class="small txtBtn">Already have an account? Login</a>
                    </div>

                  </form>

                </div>
              </div>
            </div>
          </div>
        </div>

      </section>

  </main><!-- End #main -->

  <a href="#" class="back-to-top d-flex align-items-center justify-content-center"><i class="bi bi-arrow-up-short"></i></a>

  <!-- Vendor JS Files -->
  <script src="{{asset('admin')}}/vendor/apexcharts/apexcharts.min.js"></script>
  <script src="{{asset('admin')}}/vendor/bootstrap/js/bootstrap.bundle.min.js"></script>
  <script src="{{asset('admin')}}/vendor/chart.js/chart.umd.js"></script>
  <script src="{{asset('admin')}}/vendor/echarts/echarts.min.js"></script>
  <script src="{{asset('admin')}}/vendor/quill/quill.js"></script>
  <script src="{{asset('admin')}}/vendor/simple-datatables/simple-datatables.js"></script>
  <script src="{{asset('admin')}}/vendor/tinymce/tinymce.min.js"></script>
  <script src="{{asset('admin')}}/vendor/php-email-form/validate.js"></script>

  <!-- Template Main JS File -->
  <script src="{{asset('admin')}}/js/main.js"></script>

  <script>
    document.querySelectorAll('.toggle-eye').forEach(function(el){
      el.addEventListener('click', function(){
        const input = document.querySelector(this.getAttribute('data-target'));
        const type = input.getAttribute('type') === 'password' ? 'text' : 'password';
        input.setAttribute('type', type);
        this.classList.toggle('bi-eye');
        this.classList.toggle('bi-eye-slash');
      });
    });
  </script>

</body>

</html>
