-- Deterministic 15,000-row product seed for the Phase 1 baseline.
-- Re-runnable: truncates first. No now() or random(), so every run produces identical rows.
--
-- Row layout
--   i 1..5        AeroPulse brand products, created in 2023, plural-only titles
--   i 6..45       40 accessories from other brands, created in 2024, whose descriptions
--                 say "Compatible with AeroPulse accessories"
--   i 46..15000   general catalog across 12 categories, created 2021 to 2023
--
-- Descriptions are 400 to 600 characters so a sequential scan has real text to chew through.

TRUNCATE TABLE products;

WITH
sentence_pool AS (
    SELECT ARRAY[
        'Every unit is inspected at our regional fulfillment center before it ships, and each order includes a printed quick-start guide.',
        'The materials were selected for long service life, resisting scuffs, fading, and moisture during daily use at home or on the go.',
        'Customers frequently mention the thoughtful packaging, which is fully recyclable and designed to minimize plastic waste.',
        'Our support team offers a thirty-day satisfaction window along with a limited warranty that covers manufacturing defects.',
        'Designed in collaboration with product testers who used early prototypes for several months in real-world conditions.',
        'A neutral color palette keeps the look versatile, so it pairs easily with existing gear, furniture, and accessories.',
        'Replacement parts and add-ons are sold separately and can be ordered directly from the brand storefront at any time.',
        'Care is simple, just wipe clean with a soft damp cloth and avoid abrasive cleaners or prolonged exposure to direct heat.',
        'Each production batch is tracked by serial number, which makes warranty claims and support requests quick to resolve.',
        'Independent reviewers have praised the balance of build quality, everyday comfort, and overall value for the price.',
        'Shipping is carbon neutral on all standard orders, and expedited delivery options are available during checkout.',
        'The compact footprint makes it a practical choice for small apartments, shared offices, dorm rooms, and travel bags.',
        'Design, fit, and finish details are refined every season based on direct feedback from verified buyers and reviewers.',
        'Pair it with matching items from the same collection for a consistent look and feel across your entire setup.',
        'Bulk and corporate gifting orders qualify for tiered discounts, and custom engraving is available on select models.',
        'Assembly, where required, takes only a few minutes with the included tools and clearly illustrated instructions.'
    ] AS s
),
aeropulse_lineup (n, name, subtitle, base_price, intro) AS (
    VALUES
        (1, 'AeroPulse Wireless Headphones', 'Adaptive noise cancelling with 50-hour battery', 249.00,
            'AeroPulse flagship over-ear headphones blend adaptive noise cancelling with rich, detailed sound and all-day comfort.'),
        (2, 'AeroPulse Studio Headphones', 'Reference tuning for creators', 299.00,
            'Reference-tuned studio headphones from AeroPulse with low-distortion drivers built for mixing, editing, and critical listening.'),
        (3, 'AeroPulse Wireless Earbuds', 'Pocket-sized with spatial audio', 179.00,
            'Compact AeroPulse earbuds with spatial audio, wind-resistant microphones, and a slim wireless charging case for travel.'),
        (4, 'AeroPulse Sport Neckbands', 'Sweat-resistant for workouts', 99.00,
            'Sweat-resistant AeroPulse neckband headphones with magnetic earbuds that stay put through intervals and long rides.'),
        (5, 'AeroPulse Travel Headphones', 'Foldable with flight adapter', 219.00,
            'Foldable AeroPulse travel headphones with a hard case, airplane adapter, and noise cancelling tuned for cabin rumble.')
),
accessory_lineup (n, brand, name, subtitle, base_price) AS (
    VALUES
        (0, 'VoltCase',    'VoltCase Hard Shell Carrying Cases',   'Crush-resistant travel storage', 29.00),
        (1, 'NimbusGear',  'NimbusGear Replacement Ear Cushions',  'Memory foam comfort upgrade',    24.00),
        (2, 'CordCraft',   'CordCraft Braided Charging Cables',    'Tangle-free USB-C cables',       15.00),
        (3, 'PadPerfect',  'PadPerfect Velour Ear Pads',           'Soft velour for long sessions',  22.00),
        (4, 'DockIt',      'DockIt Aluminum Audio Stands',         'Weighted desk display',          39.00),
        (5, 'SoundShield', 'SoundShield Foam Ear Tips',            'Better seal and deeper bass',    19.00),
        (6, 'LinkWave',    'LinkWave Bluetooth Audio Adapters',    'Wireless audio for older gear',  35.00),
        (7, 'StowAway',    'StowAway Cable Organizer Pouches',     'Keeps cords and chargers tidy',  18.00)
),
catalog_lineup (cat, variant, brand, name, subtitle, category, base_price, intro) AS (
    VALUES
        (0, 0, 'SonicNest', 'SonicNest Wireless Headphones', 'Over-ear comfort with 40-hour battery', 'audio', 129.00,
            'Immersive over-ear headphones with plush memory foam cushions and a balanced sound signature tuned for long listening sessions.'),
        (0, 1, 'EchoLane', 'EchoLane Over-Ear Headphones', 'Studio-grade drivers for home listening', 'audio', 179.00,
            'Closed-back headphones with large dynamic drivers that deliver detailed highs, a warm midrange, and a controlled low end.'),
        (0, 2, 'Auralith', 'Auralith Bluetooth Earbuds', 'Pocketable sound with a compact case', 'audio', 89.00,
            'True wireless earbuds with a pocket-sized charging case, touch controls, and a secure fit for commutes and workouts.'),
        (1, 0, 'StrideMax', 'StrideMax Shoes for Road Running', 'Cushioned trainers for daily miles', 'footwear', 119.00,
            'Built for runners who log serious mileage, these trainers pair a breathable knit upper with responsive foam cushioning underfoot.'),
        (1, 1, 'StrideMax', 'StrideMax Trail Running Pro Shoes', 'Grippy outsoles for technical terrain', 'footwear', 139.00,
            'Aggressive lugs, a protective rock plate, and a gusseted tongue keep debris out and footing secure on loose and muddy trails.'),
        (1, 2, 'PaceLine', 'PaceLine Shoes for Track Running', 'Lightweight spikes for race day', 'footwear', 99.00,
            'A featherweight racing silhouette with a stiff forefoot plate that delivers snappy toe-offs during intervals and race efforts.'),
        (2, 0, 'BrewCraft', 'BrewCraft Espresso Machines', '15-bar pump with steam wand', 'kitchen', 449.00,
            'Pull cafe-quality shots at home with a fifteen-bar pump, precise temperature control, and a commercial-style steam wand for milk.'),
        (2, 1, 'BrewCraft', 'BrewCraft Dual Boiler Espresso Machines', 'Brew and steam at the same time', 'kitchen', 899.00,
            'Twin stainless boilers let you brew and steam simultaneously, while a PID controller keeps extraction temperature rock steady.'),
        (2, 2, 'CremaWorks', 'CremaWorks Compact Espresso Machines', 'Small footprint with big flavor', 'kitchen', 299.00,
            'A countertop-friendly machine with a quick heat-up thermoblock, removable water tank, and a pressurized basket for beginners.'),
        (3, 0, 'ErgoNest', 'ErgoNest Ergonomic Chairs', 'Adjustable lumbar and 4D armrests', 'furniture', 349.00,
            'Full-day seating with adjustable lumbar support, a breathable mesh back, and four-way armrests that adapt to any desk height.'),
        (3, 1, 'PostureLab', 'PostureLab Ergonomic Office Chairs', 'Synchro-tilt with seat depth control', 'furniture', 429.00,
            'A synchronized tilt mechanism, adjustable seat depth, and a contoured headrest help maintain healthy posture through long workdays.'),
        (3, 2, 'SitWell', 'SitWell Mesh Task Chairs', 'Breathable mesh for warm offices', 'furniture', 199.00,
            'Lightweight task seating with a ventilated mesh seat, smooth-rolling casters, and a simple height lever for shared workspaces.'),
        (4, 0, 'HydroSteel', 'HydroSteel Stainless Bottles', 'Keeps drinks cold for 24 hours', 'drinkware', 29.00,
            'Double-wall vacuum insulation keeps water icy for a full day, and the powder-coated finish resists sweating and slipping.'),
        (4, 1, 'TrailFlask', 'TrailFlask Insulated Stainless Steel Bottles', 'Leakproof lid with carry loop', 'drinkware', 34.00,
            'A leakproof chug lid, wide mouth for ice cubes, and a rugged carry loop make this a dependable companion for hikes and gym days.'),
        (4, 2, 'PureSip', 'PureSip Glass Water Bottles', 'Borosilicate glass with silicone sleeve', 'drinkware', 24.00,
            'Taste-free borosilicate glass wrapped in a protective silicone sleeve, with a bamboo cap that seals tight for bag travel.'),
        (5, 0, 'LiftDesk', 'LiftDesk Standing Desks', 'Dual motors with memory presets', 'furniture', 549.00,
            'Quiet dual motors raise and lower the frame smoothly, and four programmable presets make switching between sitting and standing easy.'),
        (5, 1, 'LiftDesk', 'LiftDesk Corner Standing Desks', 'L-shaped surface for multi-monitor setups', 'furniture', 749.00,
            'An L-shaped work surface with triple motors offers room for multiple monitors, reference documents, and a laptop dock.'),
        (5, 2, 'OakForm', 'OakForm Solid Wood Desks', 'Hand-finished oak tops', 'furniture', 629.00,
            'Hand-finished solid oak tops sit on a powder-coated steel base, combining warm natural grain with a sturdy industrial frame.'),
        (6, 0, 'LumaArc', 'LumaArc LED Desk Lamps', 'Dimmable with color temperature control', 'lighting', 59.00,
            'Flicker-free LEDs with five color temperatures and stepless dimming reduce eye strain during late-night reading and focused work.'),
        (6, 1, 'LumaArc', 'LumaArc Architect Floor Lamps', 'Swing-arm reach for reading corners', 'lighting', 129.00,
            'A weighted base and long swing arm position light exactly where you need it beside sofas, reading chairs, and workbenches.'),
        (6, 2, 'GlowHaus', 'GlowHaus Smart Light Strips', 'App and voice controlled color', 'lighting', 45.00,
            'Adhesive-backed light strips with millions of colors, music sync, and scheduling controls through a companion app or voice assistant.'),
        (7, 0, 'CarryOn', 'CarryOn Commuter Backpacks', 'Padded laptop sleeve and USB port', 'bags', 89.00,
            'A weather-resistant shell, padded sleeve for laptops up to sixteen inches, and organized pockets keep commuting essentials tidy.'),
        (7, 1, 'CarryOn', 'CarryOn Weekender Duffel Bags', 'Sized for overhead bins', 'bags', 119.00,
            'A structured duffel with a separate shoe compartment, luggage pass-through strap, and dimensions that fit most overhead bins.'),
        (7, 2, 'Summit', 'Summit Hiking Daypacks', 'Hydration compatible with hip belt', 'bags', 99.00,
            'A ventilated back panel, hydration sleeve, and removable hip belt make this daypack comfortable on long climbs and summer hikes.'),
        (8, 0, 'ZenFlow', 'ZenFlow Yoga Mats', 'Non-slip natural rubber', 'fitness', 69.00,
            'Natural tree rubber with a grippy polyurethane top layer provides stable footing and joint-friendly cushioning in every pose.'),
        (8, 1, 'ZenFlow', 'ZenFlow Cork Yoga Blocks', 'Sustainable support for deeper stretches', 'fitness', 25.00,
            'Dense cork blocks with rounded edges offer stable support for balance poses, deeper stretches, and restorative sequences.'),
        (8, 2, 'CoreForge', 'CoreForge Adjustable Dumbbells', 'Quick-dial weight selection', 'fitness', 299.00,
            'A quick-dial mechanism switches between fifteen weight settings in seconds, replacing a full rack of traditional dumbbells.'),
        (9, 0, 'PulseTrack', 'PulseTrack Fitness Watches', 'GPS, heart rate, and sleep tracking', 'wearables', 199.00,
            'Built-in GPS, continuous heart rate monitoring, and detailed sleep analysis help you understand training load and recovery.'),
        (9, 1, 'PulseTrack', 'PulseTrack Activity Bands', 'Slim tracker with week-long battery', 'wearables', 79.00,
            'A slim, swim-proof band that counts steps, tracks workouts automatically, and lasts a full week between charges.'),
        (9, 2, 'Orbit', 'Orbit Smart Rings', 'Discreet health tracking', 'wearables', 279.00,
            'A titanium ring packed with sensors for temperature, heart rate variability, and sleep stages, with no screen to distract you.'),
        (10, 0, 'IronHearth', 'IronHearth Cast Iron Skillets', 'Pre-seasoned and oven safe', 'kitchen', 49.00,
            'Pre-seasoned cast iron retains heat evenly for searing, baking, and frying, and only gets better with every use.'),
        (10, 1, 'IronHearth', 'IronHearth Enameled Dutch Ovens', 'Braise, bake, and simmer', 'kitchen', 149.00,
            'A heavy enameled pot with a tight-fitting lid that locks in moisture for slow braises, crusty breads, and weeknight stews.'),
        (10, 2, 'ChefLine', 'ChefLine Nonstick Frying Pans', 'PFOA-free ceramic coating', 'kitchen', 59.00,
            'A ceramic nonstick surface releases eggs and delicate fish easily, and the stay-cool handle stays comfortable on the stovetop.'),
        (11, 0, 'KeyForge', 'KeyForge Mechanical Keyboards', 'Hot-swappable tactile switches', 'electronics', 139.00,
            'Hot-swappable sockets, tactile switches, and doubleshot keycaps make this board a satisfying upgrade for writers and coders.'),
        (11, 1, 'KeyForge', 'KeyForge Wireless Mice', 'Ergonomic shape with silent clicks', 'electronics', 59.00,
            'A sculpted ergonomic shell, silent switches, and multi-device pairing keep your hand relaxed through long editing sessions.'),
        (11, 2, 'PixelPeak', 'PixelPeak 4K Monitors', '27-inch IPS with USB-C', 'electronics', 399.00,
            'A color-accurate 27-inch IPS panel with single-cable USB-C charging keeps a laptop desk setup clean and clutter free.')
),
seed_rows AS (
    SELECT g.i,
           'AeroPulse'::text AS brand,
           a.name,
           a.subtitle,
           'audio'::text AS category,
           a.base_price,
           a.intro,
           TIMESTAMPTZ '2023-01-15 09:00:00+00' + g.i * INTERVAL '45 days' AS created_at,
           'ACTIVE'::text AS status
    FROM generate_series(1, 5) AS g(i)
    JOIN aeropulse_lineup a ON a.n = g.i

    UNION ALL

    SELECT g.i,
           x.brand,
           x.name,
           x.subtitle,
           'audio-accessories',
           x.base_price,
           'Compatible with AeroPulse accessories and most leading audio brands, these add-ons upgrade comfort, storage, and connectivity for everyday listening.',
           TIMESTAMPTZ '2024-01-10 09:00:00+00' + (g.i - 6) * INTERVAL '8 days',
           'ACTIVE'
    FROM generate_series(6, 45) AS g(i)
    JOIN accessory_lineup x ON x.n = (g.i - 6) % 8

    UNION ALL

    SELECT g.i,
           c.brand,
           c.name || ', Model ' || chr(65 + g.i % 26) || (100 + g.i % 900),
           c.subtitle,
           c.category,
           c.base_price,
           c.intro,
           TIMESTAMPTZ '2021-01-01 00:00:00+00' + g.i * INTERVAL '105 minutes',
           CASE WHEN g.i % 50 = 0 THEN 'DRAFT'
                WHEN g.i % 37 = 0 THEN 'ARCHIVED'
                ELSE 'ACTIVE' END
    FROM generate_series(46, 15000) AS g(i)
    JOIN catalog_lineup c ON c.cat = g.i % 12 AND c.variant = (g.i / 12) % 3
)
INSERT INTO products (
    id, sku, slug, name, subtitle, brand, description,
    price, compare_at_price, currency, stock_quantity, status, is_featured,
    thumbnail_url, attributes, rating_avg, review_count,
    created_at, updated_at, published_at, deleted_at
)
SELECT
    md5('product-' || r.i)::uuid,
    'SKU-' || lpad(r.i::text, 6, '0'),
    trim(BOTH '-' FROM lower(regexp_replace(r.name, '[^a-zA-Z0-9]+', '-', 'g'))) || '-' || r.i,
    r.name,
    r.subtitle,
    r.brand,
    left(
        r.intro
        || ' ' || p.s[(r.i % 16) + 1]
        || ' ' || p.s[((r.i + 5) % 16) + 1]
        || ' ' || p.s[((r.i + 10) % 16) + 1]
        || ' ' || p.s[((r.i + 15) % 16) + 1]
        || ' ' || p.s[((r.i + 20) % 16) + 1]
        || ' ' || p.s[((r.i + 25) % 16) + 1],
        400 + (r.i * 37) % 201
    ),
    round(r.base_price + (r.i % 20) * 1.5, 2),
    CASE WHEN r.i % 4 = 0 THEN round((r.base_price + (r.i % 20) * 1.5) * 1.2, 2) END,
    'USD',
    (r.i * 13) % 250,
    r.status,
    (r.i % 97 = 0),
    'https://cdn.example.com/products/sku-' || lpad(r.i::text, 6, '0') || '.jpg',
    jsonb_build_object(
        'category', r.category,
        'color', (ARRAY['black', 'white', 'graphite', 'navy', 'sand', 'olive'])[(r.i % 6) + 1],
        'weight_g', 150 + (r.i * 17) % 2000,
        'warranty_months', CASE WHEN r.i % 3 = 0 THEN 24 ELSE 12 END
    ),
    round(3.0 + ((r.i * 7) % 21) / 10.0, 1),
    (r.i * 31) % 1200,
    r.created_at,
    r.created_at + (r.i % 30) * INTERVAL '1 day',
    CASE WHEN r.status = 'DRAFT' THEN NULL ELSE r.created_at + INTERVAL '1 day' END,
    CASE WHEN r.status = 'ARCHIVED' THEN r.created_at + (r.i % 30) * INTERVAL '1 day' END
FROM seed_rows r
CROSS JOIN sentence_pool p
ORDER BY r.i;

ANALYZE products;
