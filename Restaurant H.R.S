<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>S.R.H. FAMILY RESTAURANT | Digital Menu</title>
    <!-- QR Code Library -->
    <script src="https://cdnjs.cloudflare.com/ajax/libs/qrcodejs/1.0.0/qrcode.min.js"></script>
    <style>
        :root {
            --primary: #d9534f;
            --primary-dark: #c9302c;
            --accent: #f0ad4e;
            --bg: #f8f9fa;
            --card: #ffffff;
            --text: #333333;
            --muted: #666666;
            --veg: #2e7d32;
            --nonveg: #c62828;
        }
        * { box-sizing: border-box; margin: 0; padding: 0; font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; }
        body { background-color: var(--bg); color: var(--text); line-height: 1.6; padding-bottom: 80px; }
        
        /* Header */
        header {
            background: #1a1a1a;
            color: #fff;
            padding: 15px 20px;
            position: sticky;
            top: 0;
            z-index: 1000;
            display: flex;
            justify-content: space-between;
            align-items: center;
            box-shadow: 0 2px 10px rgba(0,0,0,0.2);
        }
        .logo { font-size: 1.2rem; font-weight: bold; color: var(--accent); text-decoration: none; }
        .nav-links a { color: #fff; text-decoration: none; margin-left: 15px; font-size: 0.9rem; }
        
        /* Hero Section */
        .hero {
            background: linear-gradient(rgba(0,0,0,0.65), rgba(0,0,0,0.65)), url('https://images.unsplash.com/photo-1517248135467-4c7edcad34c4?auto=format&fit=crop&w=1200&q=80') center/cover;
            color: white;
            text-align: center;
            padding: 60px 20px;
        }
        .hero h1 { font-size: 2.2rem; margin-bottom: 10px; }
        .hero p { font-size: 1.1rem; margin-bottom: 25px; color: #ddd; }
        .btn-group { display: flex; flex-wrap: wrap; justify-content: center; gap: 10px; }
        .btn {
            padding: 12px 20px;
            border: none;
            border-radius: 6px;
            font-weight: bold;
            text-decoration: none;
            cursor: pointer;
            display: inline-flex;
            align-items: center;
            gap: 8px;
            font-size: 0.95rem;
        }
        .btn-primary { background: var(--primary); color: white; }
        .btn-whatsapp { background: #25D366; color: white; }
        .btn-outline { background: transparent; border: 2px solid white; color: white; }

        /* Container */
        .container { max-width: 1000px; margin: 30px auto; padding: 0 15px; }
        .section-title { text-align: center; margin-bottom: 20px; font-size: 1.8rem; color: #222; }

        /* Filters */
        .filters {
            display: flex;
            flex-wrap: wrap;
            gap: 10px;
            justify-content: center;
            margin-bottom: 20px;
        }
        .search-bar {
            width: 100%;
            max-width: 400px;
            padding: 10px 15px;
            border: 1px solid #ccc;
            border-radius: 25px;
            font-size: 1rem;
        }
        .tab-btn {
            padding: 8px 16px;
            border: 1px solid var(--primary);
            background: white;
            color: var(--primary);
            border-radius: 20px;
            cursor: pointer;
            font-weight: 600;
        }
        .tab-btn.active { background: var(--primary); color: white; }

        /* Menu Grid */
        .menu-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(280px, 1fr));
            gap: 15px;
        }
        .menu-card {
            background: var(--card);
            border-radius: 10px;
            padding: 15px;
            box-shadow: 0 2px 8px rgba(0,0,0,0.08);
            display: flex;
            flex-direction: column;
            justify-content: space-between;
        }
        .item-header { display: flex; justify-content: space-between; align-items: flex-start; margin-bottom: 8px; }
        .item-name { font-weight: bold; font-size: 1.1rem; }
        .badge { font-size: 0.75rem; padding: 2px 6px; border-radius: 4px; color: white; }
        .badge-veg { background: var(--veg); }
        .badge-nonveg { background: var(--nonveg); }
        .item-price { font-weight: bold; color: var(--primary); font-size: 1.1rem; }
        .item-desc { font-size: 0.85rem; color: var(--muted); margin-bottom: 12px; }
        .add-btn {
            width: 100%;
            padding: 8px;
            background: #222;
            color: white;
            border: none;
            border-radius: 6px;
            cursor: pointer;
            font-weight: bold;
        }
        .add-btn:hover { background: var(--primary); }

        /* Cart Bar */
        .cart-bar {
            position: fixed;
            bottom: 0;
            left: 0;
            right: 0;
            background: #1a1a1a;
            color: white;
            padding: 12px 20px;
            display: none;
            justify-content: space-between;
            align-items: center;
            z-index: 1000;
            box-shadow: 0 -2px 10px rgba(0,0,0,0.2);
        }

        /* Map & Reviews & QR Cards */
        .card-box {
            background: white;
            padding: 20px;
            border-radius: 10px;
            box-shadow: 0 2px 8px rgba(0,0,0,0.08);
            margin-bottom: 30px;
        }
        iframe { width: 100%; height: 300px; border: 0; border-radius: 8px; }
        
        /* Review Form */
        .review-form input, .review-form select, .review-form textarea {
            width: 100%;
            padding: 10px;
            margin-bottom: 10px;
            border: 1px solid #ccc;
            border-radius: 6px;
        }
        .review-item { border-bottom: 1px solid #eee; padding: 10px 0; }
        
        /* QR Section */
        .qr-grid { display: flex; flex-wrap: wrap; justify-content: center; gap: 30px; text-align: center; }
        .qr-box { padding: 15px; border: 1px solid #eee; border-radius: 8px; background: #fafafa; }
        .qr-canvas { margin: 10px auto; display: flex; justify-content: center; }

        /* Footer */
        footer {
            background: #1a1a1a;
            color: #ccc;
            text-align: center;
            padding: 25px 15px;
            margin-top: 40px;
        }
        footer a { color: var(--accent); text-decoration: none; margin: 0 10px; }
    </style>
</head>
<body>

<header>
    <a href="#" class="logo">S.R.H. FAMILY RESTAURANT</a>
    <nav class="nav-links">
        <a href="#menu">Menu</a>
        <a href="#location">Location</a>
        <a href="#reviews">Reviews</a>
    </nav>
</header>

<section class="hero">
    <h1>S.R.H. FAMILY RESTAURANT</h1>
    <p>Authentic Indian & Chinese Dishes | Fresh & Hygienic Family Dining</p>
    <div class="btn-group">
        <a href="#menu" class="btn btn-primary">View Menu</a>
        <a href="tel:+917047919619" class="btn btn-outline">Call Now</a>
        <a href="https://wa.me/917047919619" target="_blank" class="btn btn-whatsapp">WhatsApp Order</a>
        <a href="https://www.google.com/maps?q=12.831833,77.691000" target="_blank" class="btn btn-outline">Get Directions</a>
    </div>
</section>

<div class="container" id="menu">
    <h2 class="section-title">Digital Menu</h2>
    
    <div class="filters">
        <input type="text" id="searchInput" class="search-bar" placeholder="Search dishes (e.g., Biryani, Chicken, Paneer)..." onkeyup="renderMenu()">
    </div>
    <div class="filters">
        <button class="tab-btn active" onclick="filterCategory('All', this)">All</button>
        <button class="tab-btn" onclick="filterCategory('Veg', this)">Veg</button>
        <button class="tab-btn" onclick="filterCategory('Non-Veg', this)">Non-Veg</button>
        <button class="tab-btn" onclick="filterCategory('Starters', this)">Starters</button>
        <button class="tab-btn" onclick="filterCategory('Rice', this)">Rice & Biryani</button>
    </div>

    <div class="menu-grid" id="menuGrid"></div>
</div>

<!-- Location Section -->
<div class="container" id="location">
    <div class="card-box">
        <h2 class="section-title">Location & Hours</h2>
        <p style="text-align:center; margin-bottom: 15px;"><strong>Opening Hours:</strong> Open Daily (11:00 AM – 11:00 PM)</p>
        <iframe src="https://maps.google.com/maps?q=12.831833,77.691000&hl=en&z=15&output=embed" allowfullscreen="" loading="lazy"></iframe>
        <div style="text-align:center; margin-top: 15px;">
            <a href="https://www.google.com/maps?q=12.831833,77.691000" target="_blank" class="btn btn-primary">Open in Google Maps</a>
        </div>
    </div>
</div>

<!-- Reviews Section -->
<div class="container" id="reviews">
    <div class="card-box">
        <h2 class="section-title">Customer Reviews</h2>
        <p id="avgRating" style="text-align:center; font-weight:bold; margin-bottom: 15px; color: var(--primary);"></p>
        
        <form class="review-form" id="reviewForm" onsubmit="submitReview(event)">
            <input type="text" id="revName" placeholder="Your Name" required>
            <select id="revRating" required>
                <option value="5">⭐⭐⭐⭐⭐ (5 - Excellent)</option>
                <option value="4">⭐⭐⭐⭐ (4 - Very Good)</option>
                <option value="3">⭐⭐⭐ (3 - Good)</option>
                <option value="2">⭐⭐ (2 - Average)</option>
                <option value="1">⭐ (1 - Poor)</option>
            </select>
            <textarea id="revComment" rows="3" placeholder="Share your experience..." required></textarea>
            <button type="submit" class="btn btn-primary" style="width:100%; justify-content:center;">Submit Review</button>
        </form>

        <div id="reviewList" style="margin-top: 20px;"></div>
    </div>
</div>

<!-- QR Code Section -->
<div class="container">
    <div class="card-box">
        <h2 class="section-title">Scan & Share QR Codes</h2>
        <div class="qr-grid">
            <div class="qr-box">
                <h3>Website QR</h3>
                <div id="qrWebsite" class="qr-canvas"></div>
                <button class="btn btn-primary" onclick="downloadQR('qrWebsite', 'SRH-Website-QR.png')">Download PNG</button>
            </div>
            <div class="qr-box">
                <h3>Digital Menu QR</h3>
                <div id="qrMenu" class="qr-canvas"></div>
                <button class="btn btn-primary" onclick="downloadQR('qrMenu', 'SRH-Menu-QR.png')">Download PNG</button>
            </div>
        </div>
    </div>
</div>

<!-- Floating Cart Bar -->
<div class="cart-bar" id="cartBar">
    <div>
        <strong id="cartCount">0</strong> items | Total: ₹<strong id="cartTotal">0</strong>
    </div>
    <button class="btn btn-whatsapp" onclick="sendWhatsAppOrder()">Order on WhatsApp</button>
</div>

<footer>
    <p><strong>S.R.H. FAMILY RESTAURANT</strong></p>
    <p style="margin: 10px 0;">
        <a href="tel:+917047919619">📞 +91 7047919619</a> |
        <a href="https://wa.me/917047919619" target="_blank">💬 WhatsApp</a> |
        <a href="https://www.google.com/maps?q=12.831833,77.691000" target="_blank">📍 Google Maps</a>
    </p>
    <p style="font-size: 0.85rem;">&copy; 2026 S.R.H. Family Restaurant. All Rights Reserved.</p>
</footer>

<script>
    const menuItems = [
        { id: 1, name: "Chicken Biryani", category: "Rice", type: "Non-Veg", price: 180, desc: "Aromatic basmati rice cooked with spiced chicken & egg." },
        { id: 2, name: "Veg Fried Rice", category: "Rice", type: "Veg", price: 120, desc: "Classic Indo-Chinese fried rice with fresh vegetables." },
        { id: 3, name: "Chicken Chilli Dry", category: "Starters", type: "Non-Veg", price: 190, desc: "Crispy chicken tossed in spicy soy chilli sauce." },
        { id: 4, name: "Paneer Butter Masala", category: "Veg", type: "Veg", price: 170, desc: "Soft paneer cubes in rich creamy tomato gravy." },
        { id: 5, name: "Chicken Curry", category: "Non-Veg", type: "Non-Veg", price: 180, desc: "Homestyle spicy chicken curry." },
        { id: 6, name: "Gobi Manchurian", category: "Starters", type: "Veg", price: 130, desc: "Crispy cauliflower florets in tangy Manchurian sauce." }
    ];

    let currentCategory = "All";
    let cart = {};

    function filterCategory(cat, btn) {
        currentCategory = cat;
        document.querySelectorAll('.tab-btn').forEach(b => b.classList.remove('active'));
        btn.classList.add('active');
        renderMenu();
    }

    function renderMenu() {
        const search = document.getElementById('searchInput').value.toLowerCase();
        const grid = document.getElementById('menuGrid');
        grid.innerHTML = "";

        menuItems.forEach(item => {
            const matchCat = currentCategory === "All" || item.category === currentCategory || item.type === currentCategory;
            const matchSearch = item.name.toLowerCase().includes(search) || item.desc.toLowerCase().includes(search);
            
            if (matchCat && matchSearch) {
                const badgeClass = item.type === "Veg" ? "badge-veg" : "badge-nonveg";
                grid.innerHTML += `
                    <div class="menu-card">
                        <div>
                            <div class="item-header">
                                <span class="item-name">${item.name}</span>
                                <span class="badge ${badgeClass}">${item.type}</span>
                            </div>
                            <div class="item-desc">${item.desc}</div>
                        </div>
                        <div style="display:flex; justify-content:space-between; align-items:center; gap:10px;">
                            <span class="item-price">₹${item.price}</span>
                            <button class="add-btn" onclick="addToCart(${item.id})">+ Add</button>
                        </div>
                    </div>
                `;
            }
        });
    }

    function addToCart(id) {
        cart[id] = (cart[id] || 0) + 1;
        updateCartBar();
    }

    function updateCartBar() {
        let count = 0, total = 0;
        for (let id in cart) {
            const item = menuItems.find(i => i.id == id);
            count += cart[id];
            total += item.price * cart[id];
        }
        document.getElementById('cartCount').innerText = count;
        document.getElementById('cartTotal').innerText = total;
        document.getElementById('cartBar').style.display = count > 0 ? "flex" : "none";
    }

    function sendWhatsAppOrder() {
        let msg = "Hello S.R.H. Family Restaurant, I would like to order:\n\n";
        let total = 0;
        for (let id in cart) {
            const item = menuItems.find(i => i.id == id);
            const sub = item.price * cart[id];
            total += sub;
            msg += `- ${item.name} x ${cart[id]} = ₹${sub}\n`;
        }
        msg += `\nTotal: ₹${total}`;
        window.open(`https://wa.me/917047919619?text=${encodeURIComponent(msg)}`, '_blank');
    }

    // Reviews Logic (localStorage)
    let reviews = JSON.parse(localStorage.getItem('srh_reviews')) || [];

    function submitReview(e) {
        e.preventDefault();
        const name = document.getElementById('revName').value;
        const rating = parseInt(document.getElementById('revRating').value);
        const comment = document.getElementById('revComment').value;
        const date = new Date().toLocaleDateString();

        reviews.unshift({ name, rating, comment, date });
        localStorage.setItem('srh_reviews', JSON.stringify(reviews));
        document.getElementById('reviewForm').reset();
        renderReviews();
    }

    function renderReviews() {
        const list = document.getElementById('reviewList');
        const avgEl = document.getElementById('avgRating');
        if (reviews.length === 0) {
            avgEl.innerText = "Be the first to review us!";
            list.innerHTML = "";
            return;
        }
        const avg = (reviews.reduce((sum, r) => sum + r.rating, 0) / reviews.length).toFixed(1);
        avgEl.innerText = `Average Rating: ⭐ ${avg} / 5 (${reviews.length} reviews)`;
        
        list.innerHTML = reviews.map(r => `
            <div class="review-item">
                <strong>${r.name}</strong> - ${'⭐'.repeat(r.rating)} <small style="color:#888;">(${r.date})</small>
                <p style="margin-top:4px;">${r.comment}</p>
            </div>
        `).join('');
    }

    // QR Code Generation
    window.onload = function() {
        renderMenu();
        renderReviews();
        const baseUrl = window.location.href.split('#')[0];
        new QRCode(document.getElementById("qrWebsite"), { text: baseUrl, width: 150, height: 150 });
        new QRCode(document.getElementById("qrMenu"), { text: baseUrl + "#menu", width: 150, height: 150 });
    };

    function downloadQR(containerId, filename) {
        const canvas = document.querySelector(`#${containerId} canvas`);
        if (canvas) {
            const link = document.createElement('a');
            link.download = filename;
            link.href = canvas.toDataURL("image/png");
            link.click();
        }
    }
</script>
</body>
</html>
