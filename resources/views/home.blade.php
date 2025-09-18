<!DOCTYPE html>
<html lang="{{ str_replace('_', '-', app()->getLocale()) }}">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    @vite('resources/css/app.css')

    <title>{{ config('app.name', 'Laravel') }}</title>

    <!-- Fonts -->
    <link rel="preconnect" href="https://fonts.bunny.net">
    <link href="https://fonts.bunny.net/css?family=figtree:400,600&display=swap" rel="stylesheet" />

    
</head>
<body class="selection:bg-stone-500 selection:text-white bg-amber-300">

<div class="h-screen w-screen flex">
    <!-- Text Section -->
    <div class="w-full md:w-1/2 h-full flex items-center justify-center p-8">
        <div>
            <a href="login"><h1 class="text-4xl text-amber-950 font-bold mb-4">WRAP - !</h1><a>
            @if (Route::has('login'))
                @auth
                    <a
                        href="{{ url('/dashboard') }}"
                        class="rounded-md px-3 py-2 text-black ring-1 ring-transparent transition hover:text-black/70 focus:outline-none focus-visible:ring-[#FF2D20] dark:text-black dark:hover:text-white/80 dark:focus-visible:ring-white"
                    >
                        Dashboard
                    </a>
                @else
                    <a
                        href="{{ route('login') }}"
                        class="rounded-md px-3 py-2 text-black ring-1 ring-transparent transition hover:text-black/70 focus:outline-none focus-visible:ring-[#FF2D20] dark:text-black dark:hover:text-black/80 dark:focus-visible:ring-white"
                    >
                    </a>

                    @if (Route::has('register'))
                        <a
                            href="{{ route('register') }}"
                            class="rounded-md px-3 py-2 text-black ring-1 ring-transparent transition hover:text-black/70 focus:outline-none focus-visible:ring-[#FF2D20] dark:text-black dark:hover:text-black/80 dark:focus-visible:ring-white"
                        >
                        </a>
                    @endif
                @endauth
            @endif
            <p class="text-amber-950 leading-relaxed mb-4">
                A progression of rare and beautiful ingredients where texture, flavour and harmony is paramount.
                Delve into the Wrap dining experience with Salad Bar's 
                <a href="/catalog-page" class="text-black underline">Menu</a> and with us <b>"Skip the diet, just eat healthy"</b>
            </p>
            
            <a href="/catalog-page" class="px-6 py-2 bg-amber-800 text-white font-semibold rounded-md hover:bg-amber-700 transition">
                LET'S GO
            </a>
        </div>
    </div>
    <!-- Image Section -->
    <div class="w-full md:w-1/2 h-screen">
        <img src="assets/images/salad.jpeg" alt="Dish Image" class="w-full h-full object-cover">
    </div>
</div>

    <script src="{{ asset('preline.js') }}"></script>

</body>
</html>