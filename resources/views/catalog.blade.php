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
    <!-- Header -->
    <header class="flex flex-wrap sm:justify-start sm:flex-nowrap w-full bg-yellow-800 text-sm py-4">
        <nav class="max-w-[85rem] w-full mx-auto px-4 sm:flex sm:items-center sm:justify-start" aria-label="Global">
        
            <div class="flex items-center justify-start">
                <a class="inline-flex items-center gap-x-2 text-xl text-white font-semibold" href="/">
                    <img class="w-12 h-auto" src="assets/images/hadi-kitchen.png" alt="Logo">
                    Salad Bar by Hadi Kitchen
                </a>
            </div>
        </nav>
    </header>
    <!-- End Header -->
    
    <main class=" px-5">
        
    <div class="p-4 grid grid-cols-2 gap-4 md:grid-cols-3 md:p-6 xl:grid-cols-3 xl:p-8">
            @foreach ($products as $product)
                <!-- Card -->
                <div class="flex flex-col bg-yellow-800 border shadow-sm rounded-xl p-3 space-y-3">
                    <a href="{{ route('product.detail', ['id' => $product->id]) }}">
                        <div class="h-15">
                            <img class="w-full h-full rounded-t-xl object-contain" src="{{ url('storage/' . $product->image) }}" alt="Image Description">
                        </div>
                    </a>
                    <div>
                        <h3 class="text-sm font-semibold text-white truncate">
                            {{ $product->name }}
                        </h3>
                        <div class="mt-1 flex justify-between items-center">
                            <span class="text-sm font-semibold text-white">
                                Rp{{ number_format($product->price, 2, ',', '.') }}
                            </span>
                            <a class="py-2 px-3 inline-flex justify-center items-center gap-x-2 text-xs font-extrabold rounded-lg border border-transparent bg-amber-600 text-white hover:bg-amber-500 focus:outline-none disabled:pointer-events-none" href="{{ route('product.detail', ['id' => $product->id]) }}">
                                Detail
                            </a>
                        </div>
                    </div>
                </div>
                <!-- End Card -->
            @endforeach
        </div>
        
    </main>

    <!-- Footer -->
    <footer class="py-8 text-center text-sm text-black dark:text-black/70">
        <strong><i>Hadi Kitchen</i></strong>
    </footer>
    <!-- End Footer -->

    <script src="./node_modules/preline/dist/preline.js"></script>
    
</body>
</html>