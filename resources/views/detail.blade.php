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

    <!-- Detail Product -->
    <div class="h-screen w-screen flex">
        <!-- Text Section -->
        <div class="w-full md:w-1/2 h-full flex items-center justify-start p-8">
            <div>
                <!-- Product Name -->
                <h1 class="text-4xl text-amber-950 font-bold mb-4">
                    {{ $products->name }}
                </h1>
                
                <!-- Product Description -->
                <p class="text-amber-950 leading-relaxed mb-4">
                    {{ $products->description }}
                </p>
                
                <!-- Product Price (Optional) -->
                <p class="text-xl text-amber-950 font-semibold mb-6">
                    Rp{{ number_format($products->price, 2, ',', '.') }}
                </p>

                <!-- Button to go to catalog page -->
                <a href="/catalog-page" class="px-6 py-2 bg-amber-800 text-white font-semibold rounded-md hover:bg-amber-700 transition">
                    Back
                </a>
            </div>
        </div>

        <!-- Image Section -->
        <div class="w-full md:w-1/2 h-screen">
            <img src="{{ url('storage/' .$products->image) }}" alt="Product Image" class="w-full h-full object-cover">
        </div>
    </div>

    <script src="{{ asset('preline.js') }}"></script>

</body>
</html>