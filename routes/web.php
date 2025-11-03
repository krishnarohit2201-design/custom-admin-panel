<?php

use App\Http\Controllers\CitiesController;
use App\Http\Controllers\CityController;
use App\Http\Controllers\CountriesController;
use Illuminate\Support\Facades\Route;
use App\Http\Controllers\RoleController;
use App\Http\Controllers\UserController;
use App\Http\Controllers\ProfileController;


use Illuminate\Support\Facades\Auth;

Route::get('/', function () {
    return view('auth.login');
}); 
Auth::routes();
Route::get('/home', [App\Http\Controllers\HomeController::class, 'index'])->name('home');

Route::group(['middleware' => ['auth']], function() {
    Route::get('/dashboard', [App\Http\Controllers\HomeController::class, 'index'])->name('dashboard');
    
    //countries
    Route::get('countries', [CountriesController::class, 'index'])->name('countries');
    Route::get('countries-create', [CountriesController::class, 'create'])->name('countries-create');
    Route::POST('countries-store', [CountriesController::class, 'Store'])->name('countries-store');
    Route::get('countries-edit/{id}', [CountriesController::class, 'Edit'])->name('countries-edit');
    Route::POST('countries-update/{id}', [CountriesController::class, 'Update'])->name('countries-update');

    Route::get('cities', [CitiesController::class, 'index'])->name('cities');
    Route::get('cities-create', [CitiesController::class, 'create'])->name('cities-create');
    Route::POST('cities-store', [CitiesController::class, 'Store'])->name('cities-store');
    Route::get('cities-edit/{id}', [CitiesController::class, 'Edit'])->name('cities-edit');
    Route::POST('cities-update/{id}', [CitiesController::class, 'Update'])->name('cities-update');
    Route::get('/get-cities/{country}', [CitiesController::class, 'getCities']);

    Route::get('city', [CityController::class, 'index'])->name('city');
    Route::get('city-create', [CityController::class, 'create'])->name('city-create');
    Route::POST('city-store', [CityController::class, 'Store'])->name('city-store');
    Route::get('city-edit/{id}', [CityController::class, 'Edit'])->name('city-edit');
    Route::POST('city-update/{id}', [CityController::class, 'Update'])->name('city-update');
    Route::get('/get-state/{country}', [CityController::class, 'getCities']);
    // Route::get('/get-city/{country}', [CityController::class, 'getcity']);

    
    Route::resource('roles', RoleController::class);
    Route::resource('users', UserController::class);
    
    
    Route::get('/profile', [ProfileController::class, 'show'])->name('profile.show');
    Route::post('/profile/change-password', [ProfileController::class, 'changePassword'])->name('profile.change-password');
    
   
});
