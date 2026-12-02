"use client";

import { useEffect, useMemo, useState } from "react";
import {
  ArrowDown, ArrowRight, BadgeCheck, Check, ChevronDown, Compass, Droplet, Hammer,
  Layers, Palette, Phone, Scan, Send, ShieldCheck, SlidersHorizontal, Sofa, Trees,
  Truck, Armchair,
} from "lucide-react";

type ModelKey = "luna" | "urban" | "cloud";
type FabricKey = "linen" | "velvet" | "leather";
type SeatKey = "2" | "3" | "L";

const MODELS: Record<ModelKey, {
  short: string; name: string; sub: string; price: number; img: string; badge: string;
  desc: string; tags: string[]; cta: string;
}> = {
  luna: {
    short: "Luna", name: "The Luna Curved", sub: "Curved Boucle", price: 42999, img: "/images/luna.jpg",
    badge: "Curved Artistry",
    desc: "Organic curved silhouette enveloped in soft, tactile boucle. Ideal for fluid, conversational open-plan spaces.",
    tags: ["Curved Silhouette", "High-Traffic Boucle", "Soft Density"], cta: "Customise Luna",
  },
  urban: {
    short: "Urban", name: "The Urban Mid-Century", sub: "Mid-Century Clean", price: 54999, img: "/images/urban.jpg",
    badge: "Modern Classic",
    desc: "Clean geometric profiles, button-tufted backrests, and tapered walnut legs. Tailored for urban architectural spaces.",
    tags: ["Mid-Century Clean Lines", "Solid Walnut Trim", "Firm Ergonomic Support"], cta: "Customise Urban",
  },
  cloud: {
    short: "Cloud", name: "The Cloud Sectional", sub: "Deep Sectional", price: 64999, img: "/images/cloud.jpg",
    badge: "Deep Sanctuary",
    desc: "Generous deep-seated sectional lounge featuring modular ottoman configuration and dual-layer microfibre down.",
    tags: ["L-Shape Modular", 'Deep Lounge 42"', "Stain-Resistant Linen"], cta: "Customise Cloud",
  },
};

const COLOURS = [
  { key: "Beige", label: "Warm Beige", hex: "#e0d5bf" },
  { key: "Charcoal", label: "Charcoal Grey", hex: "#4a4b55" },
  { key: "Olive", label: "Olive Green", hex: "#566340" },
  { key: "Midnight", label: "Midnight Blue", hex: "#1f3250" },
];

const FABRICS: Record<FabricKey, { name: string; desc: string; add: number }> = {
  linen: { name: "Natural Linen", desc: "Breathable, tactile, organic weave", add: 0 },
  velvet: { name: "Royal Velvet", desc: "Plush depth, stain-guarded barrier", add: 5000 },
  leather: { name: "Matte Vegan Leatherette", desc: "Scratch-resistant & easily wipeable", add: 8000 },
};

const SEATS: Record<SeatKey, { name: string; sub: string; add: number; form: string }> = {
  "2": { name: "2 Seater", sub: "Compact", add: -6000, form: "2 Seater (Compact)" },
  "3": { name: "3 Seater", sub: "Signature", add: 0, form: "3 Seater (Standard)" },
  L: { name: "L-Shape", sub: "With Chaise", add: 14000, form: "L-Shape (With Chaise)" },
};

const inr = (n: number) => "₹" + n.toLocaleString("en-IN");
const delta = (n: number) => (n === 0 ? "Included (+₹0)" : (n > 0 ? "+" : "-") + inr(Math.abs(n)));

const QUALITY = [
  { icon: Trees, title: "Kiln-Dried Hardwood", foot: "Grade A Solid Timber",
    body: "0% moisture seasoned Teak and Sal wood with reinforced mortise-and-tenon corner joints. Termite-proofed for lasting structural peace of mind." },
  { icon: Armchair, title: "38-Density Cold Foam", foot: "High Rebound Rating",
    body: "Multi-layer cold-cure memory foam cores supported by S-spring suspension bands. Maintains rebound resilience and anatomical contour for 15+ years." },
  { icon: Droplet, title: "50k Martindale Rubs", foot: "Hydrophobic Nanocoat",
    body: "Pet-friendly weaves tested against heavy abrasion and accidental spills. Oleophobic treatments resist coffee, wine, and daily family wear." },
  { icon: Hammer, title: "Direct from Factory", foot: "Zero Distributor Margin",
    body: "Direct atelier-to-residence model skips middlemen markups. You invest purely in authentic timber, foam grade, and generational craft." },
];

