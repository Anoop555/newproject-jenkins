<!doctype html>
<html lang="en">
<head>
<meta charset="utf-8" />
<meta name="viewport" content="width=device-width,initial-scale=1" />
<title>CSK Store — Whistle Podu 💛</title>

<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@600;700&family=Inter:wght@400;500;600&display=swap" rel="stylesheet">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

<style>
:root {
    --bg: #fff8e1;
    --primary: #fdd835;
    --accent: #1e88e5;
    --muted: #6d6d6d;
    --card: #ffffff;
    --surface: #fffde7;
}

body {
    margin:0;
    font-family: Inter;
    background: linear-gradient(135deg,#fffde7,#fff176);
}

/* HEADER */
header {
    background: var(--primary);
    padding:15px;
}
.brand {
    font-family:Poppins;
    font-size:22px;
    font-weight:700;
}
.accent { color: var(--accent); }

/* HERO */
.hero {
    text-align:center;
    color:white;
    padding:80px 20px;
    background:
    linear-gradient(rgba(0,0,0,.6),rgba(0,0,0,.6)),
    url('https://wallpapercave.com/wp/wp3995808.jpg') center/cover;
}
.hero h1 { font-size:40px; }

/* BUTTON */
.btn {
    padding:10px 18px;
    border-radius:20px;
    border:0;
    cursor:pointer;
}
.btn-primary {
    background: var(--primary);
    color:#000;
}

/* GRID */
.grid { display:grid; gap:20px; padding:20px; }
.products { grid-template-columns:repeat(4,1fr); }

/* PRODUCT */
.product {
    background:white;
    border-radius:10px;
    overflow:hidden;
}
.product img { width:100%; height:200px; object-fit:cover; }
.product-body { padding:10px; }

.add-btn {
    background: var(--accent);
    color:white;
    border:0;
    width:100%;
    padding:10px;
}

/* FOOTER */
footer {
    text-align:center;
    padding:20px;
}
</style>
</head>

<body>

<header>
<div class="brand">CSK <span class="accent">Store 🦁</span></div>
</header>

<section class="hero">
<h1>Whistle Podu! 💛</h1>
<p>Official Chennai Super Kings Fan Store</p>
<button class="btn btn-primary">Shop Now</button>
</section>

<section>
<h2 style="text-align:center;">CSK Merchandise</h2>
<div class="grid products" id="productsGrid"></div>
</section>

<footer>
<h3>Join the Yellow Army 💛</h3>
<p>Exclusive CSK merchandise & updates</p>
</footer>

<script>
const PRODUCTS = [
{
id:1,
title:'CSK Jersey 2025',
price:1499,
img:'https://wallpapercave.com/wp/wp3995808.jpg'
},
{
id:2,
title:'MS Dhoni Jersey',
price:1999,
img:'https://wallpapercave.com/wp/wp4056410.jpg'
},
{
id:3,
title:'CSK Cap',
price:499,
img:'https://m.media-amazon.com/images/I/71CSKCap.jpg'
},
{
id:4,
title:'Yellow Army Flag',
price:299,
img:'https://wallpapercave.com/wp/wp3995807.jpg'
}
];

const grid = document.getElementById('productsGrid');

function renderProducts(){
grid.innerHTML='';
PRODUCTS.forEach(p=>{
grid.innerHTML+=`
<div class="product">
<img src="${p.img}">
<div class="product-body">
<h4>${p.title}</h4>
<p>₹${p.price}</p>
<button class="add-btn">Add to Cart</button>
</div>
</div>
`;
});
}

renderProducts();
</script>

</body>
</html>
