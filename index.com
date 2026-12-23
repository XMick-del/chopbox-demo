<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8" />
<meta name="viewport" content="width=device-width, initial-scale=1, viewport-fit=cover" />
<meta name="theme-color" content="#E11D48" />
<title>ChopBox Naija — Order Online</title>
<style>
/* ═══════════════════ BASE ═══════════════════ */
:root{
  --accent:#E11D48;
  --ink:#111827;
  --muted:#6B7280;
  --soft:#9CA3AF;
  --line:#E5E7EB;
  --bg:#F9FAFB;
}
*,*::before,*::after{box-sizing:border-box;-webkit-tap-highlight-color:transparent;}
html,body{margin:0;padding:0;}
body{
  font-family:-apple-system,BlinkMacSystemFont,"Segoe UI",Roboto,Helvetica,Arial,sans-serif;
  background:var(--bg);color:var(--ink);
  -webkit-font-smoothing:antialiased;
  padding-bottom:110px;
}
button{font-family:inherit;}
input,select,textarea{font-family:inherit;font-size:16px;} /* prevents iOS zoom */
img{display:block;}
.hidden{display:none !important;}

/* ═══════════════════ HEADER ═══════════════════ */
.header{
  position:sticky;top:0;z-index:30;
  background:rgba(255,255,255,.96);
  -webkit-backdrop-filter:saturate(180%) blur(12px);
  backdrop-filter:saturate(180%) blur(12px);
  border-bottom:1px solid var(--line);
}
.wrap{max-width:640px;margin:0 auto;}
.brand-row{display:flex;align-items:center;gap:12px;padding:12px 16px 8px;}
.brand-logo{
  width:40px;height:40px;border-radius:14px;background:var(--accent);color:#fff;
  display:grid;place-items:center;font-weight:900;font-size:18px;flex:0 0 auto;
}
.brand-name{
  font-weight:800;font-size:17px;line-height:1.2;margin:0;
  overflow:hidden;text-overflow:ellipsis;white-space:nowrap;
}
.brand-tag{
  font-size:11px;color:var(--muted);margin:0;
  overflow:hidden;text-overflow:ellipsis;white-space:nowrap;
}
.search-wrap{position:relative;padding:0 16px 10px;}
.search-ico{
  position:absolute;left:28px;top:50%;transform:translateY(-50%);
  font-size:14px;color:var(--soft);pointer-events:none;line-height:1;
}
.search{
  width:100%;border:1px solid var(--line);background:#F3F4F6;
  border-radius:16px;padding:11px 14px 11px 36px;font-size:14px;
  outline:none;transition:border-color .15s,background .15s;
}
.search:focus{border-color:var(--accent);background:#fff;}

/* category pills */
.pills{
  display:flex;gap:8px;overflow-x:auto;padding:0 16px 12px;
  scrollbar-width:none;-ms-overflow-style:none;
}
.pills::-webkit-scrollbar{display:none;}
.pill{
  flex:0 0 auto;border:1px solid var(--line);background:#fff;color:#4B5563;
  font-size:13px;font-weight:600;padding:7px 14px;border-radius:999px;
  cursor:pointer;white-space:nowrap;transition:all .15s;
}
.pill.on{background:var(--accent);color:#fff;border-color:transparent;box-shadow:0 2px 8px rgba(0,0,0,.12);}

/* ═══════════════════ PRODUCT GRID ═══════════════════ */
.grid{display:grid;grid-template-columns:repeat(2,1fr);gap:12px;padding:16px;}
@media(min-width:560px){.grid{grid-template-columns:repeat(3,1fr);}}

.card{
  background:#fff;border:1px solid #F1F2F4;border-radius:18px;overflow:hidden;
  display:flex;flex-direction:column;
  box-shadow:0 1px 3px rgba(0,0,0,.06);
}
.thumb{
  position:relative;aspect-ratio:1/1;background:#F3F4F6;
  display:grid;place-items:center;font-size:52px;line-height:1;
}
.thumb img{width:100%;height:100%;object-fit:cover;}
.soldout{position:absolute;inset:0;background:rgba(255,255,255,.75);display:grid;place-items:center;}
.soldout span{
  font-size:10px;font-weight:800;letter-spacing:.08em;text-transform:uppercase;
  color:var(--muted);background:#fff;padding:5px 10px;border-radius:999px;
}
.card-body{padding:12px;display:flex;flex-direction:column;flex:1;}
.p-name{
  font-size:13px;font-weight:700;line-height:1.35;margin:0;
  display:-webkit-box;-webkit-line-clamp:2;-webkit-box-orient:vertical;overflow:hidden;
}
.p-desc{
  font-size:11px;color:var(--muted);line-height:1.35;margin:6px 0 0;flex:1;
  display:-webkit-box;-webkit-line-clamp:2;-webkit-box-orient:vertical;overflow:hidden;
}
.p-row{display:flex;align-items:center;justify-content:space-between;gap:8px;margin-top:10px;}
.p-price{font-size:15px;font-weight:800;white-space:nowrap;}
.soldout-txt{font-size:10px;font-weight:800;color:#9CA3AF;text-transform:uppercase;letter-spacing:.05em;}

.add-btn{
  width:32px;height:32px;border-radius:999px;background:var(--accent);color:#fff;
  border:0;font-size:19px;font-weight:700;line-height:1;cursor:pointer;
  display:grid;place-items:center;transition:transform .1s;
}
.add-btn:active{transform:scale(.88);}
.qty{display:flex;align-items:center;gap:6px;}
.qty-btn{
  width:28px;height:28px;border-radius:999px;border:0;font-size:16px;font-weight:700;
  line-height:1;cursor:pointer;display:grid;place-items:center;
  background:#F3F4F6;color:#374151;transition:transform .1s;
}
.qty-btn.plus{background:var(--accent);color:#fff;}
.qty-btn:active{transform:scale(.88);}
.qty-val{width:16px;text-align:center;font-size:13px;font-weight:800;}

/* empty + footnote */
.empty{padding:80px 16px;text-align:center;}
.empty-emoji{font-size:44px;margin:0 0 12px;line-height:1;}
.empty-title{font-weight:800;font-size:15px;color:#374151;margin:0;}
.empty-sub{font-size:13px;color:var(--soft);margin:6px 0 0;}
.footnote{text-align:center;font-size:11px;color:#D1D5DB;margin:32px 0 8px;}

/* ═══════════════════ STICKY CART BAR ═══════════════════ */
.cart-bar{
  position:fixed;left:0;right:0;bottom:0;z-index:40;
  padding:8px 16px;padding-bottom:calc(16px + env(safe-area-inset-bottom));
  transform:translateY(120%);transition:transform .3s cubic-bezier(.22,1,.36,1);
  pointer-events:none;
}
.cart-bar.show{transform:translateY(0);pointer-events:auto;}
.cart-inner{
  max-width:640px;margin:0 auto;background:#111827;color:#fff;
  border-radius:20px;padding:12px 16px;display:flex;align-items:center;gap:12px;
  box-shadow:0 12px 30px rgba(0,0,0,.28);
}
.cart-icon{
  position:relative;width:40px;height:40px;border-radius:14px;
  background:rgba(255,255,255,.1);display:grid;place-items:center;
  font-size:18px;flex:0 0 auto;line-height:1;
}
.cart-badge{
  position:absolute;top:-6px;right:-6px;min-width:19px;height:19px;border-radius:999px;
  background:var(--accent);font-size:10px;font-weight:700;
  display:grid;place-items:center;padding:0 5px;
}
.cart-meta{flex:1;min-width:0;}
.cart-label{
  font-size:10px;text-transform:uppercase;letter-spacing:.06em;
  color:rgba(255,255,255,.5);font-weight:700;margin:0;
}
.cart-total{font-size:16px;font-weight:800;margin:2px 0 0;}
.btn-checkout{
  background:var(--accent);color:#fff;border:0;font-size:14px;font-weight:700;
  padding:11px 20px;border-radius:14px;cursor:pointer;transition:transform .1s;
}
.btn-checkout:active{transform:scale(.95);}

/* ═══════════════════ MODAL ═══════════════════ */
.overlay{
  position:fixed;inset:0;z-index:50;
  visibility:hidden;opacity:0;
  transition:opacity .25s,visibility .25s;
}
.overlay.open{visibility:visible;opacity:1;}
.backdrop{position:absolute;inset:0;background:rgba(0,0,0,.5);}
.sheet{
  position:absolute;bottom:0;left:0;right:0;background:#fff;
  border-radius:24px 24px 0 0;max-height:93vh;overflow-y:auto;
  transform:translateY(100%);transition:transform .32s cubic-bezier(.22,1,.36,1);
  -webkit-overflow-scrolling:touch;
}
.overlay.open .sheet{transform:translateY(0);}
.sheet-head{
  position:sticky;top:0;z-index:2;background:#fff;
  padding:12px 20px;border-bottom:1px solid #F3F4F6;
  border-radius:24px 24px 0 0;
}
.grabber{width:40px;height:4px;border-radius:999px;background:#E5E7EB;margin:0 auto 12px;}
.sheet-title-row{display:flex;align-items:center;justify-content:space-between;}
.sheet-title{font-size:17px;font-weight:800;margin:0;}
.close-btn{
  width:36px;height:36px;border-radius:999px;background:#F3F4F6;border:0;
  color:#6B7280;font-size:14px;font-weight:700;cursor:pointer;line-height:1;
}
.sheet-body{padding:16px 20px 32px;display:flex;flex-direction:column;gap:20px;}

.sec-label{
  font-size:11px;font-weight:800;letter-spacing:.08em;text-transform:uppercase;
  color:var(--soft);margin:0 0 8px;
}

/* checkout item rows */
.ci-row{
  display:flex;align-items:center;gap:10px;
  padding:10px 0;border-bottom:1px solid #F3F4F6;
}
.ci-row:last-child{border-bottom:0;}
.ci-thumb{
  width:32px;height:32px;border-radius:10px;display:grid;place-items:center;
  font-size:16px;flex:0 0 auto;line-height:1;
}
.ci-meta{flex:1;min-width:0;}
.ci-name{font-size:13px;font-weight:600;margin:0;overflow:hidden;text-overflow:ellipsis;white-space:nowrap;}
.ci-sub{font-size:11px;color:var(--muted);margin:2px 0 0;}
.ci-price{font-size:13px;font-weight:700;white-space:nowrap;}
.ci-ctrl{display:flex;align-items:center;gap:5px;flex:0 0 auto;}
.ci-ctrl button{
  width:24px;height:24px;border-radius:999px;border:0;font-size:14px;font-weight:700;
  line-height:1;cursor:pointer;display:grid;place-items:center;transition:transform .1s;
}
.ci-ctrl button:active{transform:scale(.88);}
.ci-dec{background:#F3F4F6;color:#374151;}
.ci-add{background:var(--accent);color:#fff;}

/* form fields */
.field{margin-bottom:12px;}
.field:last-child{margin-bottom:0;}
.field-label{display:block;font-size:12px;font-weight:600;color:#4B5563;margin-bottom:6px;}
.input,.select,.textarea{
  width:100%;border:1px solid var(--line);background:#F9FAFB;
  border-radius:14px;padding:12px 14px;font-size:15px;color:var(--ink);
  outline:none;transition:border-color .15s,background .15s;
}
.input:focus,.select:focus,.textarea:focus{border-color:var(--accent);background:#fff;}
.textarea{resize:none;min-height:66px;line-height:1.45;}
.select{
  appearance:none;-webkit-appearance:none;padding-right:38px;cursor:pointer;
  background-image:url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='12' height='8' viewBox='0 0 12 8'%3E%3Cpath d='M1 1l5 5 5-5' stroke='%236B7280' stroke-width='2' fill='none' stroke-linecap='round'/%3E%3C/svg%3E");
  background-repeat:no-repeat;background-position:right 14px center;
}

/* payment buttons */
.pay-grid{display:grid;grid-template-columns:1fr 1fr;gap:8px;}
.pay-btn{
  border:2px solid #E5E7EB;background:#fff;border-radius:14px;padding:12px;
  font-size:13px;font-weight:700;text-align:left;cursor:pointer;
  line-height:1.4;color:var(--ink);transition:all .15s;
}

/* bank panel */
.bank-panel{background:#F9FAFB;border:1px solid var(--line);border-radius:18px;padding:16px;margin-top:12px;}
.bank-label{font-size:10px;font-weight:800;letter-spacing:.08em;text-transform:uppercase;color:var(--soft);margin:0;}
.bank-name{font-size:14px;font-weight:700;margin:6px 0 0;}
.bank-acctname{font-size:13px;color:var(--muted);margin:2px 0 0;}
.bank-row{display:flex;align-items:center;justify-content:space-between;gap:12px;margin-top:10px;}
.bank-num{font-size:20px;font-weight:800;letter-spacing:.08em;}
.copy-btn{
  flex:0 0 auto;border:0;border-radius:12px;background:var(--accent);color:#fff;
  font-size:11px;font-weight:700;padding:9px 12px;cursor:pointer;transition:transform .1s;
}
.copy-btn:active{transform:scale(.94);}
.bank-note{font-size:11px;color:#6B7280;line-height:1.45;margin:10px 0 0;}

/* totals */
.totals{background:#F9FAFB;border-radius:18px;padding:16px;display:flex;flex-direction:column;gap:8px;font-size:14px;}
.totals-row{display:flex;justify-content:space-between;align-items:center;}
.totals-row .k{color:var(--muted);}
.totals-row .v{font-weight:600;}
.totals-row.grand{border-top:1px solid var(--line);padding-top:10px;margin-top:4px;}
.totals-row.grand .k{font-weight:800;color:var(--ink);}
.totals-row.grand .v{font-weight:800;color:var(--accent);font-size:17px;}

/* big buttons */
.btn-primary{
  width:100%;border:0;border-radius:18px;background:var(--accent);color:#fff;
  font-size:15px;font-weight:800;padding:16px;cursor:pointer;
  box-shadow:0 8px 20px rgba(0,0,0,.12);transition:transform .1s;
}
.btn-primary:active{transform:scale(.98);}
.btn-outline{
  width:100%;border:2px solid var(--accent);background:#fff;color:var(--accent);
  border-radius:18px;font-size:14px;font-weight:700;padding:14px;cursor:pointer;
  transition:transform .1s;
}
.btn-outline:active{transform:scale(.98);}

/* receipt */
.receipt-sec{display:flex;flex-direction:column;gap:12px;padding-bottom:8px;}
.receipt-img{width:100%;border-radius:18px;border:1px solid var(--line);}
.wa-fallback{
  display:block;text-align:center;font-size:13px;color:var(--muted);
  text-decoration:underline;padding:4px 0;
}

/* ═══════════════════ TOAST ═══════════════════ */
.toast{
  position:fixed;top:16px;left:50%;transform:translate(-50%,-8px);z-index:60;
  background:#111827;color:#fff;font-size:13px;font-weight:600;
  padding:10px 18px;border-radius:999px;white-space:nowrap;
  box-shadow:0 10px 25px rgba(0,0,0,.25);
  opacity:0;transition:opacity .2s,transform .2s;pointer-events:none;
}
.toast.show{opacity:1;transform:translate(-50%,0);}
</style>
</head>
<body>

<!-- ══════════════ HEADER ══════════════ -->
<header class="header">
  <div class="wrap">
    <div class="brand-row">
      <div class="brand-logo" id="brandInitial">C</div>
      <div style="min-width:0">
        <h1 class="brand-name" id="brandName">Brand</h1>
        <p class="brand-tag" id="tagline">Tagline</p>
      </div>
    </div>

    <div class="search-wrap">
      <span class="search-ico">🔍</span>
      <input id="search" class="search" type="search" placeholder="Search menu…" />
    </div>

    <div id="catPills" class="pills"></div>
  </div>
</header>

<!-- ══════════════ PRODUCT GRID ══════════════ -->
<main class="wrap">
  <div id="grid" class="grid"></div>

  <div id="emptyState" class="empty hidden">
    <p class="empty-emoji">🍽️</p>
    <p class="empty-title">Nothing found</p>
    <p class="empty-sub">Try another category or search word.</p>
  </div>

  <p class="footnote">Powered by <span id="footBrand">ChopBox</span> · Order in 3 taps</p>
</main>

<!-- ══════════════ STICKY CART BAR ══════════════ -->
<div id="cartBar" class="cart-bar">
  <div class="cart-inner">
    <div class="cart-icon">
      🛒
      <span id="cartCount" class="cart-badge">0</span>
    </div>
    <div class="cart-meta">
      <p class="cart-label">Total</p>
      <p id="cartTotal" class="cart-total">₦0</p>
    </div>
    <button id="openCheckout" class="btn-checkout">Checkout</button>
  </div>
</div>

<!-- ══════════════ CHECKOUT MODAL ══════════════ -->
<div id="checkoutOverlay" class="overlay">
  <div id="checkoutBackdrop" class="backdrop"></div>

  <div id="checkoutPanel" class="sheet">
    <div class="sheet-head">
      <div class="grabber"></div>
      <div class="sheet-title-row">
        <h2 class="sheet-title">Checkout</h2>
        <button id="closeCheckout" class="close-btn">✕</button>
      </div>
    </div>

    <div class="sheet-body">

      <!-- Order items -->
      <section>
        <p class="sec-label">Your Order</p>
        <div id="checkoutItems"></div>
      </section>

      <!-- Customer details -->
      <section>
        <p class="sec-label">Delivery Details</p>

        <div class="field">
          <label class="field-label" for="fName">Full Name *</label>
          <input id="fName" class="input" type="text" autocomplete="name" placeholder="e.g. Ada Obi" />
        </div>

        <div class="field">
          <label class="field-label" for="fPhone">Phone Number *</label>
          <input id="fPhone" class="input" type="tel" inputmode="tel" autocomplete="tel" placeholder="e.g. 0803 123 4567" />
        </div>

        <div class="field">
          <label class="field-label" for="fAddress">Delivery Address</label>
          <textarea id="fAddress" class="textarea" rows="2" placeholder="House number, street, landmark…"></textarea>
        </div>

        <div class="field">
          <label class="field-label" for="fZone">Delivery Zone *</label>
          <select id="fZone" class="select"></select>
        </div>
      </section>

      <!-- Payment -->
      <section>
        <p class="sec-label">Payment Method</p>

        <div class="pay-grid">
          <button class="pay-btn" data-pay="Bank Transfer">🏦<br>Bank Transfer</button>
          <button class="pay-btn" data-pay="Pay on Delivery">🚚<br>Pay on Delivery</button>
        </div>

        <div id="bankPanel" class="bank-panel">
          <p class="bank-label">Transfer To</p>
          <p id="bankName" class="bank-name"></p>
          <p id="acctName" class="bank-acctname"></p>
          <div class="bank-row">
            <span id="acctNum" class="bank-num"></span>
            <button id="copyAcct" class="copy-btn">Copy Account Number</button>
          </div>
          <p class="bank-note">Send payment, then share your receipt on WhatsApp so we can confirm your order.</p>
        </div>
      </section>

      <!-- Totals -->
      <section class="totals">
        <div class="totals-row">
          <span class="k">Subtotal</span>
          <span id="sumSubtotal" class="v">₦0</span>
        </div>
        <div class="totals-row">
          <span class="k">Delivery</span>
          <span id="sumDelivery" class="v">₦0</span>
        </div>
        <div class="totals-row grand">
          <span class="k">Total</span>
          <span id="sumTotal" class="v">₦0</span>
        </div>
      </section>

      <!-- Send -->
      <button id="sendOrder" class="btn-primary">Send Order to WhatsApp</button>

      <!-- Receipt -->
      <section id="receiptSection" class="receipt-sec hidden">
        <p class="sec-label">Your Receipt</p>
        <img id="receiptImg" class="receipt-img" alt="Order receipt" />
        <button id="downloadReceipt" class="btn-outline">⬇ Download Receipt</button>
        <a id="waFallback" class="wa-fallback" href="#" target="_blank" rel="noopener">
          WhatsApp didn't open? Tap here to retry
        </a>
      </section>

    </div>
  </div>
</div>

<!-- ══════════════ TOAST ══════════════ -->
<div id="toast" class="toast"></div>

<script>
/* ══════════════════════════════════════════════════════════════════
   ⚙️  STORE CONFIG — EDIT THIS BLOCK ONLY
   Everything about the shop lives here. Change the values, commit,
   and your site updates in ~60 seconds.
   ══════════════════════════════════════════════════════════════════ */
const STORE_CONFIG = {

  /* ---- Brand ---- */
  brandName: "ChopBox Naija",
  tagline: "Small chops, cakes & pastries — delivered fresh in Lagos",
  accentColor: "#E11D48",              // hex colour used for buttons & highlights
  whatsappNumber: "2348012345678",     // format: 234XXXXXXXXXX (no +, no spaces)

  /* ---- Bank transfer details ---- */
  bankDetails: {
    bankName: "Guaranty Trust Bank (GTB)",
    accountName: "ChopBox Naija Ltd",
    accountNumber: "0123456789"
  },

  /* ---- Delivery zones (fee in Naira, 0 = free/pickup) ---- */
  deliveryZones: [
    { name: "Pickup — Lekki Store",              fee: 0 },
    { name: "Mainland (Yaba, Surulere, Ikeja)",  fee: 3500 },
    { name: "Island (Lekki, VI, Ikoyi)",         fee: 5000 },
    { name: "Ajah / Sangotedo / Badore",         fee: 6500 }
  ],

  /* ---- Category filter pills (first one should be "All") ---- */
  categories: ["All", "Small Chops", "Cakes", "Pastries", "Drinks"],

  /* ---- Products ----
     image: ""  → shows a nice emoji card (change emoji to taste)
     image: "https://…" or "images/cake.jpg" → shows your real photo
  */
  products: [
    { id: "p1",  name: "Party Small Chops Pack",  category: "Small Chops", price: 45000,
      desc: "Samosas, spring rolls, puff puff, gizdodo & wings. Serves 15–20.", emoji: "🍗", image: "", inStock: true },

    { id: "p2",  name: "Puff Puff (30 pcs)",      category: "Small Chops", price: 6500,
      desc: "Golden, fluffy and freshly fried. Perfect for sharing.", emoji: "🥟", image: "", inStock: true },

    { id: "p3",  name: "Chicken Shawarma Wrap",   category: "Small Chops", price: 4500,
      desc: "Grilled chicken, cabbage, cream & spicy sauce in soft pita.", emoji: "🌯", image: "", inStock: true },

    { id: "p4",  name: "Peppered Chicken Wings (10 pcs)", category: "Small Chops", price: 12000,
      desc: "Smoky, sticky and spic