const NAV = [
  { id: "featured", label: "Featured" },
  { id: "customiser", label: "Customiser" },
  { id: "craftsmanship", label: "Craftsmanship" },
  { id: "enquiry", label: "Enquiry" },
];

export default function SofaSite() {
  const [model, setModel] = useState<ModelKey>("luna");
  const [colour, setColour] = useState(0);
  const [fabric, setFabric] = useState<FabricKey>("linen");
  const [seat, setSeat] = useState<SeatKey>("3");
  const [active, setActive] = useState("featured");
  const [sent, setSent] = useState(false);
  const [errors, setErrors] = useState<Record<string, string>>({});

  const m = MODELS[model];
  const total = useMemo(() => m.price + FABRICS[fabric].add + SEATS[seat].add, [m, fabric, seat]);
  const col = COLOURS[colour];

  useEffect(() => {
    const els = NAV.map((n) => document.getElementById(n.id)).filter(Boolean) as HTMLElement[];
    const io = new IntersectionObserver(
      (entries) => entries.forEach((e) => e.isIntersecting && setActive(e.target.id)),
      { rootMargin: "-40% 0px -55% 0px" }
    );
    els.forEach((el) => io.observe(el));
    return () => io.disconnect();
  }, []);

  const go = (id: string) => document.getElementById(id)?.scrollIntoView({ behavior: "smooth", block: "start" });
  const pickModel = (k: ModelKey) => { setModel(k); go("customiser"); };

  function onSubmit(e: React.FormEvent<HTMLFormElement>) {
    e.preventDefault();
    const f = new FormData(e.currentTarget);
    const err: Record<string, string> = {};
    if (!String(f.get("name") || "").trim()) err.name = "Please enter your name";
    if (!/^\d{10}$/.test(String(f.get("phone") || "").trim())) err.phone = "Enter a 10-digit phone number";
    if (!/^\S+@\S+\.\S+$/.test(String(f.get("email") || "").trim())) err.email = "Enter a valid email";
    if (!String(f.get("city") || "").trim()) err.city = "Enter city & pincode";
    setErrors(err);
    if (Object.keys(err).length === 0) setSent(true);
  }

  return (
    <>
      <header className="header">
        <div className="header-in">
          <a className="logo" href="#featured" onClick={(e) => { e.preventDefault(); go("featured"); }}>
            <span className="logo-name">SOFALIVING</span>
            <span className="logo-sub">EST. 1998 · BESPOKE CRAFT</span>
          </a>
          <nav className="nav">
            {NAV.map((n) => (
              <a key={n.id} href={`#${n.id}`} className={active === n.id ? "on" : ""}
                onClick={(e) => { e.preventDefault(); go(n.id); }}>{n.label}</a>
            ))}
          </nav>
          <div className="head-r">
            <a className="phone" href="tel:+919876543210"><Phone size={14} /> +91 98765 43210</a>
            <button className="btn btn-sm" onClick={() => go("customiser")}>Design Yours</button>
          </div>
        </div>
      </header>

      <main>
        <section id="featured" className="hero">
          <div className="wrap">
            <span className="pill"><i className="dot" /> Architectural Living · Handcrafted in Bangalore &amp; Mumbai</span>
            <h1>Bespoke Sofas, Sculpted for<br />Modern Indian Homes.</h1>
            <p className="lead">
              Explore precision-tailored seating crafted with kiln-dried teak frames, high-density feather core foams,
              and over 120 artisan fabrics. Customise dimensions, fabrics, and contours in real-time.
            </p>
            <div className="cta-row">
              <button className="btn" onClick={() => go("customiser")}>Start Customising <ArrowRight size={14} /></button>
              <button className="btn btn-ghost" onClick={() => go("collections")}>Explore Signature Models</button>
            </div>
            <div className="hero-frame">
              <div className="hero-img">
                {/* eslint-disable-next-line @next/next/no-img-element */}
                <img src="/images/hero.jpg" alt="Nordic minimalist 3-seater in oat linen" />
                <div className="hero-cap">
                  <Sofa size={18} />
                  <div><small>LIVING ROOM SHOWCASE</small><b>The Nordic Minimalist 3-Seater in Oat Linen</b></div>
                </div>
              </div>
            </div>
            <div className="trust">
              <span><BadgeCheck size={18} /> 10-Year Frame &amp; Suspension Warranty</span>
              <span><Layers size={18} /> 100+ Premium Swatches to your Doorstep</span>
              <span><Truck size={18} /> Zero-Cost Pan-India Delivery &amp; Assembly</span>
            </div>
          </div>
        </section>

        <section id="collections" className="alt collections">
          <div className="wrap">
            <div className="coll-head">
              <div>
                <div className="eyebrow">FOUNDATIONAL DESIGNS</div>
                <h2>Signature Collections</h2>
              </div>
              <p>Explore our foundational silhouettes, engineered for ergonomic posture and architectural presence.</p>
            </div>
            <div className="cards">
              {(Object.keys(MODELS) as ModelKey[]).map((k) => {
                const x = MODELS[k];
                return (
                  <article className="card" key={k}>
                    <div className="card-img">
                      {/* eslint-disable-next-line @next/next/no-img-element */}
                      <img src={x.img} alt={x.name} />
                      <span className="badge">{x.badge}</span>
                    </div>
                    <div className="card-body">
                      <div className="card-top"><h3>{x.name}</h3><span className="price">{inr(x.price)}</span></div>
                      <p>{x.desc}</p>
                      <div className="tags">{x.tags.map((t) => <span key={t}>{t}</span>)}</div>
                      <button className="btn btn-outline" onClick={() => pickModel(k)}>
                        {x.cta} <SlidersHorizontal size={13} />
                      </button>
                    </div>
                  </article>
                );
              })}
            </div>
          </div>
        </section>

        <section id="customiser" className="studio">
          <div className="wrap">
            <div className="center">
              <span className="pill pill-sm"><Compass size={11} /> LIVE SPECIFICATION STUDIO</span>
              <h2 className="h2-lg">Tailor Your Living Centerpiece</h2>
              <p className="sub">Select your architecture, tone, upholstery, and seating scale. Observe instant recalculation and seamless synchronization with our craftsmen.</p>
            </div>
            <div className="studio-grid">
              <div className="studio-left">
                <div className="preview-card">
                  <div className="preview">
                    {/* eslint-disable-next-line @next/next/no-img-element */}
                    <img src={m.img} alt={m.name} />
                    <div className="pv-tl">
                      <span className="chip">{m.short} Model</span>
                      <span className="chip"><i className="sw" style={{ background: col.hex }} /> {col.label}</span>
                    </div>
                    <span className="chip pv-tr">{SEATS[seat].name} {seat === "3" ? "Standard" : seat === "2" ? "Compact" : "Chaise"}</span>
                    <span className="chip dark pv-bl"><Scan size={13} /> 360° Inspection Ready</span>
                    <span className="chip pv-br"><Palette size={13} /> Free Swatches Available</span>
                  </div>
                  <div className="estimate">
                    <div>
                      <small>REAL TIME ESTIMATE</small>
                      <div className="est-price">{inr(total)} <span>All Taxes Incl.</span></div>
                    </div>
                    <span className="free"><Truck size={12} /> Zero Delivery Fee</span>
                  </div>
                </div>
                <div className="note">
                  <ShieldCheck size={20} />
                  <p>Every customized order enters 3D CAD modeling within 12 hours. You will receive real-time workshop build photographs during your frame&apos;s assembly.</p>
                </div>
              </div>

              <div className="studio-right">
                <div className="step">
                  <div className="step-h"><span>STEP 01 / 04</span><span>Base Architecture</span></div>
                  <h4>Choose Sofa Model</h4>
                  <div className="opts3">
                    {(Object.keys(MODELS) as ModelKey[]).map((k) => (
                      <button key={k} className={"opt" + (model === k ? " sel" : "")} onClick={() => setModel(k)}>
                        <b>{MODELS[k].short}{model === k && <Check className="tick" size={14} />}</b>
                        <em>{MODELS[k].sub}</em>
                        <span>{inr(MODELS[k].price)}</span>
                      </button>
                    ))}
                  </div>
                </div>

                <div className="step">
                  <div className="step-h"><span>STEP 02 / 04</span><span>{col.label}</span></div>
                  <h4>Choose Fabric Colour</h4>
                  <div className="swatches">
                    {COLOURS.map((c, i) => (
                      <button key={c.key} className={"swatch" + (colour === i ? " sel" : "")} onClick={() => setColour(i)}>
                        <i style={{ background: c.hex }}>{colour === i && <Check size={14} color={i === 0 ? "#5a4a3a" : "#fff"} />}</i>
                        <span>{c.key}</span>
                      </button>
                    ))}
                  </div>
                </div>

                <div className="step">
                  <div className="step-h"><span>STEP 03 / 04</span><span>Material Tactility</span></div>
                  <h4>Choose Fabric Type</h4>
                  <div className="fabrics">
                    {(Object.keys(FABRICS) as FabricKey[]).map((k) => (
                      <button key={k} className={"fab" + (fabric === k ? " sel" : "")} onClick={() => setFabric(k)}>
                        <i className="radio" />
                        <div><b>{FABRICS[k].name}</b><em>{FABRICS[k].desc}</em></div>
                        <span>{FABRICS[k].add === 0 ? "Included (+₹0)" : "+" + inr(FABRICS[k].add)}</span>
                      </button>
                    ))}
                  </div>
                </div>

                <div className="step">
                  <div className="step-h"><span>STEP 04 / 04</span><span>Spatial Footprint</span></div>
                  <h4>Choose Seating Configuration</h4>
                  <div className="opts3">
                    {(Object.keys(SEATS) as SeatKey[]).map((k) => (
                      <button key={k} className={"opt" + (seat === k ? " sel" : "")} onClick={() => setSeat(k)}>
                        <b>{SEATS[k].name}</b><em>{SEATS[k].sub}</em>
                        <span>{delta(SEATS[k].add)}</span>
                      </button>
                    ))}
                  </div>
                </div>

                <div className="quote">
                  <div className="quote-h"><small>YOUR CONFIGURATION</small><span className="live">Live Quote</span></div>
                  <h5>The {m.short} · {col.label} · {FABRICS[fabric].name} · {SEATS[seat].name}</h5>
                  <div className="rows">
                    <div><span>Base Architecture ({m.short}):</span><span>{inr(m.price)}</span></div>
                    <div><span>Fabric Tier ({FABRICS[fabric].name}):</span><span>{delta(FABRICS[fabric].add)}</span></div>
                    <div><span>Seating Configuration ({SEATS[seat].name}):</span><span>{delta(SEATS[seat].add)}</span></div>
                  </div>
                  <div className="total"><span>Total Calculated Investment:</span><b>{inr(total)}</b></div>
                  <button className="btn btn-block" onClick={() => go("enquiry")}>Sync Selection to Enquiry Form <ArrowDown size={13} /></button>
                </div>
              </div>
            </div>
          </div>
        </section>

        <section id="craftsmanship" className="alt2 quality">
          <div className="wrap">
            <div className="eyebrow">UNCOMPROMISING QUALITY</div>
            <h2 className="q-h">Built by Indian Artisans, Engineered to Last Generations.</h2>
            <p className="q-p">Unlike mass-manufactured flatpack imports, SOFALIVING constructs seating with architectural joinery, seasoned timber, and tailored upholstery executed by third-generation woodworkers and upholsterers in Bangalore and Mumbai.</p>
            <div className="q-cards">
              {QUALITY.map(({ icon: Icon, title, body, foot }) => (
                <article key={title}>
                  <span className="q-ic"><Icon size={20} /></span>
                  <h3>{title}</h3>
                  <p>{body}</p>
                  <div className="q-foot">{foot}</div>
                </article>
              ))}
            </div>
            <div className="stats">
              {[["26", "Years of Precision Craft"], ["42k+", "Homes Furnished Across India"], ["10-Yr", "Frame Warranty Guarantee"], ["4.9★", "Architect & Client Satisfaction"]].map(([n, l]) => (
                <div key={l}><b>{n}</b><span>{l}</span></div>
              ))}
            </div>
          </div>
        </section>

        <section id="enquiry" className="enq">
          <div className="center">
            <div className="eyebrow">PERSONALIZED CONSULTATION</div>
            <h2 className="h2-lg">Request a Consultation &amp; Swatch Kit</h2>
            <p className="sub sm">Our design consultants will prepare a complimentary fabric sample box (up to 4 swatches) and connect within 4 business hours.</p>
          </div>
          {sent ? (
            <div className="form-card thanks">
              <BadgeCheck size={36} />
              <h3>Thank you — your enquiry is with our atelier.</h3>
              <p>{m.name} · {FABRICS[fabric].name} · {col.label} · {SEATS[seat].name} — estimate {inr(total)}. A design consultant will connect within 4 business hours.</p>
              <button className="btn btn-outline" onClick={() => setSent(false)}>Submit another enquiry</button>
            </div>
          ) : (
            <form className="form-card" onSubmit={onSubmit} noValidate>
              <div className="f2">
                <label>Full Name *<input name="name" placeholder="e.g. Ananya Sen" />{errors.name && <u>{errors.name}</u>}</label>
                <label>Phone Number (+91) *<input name="phone" inputMode="numeric" maxLength={10} placeholder="9876543210 (10 digits)" />{errors.phone && <u>{errors.phone}</u>}</label>
              </div>
              <label>Email Address *<input name="email" type="email" placeholder="ananya@architecturestudio.in" />{errors.email && <u>{errors.email}</u>}</label>

              <div className="sync">
                <div className="sync-h"><b>SYNCHRONIZED CUSTOMISER DATA</b><span>Auto-populated from Step 1-4</span></div>
                <div className="f3">
                  <label>Model Selection
                    <span className="sel-w"><select value={model} onChange={(e) => setModel(e.target.value as ModelKey)}>
                      {(Object.keys(MODELS) as ModelKey[]).map((k) => <option key={k} value={k}>{MODELS[k].name.replace("The Urban Mid-Century", "The Urban Mid-Century").replace("The Cloud Sectional", "The Cloud Sectional")}</option>)}
                    </select><ChevronDown size={14} /></span>
                  </label>
                  <label>Fabric &amp; Colour
                    <span className="sel-w"><select value={`${fabric}|${colour}`} onChange={(e) => { const [f, c] = e.target.value.split("|"); setFabric(f as FabricKey); setColour(Number(c)); }}>
                      {(Object.keys(FABRICS) as FabricKey[]).flatMap((f) => COLOURS.map((c, i) => (
                        <option key={`${f}${i}`} value={`${f}|${i}`}>{FABRICS[f].name} · {c.label}</option>
                      )))}
                    </select><ChevronDown size={14} /></span>
                  </label>
                  <label>Seating Size
                    <span className="sel-w"><select value={seat} onChange={(e) => setSeat(e.target.value as SeatKey)}>
                      {(Object.keys(SEATS) as SeatKey[]).map((k) => <option key={k} value={k}>{SEATS[k].form}</option>)}
                    </select><ChevronDown size={14} /></span>
                  </label>
                </div>
              </div>

              <div className="f2 top">
                <label>Delivery City &amp; Pincode *<input name="city" placeholder="e.g. Bangalore, 560038" />{errors.city && <u>{errors.city}</u>}</label>
                <label>Special Dimensions or Room Requirements (Optional)<input name="notes" placeholder="e.g. Max length 96 inches, left-facing chaise" /></label>
              </div>
              <label className="check">
                <input type="checkbox" name="swatch" defaultChecked />
                <i><Check size={11} strokeWidth={3} /></i>
                <span>Send a complimentary physical fabric swatch box (including the chosen fabric and 3 curated alternatives) to my delivery address at zero cost.</span>
              </label>
              <button type="submit" className="btn btn-block btn-lg">Submit Bespoke Enquiry <Send size={13} /></button>
              <p className="priv">Protected by end-to-end craft confidentiality. No marketing spam.</p>
            </form>
          )}
        </section>
      </main>

      <footer className="footer">
        <div className="wrap">
          <div className="f-grid">
            <div>
              <div className="f-logo">SOFALIVING</div>
              <p>Architectural seating systems crafted with kiln-seasoned hardwoods, cold-cure ergonomics, and artisan European and Indian weaves. Designed for longevity and restorative residential calm.</p>
              <div className="f-meta">Direct Workshop: +91 98765 43210 (10:00 AM – 7:30 PM IST)<br />Trade Desk: trade@sofaliving.in</div>
            </div>
            <div>
              <h6>ATELIER EXPERIENCE STUDIOS</h6>
              <p className="addr"><b>Bangalore:</b> 100ft Road, Indiranagar, 560038</p>
              <p className="addr"><b>Mumbai:</b> Mathuradas Mill Compound, Lower Parel, 400013</p>
              <p className="addr"><b>Delhi NCR:</b> The Gallery on MG, Sultanpur, New Delhi 110030</p>
            </div>
            <div>
              <h6>ARCHITECT &amp; TRADE DESK</h6>
              <p>Specialized 3D asset packs (Revit / Rhino / 3ds Max) and volume project rates available for registered architects and interior studios.</p>
              <a className="trade" href="mailto:trade@sofaliving.in">Apply for Trade Account →</a>
            </div>
          </div>
          <div className="f-links">
            <div>
              {["Craftsmanship Standards", "Material Warranty", "Showroom Directory", "Custom Fabric Samples", "Privacy Policy", "Terms of Craft"].map((l) => <a key={l} href="#">{l}</a>)}
            </div>
            <span>Pan-India White-Glove Logistics</span>
          </div>
          <div className="f-bot">
            <span>© 2025 SOFALIVING Bespoke Furniture Pvt. Ltd. All rights reserved. Handcrafted with architectural precision.</span>
            <span>EST. 1998 · Atelier Bangalore &amp; Mumbai</span>
          </div>
        </div>
      </footer>
    </>
  );
}
