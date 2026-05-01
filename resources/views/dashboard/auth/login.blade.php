@extends('dashboard.auth.app')  <!-- Menggunakan layout dari dashboard.auth.app -->

@section('container') <!-- Mendefinisikan bagian konten utama di halaman ini -->
<div class="flex flex-col overflow-y-auto md:flex-row"> <!-- Menggunakan Flexbox untuk layout: kolom pada perangkat kecil, baris pada perangkat besar -->
    <div class="h-32 md:h-auto md:w-1/2"> <!-- Membuat div untuk gambar, tinggi disesuaikan dengan perangkat -->
        <img aria-hidden="true" class="object-cover w-full h-full dark:hidden" src="{{ asset('img/1234.png') }}" alt="Office"> <!-- Gambar yang muncul pada mode terang -->
        <img aria-hidden="true" class="hidden object-cover w-full h-full dark:block" src="{{ asset('img/1234.png') }}" alt="Office"> <!-- Gambar yang muncul pada mode gelap -->
    </div>
    <div class="flex items-center justify-center p-6 sm:p-12 md:w-1/2"> <!-- Kolom untuk form login di tengah layar -->
        <div class="w-full"> <!-- Mengatur lebar konten menjadi penuh -->
            <h1 class="mb-4 text-xl font-semibold text-gray-700 dark:text-gray-200 flex items-center"> <!-- Judul halaman login -->
                <span>Login</span>
                <button class="rounded-full w-8 h-8 ml-3 text-purple-600 dark:text-purple-300 focus:outline-none focus:shadow-outline-purple" @click="toggleTheme" aria-label="Toggle color mode"> <!-- Tombol untuk mengganti tema terang dan gelap -->
                    <template x-if="!dark">
                        <svg xmlns="http://www.w3.org/2000/svg" class="mx-auto" width="20" height="20" viewBox="0 0 24 24">
                            <!-- SVG konten untuk ikon matahari -->
                        </svg>
                    </template>
                    <template x-if="dark">
                        <svg xmlns="http://www.w3.org/2000/svg" class="mx-auto" width="20" height="20" viewBox="0 0 24 24">
                            <!-- SVG konten untuk ikon bulan -->
                        </svg>
                    </template>
                </button>
            </h1>

            <!-- Form login dimulai -->
            <form method="post" action="{{ route('login') }}" enctype="multipart/form-data">
                @csrf  <!-- Menambahkan token CSRF untuk mencegah serangan -->
                
                <div>
                    <label class="block text-sm">
                        <span class="text-gray-700 dark:text-gray-400">Email</span>
                        <!-- Input untuk email -->
                        <input class="block w-full mt-1 text-sm dark:border-gray-600 dark:bg-gray-700 focus:border-purple-400 focus:outline-none focus:shadow-outline-purple dark:text-gray-300 dark:focus:shadow-outline-gray form-input" placeholder="Email" type="email" name="email" value="{{ old('email') }}" required autofocus />
                    </label>
                </div>

                <div>
                    <label class="block mt-4 text-sm">
                        <span class="text-gray-700 dark:text-gray-400">Password</span>
                        <!-- Input untuk password -->
                        <input class="block w-full mt-1 text-sm dark:border-gray-600 dark:bg-gray-700 focus:border-purple-400 focus:outline-none focus:shadow-outline-purple dark:text-gray-300 dark:focus:shadow-outline-gray form-input" placeholder="Password" type="password" name="password" required />
                    </label>
                    <!-- Menampilkan pesan error jika ada kesalahan pada password -->
                    @error('password')
                    <label class="text-error text-xs">{{ $message }}</label>
                    @enderror
                </div>

                <!-- Tombol login -->
                <button type="submit" class="block w-full px-4 py-2 mt-4 text-sm font-medium leading-5 text-center text-white transition-colors duration-150 bg-purple-600 border border-transparent rounded-lg active:bg-purple-600 hover:bg-purple-700 focus:outline-none focus:shadow-outline-purple">
                    Login
                </button>

                <!-- Link untuk lupa password -->
                <a class="text-sm font-medium text-purple-600 dark:text-purple-400 hover:underline" href="{{ route('password.request') }}">Forgot password?</a>
                
                <!-- Link untuk registrasi -->
                <a class="text-sm font-medium text-purple-600 dark:text-purple-400 hover:underline" href="{{ route('register') }}">Register</a>
            </form>
        </div>
    </div>
</div>
@endsection