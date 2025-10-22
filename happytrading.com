<!doctype html>
<html lang="th">
<head>
  <meta charset="utf-8" />
  <meta name="viewport" content="width=device-width,initial-scale=1" />
  <title>Trademax-style — ตัวอย่างเว็บไซต์</title>
  <meta name="description" content="ตัวอย่างเว็บไซต์สไตล์ Trademax — โฮม, สินค้า, โปรโมชั่น, ติดต่อ" />
  <style>
    :root{--accent:#f59e0b;--dark:#0f172a;--muted:#64748b}
    *{box-sizing:border-box}
    body{font-family:Inter,ui-sans-serif,system-ui,Segoe UI,Roboto,'Helvetica Neue',Arial;margin:0;color:#0b1220;background:#fff}
    .container{max-width:1100px;margin:0 auto;padding:24px}
    header{display:flex;align-items:center;justify-content:space-between;padding:18px 0}
    .brand{display:flex;gap:12px;align-items:center}
    .logo{width:48px;height:48px;border-radius:8px;background:linear-gradient(135deg,var(--accent),#ef4444);display:flex;align-items:center;justify-content:center;color:#fff;font-weight:700}
    nav a{margin-left:18px;text-decoration:none;color:var(--dark);font-weight:600}
    .hero{display:grid;grid-template-columns:1fr 420px;gap:28px;align-items:center;padding:24px 0}
    .hero .title{font-size:28px;line-height:1.05;margin:0 0 12px}
    .hero p{color:var(--muted);margin:0 0 18px}
    .cta{display:inline-block;background:var(--accent);color:#081126;padding:12px 18px;border-radius:10px;font-weight:700;text-decoration:none}
    .card{background:#fff;border:1px solid #eef2f7;border-radius:12px;padding:16px;box-shadow:0 6px 18px rgba(3,7,18,0.04)}
    .products{display:grid;grid-template-columns:repeat(auto-fit,minmax(220px,1fr));gap:18px;margin-top:18px}
    .product{border-radius:10px;overflow:hidden}
    .product img{width:100%;height:160px;object-fit:cover;display:block}
    .product .meta{padding:10px}
    .price{color:var(--accent);font-weight:700}
    footer{border-top:1px solid #eef2f7;margin-top:36px;padding:22px 0;color:var(--muted)}
    /* responsive */
    @media(max-width:880px){.hero{grid-template-columns:1fr;}.logo{width:42px;height:42px}.brand span{display:none}}
  </style>
</head>
<body>
  <div class="container">
    <header>
      <div class="brand">
        <div class="logo">TM</div>
        <div>
          <div style="font-weight:800">TradeMax</div>
          <div style="font-size:12px;color:var(--muted)">เฟอร์นิเจอร์ & ของแต่งบ้าน</div>
        </div>
      </div>
      <nav>
        <a href="#home">หน้าแรก</a>
        <a href="#products">สินค้า</a>
        <a href="#promo">โปรโมชั่น</a>
        <a href="#contact">ติดต่อ</a>
      </nav>
    </header>

    <section class="hero">
      <div>
        <h1 class="title">เฟอร์นิเจอร์คุณภาพ — ดีไซน์สวย ราคาจับต้องได้</h1>
        <p>ตัวอย่างเว็บไซต์แบบเรียบง่าย เพื่อให้คุณนำไปปรับแต่งต่อได้ทันที — มีหน้าหลัก, แกลเลอรีสินค้า, โปรโมชั่น และฟอร์มติดต่อ</p>
        <a class="cta" href="#products">ดูสินค้า</a>

        <div class="card" style="margin-top:18px">
          <strong>จัดส่งฟรี</strong>
          <p style="margin:6px 0 0;color:var(--muted)">เมื่อซื้อครบ 3,000 บาท ขึ้นไป</p>
        </div>
      </div>

      <aside class="card">
        <h3 style="margin:0 0 8px">สินค้ายอดฮิต</h3>
        <div style="display:flex;gap:10px;flex-direction:column">
          <div style="display:flex;gap:10px;align-items:center">
            <img src="https://picsum.photos/seed/a/80/60" alt="" style="border-radius:8px;width:80px;height:60px;object-fit:cover">
            <div>
              <div style="font-weight:700">โซฟาโมเดิร์น</div>
              <div style="font-size:13px;color:var(--muted)">฿8,900</div>
            </div>
          </div>
          <div style="display:flex;gap:10px;align-items:center">
            <img src="https://picsum.photos/seed/b/80/60" alt="" style="border-radius:8px;width:80px;height:60px;object-fit:cover">
            <div>
              <div style="font-weight:700">โต๊ะกลาง</div>
              <div style="font-size:13px;color:var(--muted)">฿2,400</div>
            </div>
          </div>
        </div>
      </aside>
    </section>

    <section id="products">
      <h2 style="margin:18px 0">สินค้าใหม่</h2>
      <div class="products" id="productGrid">
        <!-- JS will populate -->
      </div>
    </section>

    <section id="promo" style="margin-top:26px">
      <h2>โปรโมชั่น</h2>
      <div style="display:flex;gap:12px;flex-wrap:wrap;margin-top:12px">
        <div class="card" style="flex:1;min-width:220px">ซื้อ 2 ชิ้น ลด 10%</div>
        <div class="card" style="flex:1;min-width:220px">ส่วนลดนักศึกษา 5%</div>
      </div>
    </section>

    <section id="contact" style="margin-top:26px">
      <h2>ติดต่อเรา</h2>
      <div class="card" style="margin-top:10px;display:flex;gap:18px;flex-wrap:wrap">
        <form id="contactForm" style="flex:1;min-width:280px">
          <div style="display:flex;flex-direction:column;gap:8px">
            <input name="name" placeholder="ชื่อ" required style="padding:10px;border-radius:8px;border:1px solid #e6eef6">
            <input name="email" placeholder="อีเมล" type="email" required style="padding:10px;border-radius:8px;border:1px solid #e6eef6">
            <textarea name="msg" placeholder="ข้อความ" rows="4" style="padding:10px;border-radius:8px;border:1px solid #e6eef6"></textarea>
            <button type="submit" class="cta" style="display:inline-block">ส่งข้อความ</button>
          </div>
        </form>

        <div style="flex:1;min-width:200px">
          <p style="margin:0 0 8px;color:var(--muted)">ร้านตัวอย่าง</p>
          <p style="margin:0 0 4px">ที่อยู่: 123 ถนนสุขุมวิท กรุงเทพฯ</p>
          <p style="margin:0 0 4px">โทร: 02-123-4567</p>
        </div>
      </div>
    </section>

    <footer>
      <div style="display:flex;justify-content:space-between;align-items:center;gap:12px;flex-wrap:wrap">
        <div>© <strong>TradeMax</strong> — ตัวอย่างเว็บไซต์</div>
        <div style="color:var(--muted)">ออกแบบโดย ChatGPT</div>
      </div>
    </footer>
  </div>

  <script>
    const sampleProducts = [
      {id:1,title:'โซฟาผ้า 3 ที่นั่ง',price:8900,img:'https://picsum.photos/seed/1/600/400'},
      {id:2,title:'โต๊ะไม้กลาง',price:2400,img:'https://picsum.photos/seed/2/600/400'},
      {id:3,title:'ชั้นวางของ',price:1290,img:'https://picsum.photos/seed/3/600/400'},
      {id:4,title:'เก้าอี้สตูล',price:590,img:'https://picsum.photos/seed/4/600/400'},
      {id:5,title:'โต๊ะทำงาน',price:3990,img:'https://picsum.photos/seed/5/600/400'},
      {id:6,title:'โคมไฟตั้งโต๊ะ',price:450,img:'https://picsum.photos/seed/6/600/400'}
    ];

    const grid = document.getElementById('productGrid');
    sampleProducts.forEach(p=>{
      const div=document.createElement('div');div.className='product card';
      div.innerHTML = `
        <img src="${p.img}" alt="${p.title}">
        <div class="meta">
          <div style="font-weight:700">${p.title}</div>
          <div style="margin-top:6px" class="price">฿${p.price.toLocaleString()}</div>
        </div>`;
      grid.appendChild(div);
    });

    // simple contact handler (local only)
    document.getElementById('contactForm').addEventListener('submit', (e)=>{
      e.preventDefault();
      alert('ขอบคุณครับ — ข้อความของคุณถูกส่ง (ตัวอย่าง)');
      e.target.reset();
    });
  </script>
</body>
</html>
