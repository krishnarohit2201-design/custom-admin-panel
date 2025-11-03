<!-- ======= Sidebar ======= -->

<aside id="sidebar" class="sidebar">
  <div class="clickSlick">
    <i class="bi bi-chevron-right toggle-sidebar-btn"></i>
  </div>
    <ul class="sidebar-nav" id="sidebar-nav">
        
        <li class="nav-item {{ Route::currentRouteName() == 'dashboard' ? 'active' : '' }}">
            <a class="nav-link" href="{{route('dashboard')}}">
                <img src="{{asset('admin')}}/img/dashboard.png" class="img-fluid iconNav hide" alt="dashboard icon">
                <img src="{{asset('admin')}}/img/dashboard-white.png" class="img-fluid iconNav show" alt="dashboard icon"> <!-- Dashboard icon -->
                <span>Dashboard</span>
            </a>
        </li>
       
        @can('role-list')
        <li class="nav-item {{ in_array(Route::currentRouteName(), ['roles.index', 'roles.edit', 'roles.show','roles.create']) ? 'active' : '' }}">
            <a class="nav-link" href="{{route('roles.index')}}">
                <img src="{{asset('admin')}}/img/roles.png" class="img-fluid iconNav hide" alt="role icon">
                <img src="{{asset('admin')}}/img/roles-white.png" class="img-fluid iconNav show" alt="role icon"> <!-- Roles icon -->
                <span>Roles</span>
            </a>
        </li>
        @endcan  
        @can('user-list')
        <li class="nav-item {{ in_array(Route::currentRouteName(), ['users.index', 'users.edit', 'users.show','users.create']) ? 'active' : '' }}">
            <a class="nav-link" href="{{route('users.index')}}">
                <img src="{{asset('admin')}}/img/users.png" class="img-fluid iconNav hide" alt="users icon">
                <img src="{{asset('admin')}}/img/users-white.png" class="img-fluid iconNav show" alt="users icon"> <!-- Users icon -->
                <span>Users</span>
            </a>
        </li>
        @endcan  

        
    </ul>
  </aside>
  