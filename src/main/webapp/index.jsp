<!doctype html>

<html lang="en">

<head>
<meta charset="utf-8" />
<meta name="viewport" content="width=device-width,initial-scale=1" />
<title>NexusShop — Modern UI</title>

<link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600&family=Poppins:wght@600;700&display=swap" rel="stylesheet">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

<style>

/* 🌈 ROOT */
:root {
    --bg: #f4f7fb;
    --primary: #0f172a;
    --accent: #6366f1;
    --accent2: #22d3ee;
    --card: rgba(255,255,255,0.75);
    --muted: #64748b;
    --radius: 16px;
}

body {
    margin: 0;
    font-family: Inter, sans-serif;
    background: linear-gradient(135deg,#eef2ff,#f8fafc);
    color: var(--primary);
}

/* 🧊 HEADER */
header {
    position: sticky;
    top:0;
    background: rgba(255,255,255,0.6);
    backdrop-filter: blur(12px);
    padding: 12px 20px;
    display:flex;
    justify-content:space-between;
    align-items:center;
}

.brand {
    font-family:Poppins;
    font-size:22px;
    font-weight:700;
}

.search input {
    padding:10px;
    border-radius:20px;
    border:none;
    width:220px;
}

/* 🚀 HERO */
.hero {
    text-align:center;
    padding:80px 20px;
    color:white;
    background:
    linear-gradient(120deg, rgba(99,102,241,0.8), rgba(34,211,238,0.7)),
    url('https://images.unsplash.com/photo-1555529669-e69e7aa0ba9a?auto=format&fit=crop&w=1400&q=80');
    background-size:cover;
}

.hero h1 {
    font-size:50px;
}

.btn {
    padding:12px 20px;
    border:none;
    border-radius:30px;
    cursor:pointer;
    margin:5px;
}

.btn-primary {
    background:linear-gradient(135deg,var(--accent),var(--accent2));
    color:white;
}

/* 🧱 GRID */
.grid {
    display:grid;
    gap:20px;
    padding:40px;
}

.categories { grid-template-columns:repeat(auto-fit,minmax(150px,1fr)); }
.products { grid-template-columns:repeat(auto-fit,minmax(250px,1fr)); }

/* 🧊 CARD */
.cat-card, .product {
    background:var(--card);
    backdrop-filter:blur(12px);
    border-radius:var(--radius);
    padding:15px;
    transition:0.3s;
}

.cat-card:hover, .product:hover {
    transform:translateY(-10px);
    box-shadow:0 20px 40px rgba(0,0,0,0.15);
}

/* 🛍 PRODUCT */
.product img {
    width:100%;
    height:200px;
    object-fit:cover;
    border-radius:12px;
    transition:0.3s;
}

.product:hover img {
    transform:scale(1.05);
}

.product-footer {
    margin-top:10px;
    display:flex;
    gap:10px;
}

.add-btn {
    flex:1;
    padding:10px;
    border:none;
    border-radius:10px;
    background:linear-gradient(135deg,#6366f1,#22d3ee);
    color:white;
    cursor:pointer;
}

/* 💎 DEAL */
.deal {
    margin:40px;
    padding:30px;
    border-radius:20px;
    color:white;
    background:linear-gradient(135deg,#0f172a,#1e293b);
}

/* 💌 NEWSLETTER */
.newsletter {
    margin:40px;
    padding:30px;
    text-align:center;
    border-radius:20px;
    color:white;
    background:linear-gradient(135deg,#6366f1,#22d3ee);
}

/* 📱 RESPONSIVE */
@media(max-width:600px){
    .hero h1{font-size:30px;}
}

</style>

</head>

<body>

<header>
    <div class="brand">NexusShop</div>
    <div class="search">
        <input id="searchInput" placeholder="Search...">
    </div>
</header>

<section class="hero">
    <h1>Premium Shopping Experience</h1>
    <p>Modern UI with smooth animations</p>
    <button class="btn btn-primary">Shop Now</button>
</section>

<section>
    <div class="grid categories" id="categories"></div>
</section>

<section>
    <div class="grid products" id="products"></div>
</section>

<section class="deal">
    <h2>🔥 Flash Sale</h2>
    <p>MacBook Air M2 — Only $999</p>
</section>

<section class="newsletter">
    <h2>Subscribe</h2>
    <input placeholder="Enter email">
    <button class="btn btn-primary">Join</button>
</section>

<script>

/* DATA */
const categories = ["Phones","Laptops","Shoes","Accessories"];

const products = [
{title:"iPhone 14",price:999,img:"https://images.unsplash.com/photo-1601784551446-20c9e07cdbdb"},
{title:"MacBook",price:1999,img:"https://images.unsplash.com/photo-1593642632823"},
{title:"Nike Shoes",price:150,img:"https://images.unsplash.com/photo-1542291026"},
{title:"Headphones",price:300,img:"https://images.unsplash.com/photo-1518441902117"}
];

/* RENDER */
const catEl = document.getElementById("categories");
categories.forEach(c=>{
    catEl.innerHTML += `<div class="cat-card">${c}</div>`;
});

const prodEl = document.getElementById("products");
products.forEach(p=>{
    prodEl.innerHTML += `
    <div class="product">
        <img src="${p.img}">
        <h4>${p.title}</h4>
        <p>$${p.price}</p>
        <div class="product-footer">
            <button class="add-btn">Add</button>
        </div>
    </div>`;
});

</script>

</body>
</html>
