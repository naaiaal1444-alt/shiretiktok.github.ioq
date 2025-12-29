<!DOCTYPE html>
<html lang="ar">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>شراء لايكات تيك توك</title>
    <style>
        * { margin:0; padding:0; box-sizing:border-box; font-family:Arial, sans-serif; }
        body { background:#f5f5f5; color:#333; }
        header { background:#ff0050; color:white; text-align:center; padding:20px; }
        .tiktok-section { text-align:center; padding:20px; }
        .tiktok-section img { width:80px; margin-bottom:10px; }
        .tiktok-section input { padding:10px; width:70%; max-width:300px; margin-bottom:10px; border-radius:5px; border:1px solid #ccc; }
        .tiktok-section button { background:#ff0050; color:white; border:none; padding:10px 15px; border-radius:5px; cursor:pointer; }
        .tiktok-section button:hover { background:#e60046; }
        .hidden { display:none; }
        #products { padding:20px; }
        .product-grid { display:grid; grid-template-columns:repeat(auto-fit,minmax(180px,1fr)); gap:20px; }
        .product-card { background:white; padding:15px; border-radius:10px; text-align:center; box-shadow:0 2px 5px rgba(0,0,0,0.1); transition: transform 0.3s; }
        .product-card:hover { transform:translateY(-5px); }
        .product-card button { background:#ff0050; color:white; border:none; padding:8px 12px; border-radius:5px; cursor:pointer; margin-top:10px; }
        .product-card button:hover { background:#e60046; }
    </style>
</head>
<body>

<header>
    <h1>متجر لايكات تيك توك</h1>
</header>

<section class="tiktok-section">
    <img src="https://i.ibb.co/4VnYh0H/tiktok-logo.png" alt="تيك توك">
    <input type="text" id="videoLink" placeholder="أدخل رابط المقطع">
    <button onclick="showProducts()">عرض المنتجات</button>
</section>

<section id="products" class="hidden">
    <h2>منتجات لايكات تيك توك</h2>
    <div class="product-grid">
        <div class="product-card">
            <h3>30 لايك</h3>
            <p>السعر: 2 ريال</p>
            <button onclick="buy('30 لايك', 2)">اشتري الآن</button>
        </div>
        <div class="product-card">
            <h3>60 لايك</h3>
            <p>السعر: 4 ريال</p>
            <button onclick="buy('60 لايك', 4)">اشتري الآن</button>
        </div>
        <div class="product-card">
            <h3>120 لايك</h3>
            <p>السعر: 8 ريال</p>
            <button onclick="buy('120 لايك', 8)">اشتري الآن</button>
        </div>
        <div class="product-card">
            <h3>180 لايك</h3>
            <p>السعر: 15 ريال</p>
            <button onclick="buy('180 لايك', 15)">اشتري الآن</button>
        </div>
        <div class="product-card">
            <h3>700 لايك</h3>
            <p>السعر: 50 ريال</p>
            <button onclick="buy('700 لايك', 50)">اشتري الآن</button>
        </div>
        <div class="product-card">
            <h3>1000 لايك</h3>
            <p>السعر: 150 ريال</p>
            <button onclick="buy('1000 لايك', 150)">اشتري الآن</button>
        </div>
    </div>
</section>

<script>
function showProducts() {
    const videoLink = document.getElementById('videoLink').value.trim();
    if(videoLink === "") {
        alert("رجاءً أدخل رابط المقطع أولاً!");
        return;
    }
    document.getElementById('products').classList.remove('hidden');
}

function buy(product, price) {
    const videoLink = document.getElementById('videoLink').value.trim();
    if(videoLink === "") {
        alert("حدث خطأ، الرجاء إدخال رابط المقطع أولاً!");
        return;
    }

    const message = `السلام عليكم، تم اختيار ${product} بسعر ${price} ريال.\nرابط المقطع: ${videoLink}\nالرجاء إتمام الطلب.`;
    const whatsappNumber = "0536224494";
    const url = `https://wa.me/${whatsappNumber}?text=${encodeURIComponent(message)}`;
    window.open(url, "_blank");
}
</script>

</body>
</html>
