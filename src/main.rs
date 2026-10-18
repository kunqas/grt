use eframe::egui;
use font_kit::source::SystemSource;
use std::{fs, process::Command, sync::mpsc::{channel, Receiver, Sender}, thread};

const DEFAULT_CFG: &str = r##"(config
  (width 450.0)
  (height 110.0)
  (languages "en" "ru")
  (font-family "monospace")
  (hint-text "Translate...")
  (input-font-size 20.0)
  (result-font-size 22.0)
  (bg-color "#ffffff")
  (text-color "#000000")
  (hint-color "#969696")
  (result-color "#000000")
)"##;

struct Cfg {
    w: f32, h: f32, font_in: f32, font_out: f32,
    font_fam: String, lang_en: String, lang_ru: String, hint: String,
    bg: egui::Color32, fg: egui::Color32, hint_c: egui::Color32, res_c: egui::Color32,
}

impl Default for Cfg {
    fn default() -> Self {
        Self {
            w: 450.0, h: 110.0, font_in: 20.0, font_out: 22.0,
            font_fam: "monospace".into(), lang_en: "en".into(), lang_ru: "ru".into(), hint: "Translate...".into(),
            bg: egui::Color32::WHITE, fg: egui::Color32::BLACK,
            hint_c: egui::Color32::GRAY, res_c: egui::Color32::BLACK,
        }
    }
}

fn parse_hex(hex: &str) -> Option<egui::Color32> {
    let h = hex.trim_matches(|c| c == '"' || c == '(' || c == ')' || c == '#');
    if h.len() == 6 {
        Some(egui::Color32::from_rgb(
            u8::from_str_radix(&h[0..2], 16).ok()?,
            u8::from_str_radix(&h[2..4], 16).ok()?,
            u8::from_str_radix(&h[4..6], 16).ok()?,
        ))
    } else { None }
}

fn parse_str(l: &str) -> Option<String> {
    let (a, b) = (l.find('"')?, l.rfind('"')?);
    if a < b { Some(l[a + 1..b].into()) } else { None }
}

fn load_cfg() -> Cfg {
    let mut c = Cfg::default();
    let p = dirs::config_dir().unwrap_or_default().join("grt/config.scm");
    if !p.exists() {
        let _ = fs::create_dir_all(p.parent().unwrap());
        let _ = fs::write(&p, DEFAULT_CFG);
    }
    if let Ok(s) = fs::read_to_string(p) {
        for l in s.lines().map(str::trim).filter(|l| !l.starts_with(";;")) {
            let parts: Vec<&str> = l.split_whitespace().collect();
            if parts.len() < 2 { continue; }
            let val = parts[1].trim_matches(')');
            let num = || val.parse().ok();
            match parts[0].trim_start_matches('(') {
                "width" => if let Some(v) = num() { c.w = v; },
                "height" => if let Some(v) = num() { c.h = v; },
                "input-font-size" => if let Some(v) = num() { c.font_in = v; },
                "result-font-size" => if let Some(v) = num() { c.font_out = v; },
                "font-family" => if let Some(s) = parse_str(l) { c.font_fam = s; },
                "hint-text" => if let Some(s) = parse_str(l) { c.hint = s; },
                "languages" => {
                    let langs: Vec<&str> = l.split('"').collect();
                    if langs.len() >= 4 { c.lang_en = langs[1].into(); c.lang_ru = langs[3].into(); }
                }
                "bg-color" => if let Some(v) = parse_hex(val) { c.bg = v; },
                "text-color" => if let Some(v) = parse_hex(val) { c.fg = v; },
                "hint-color" => if let Some(v) = parse_hex(val) { c.hint_c = v; },
                "result-color" => if let Some(v) = parse_hex(val) { c.res_c = v; },
                _ => {}
            }
        }
    }
    c
}

struct App { in_txt: String, res_txt: String, cfg: Cfg, tx: Sender<String>, rx: Receiver<String> }

impl App {
    fn new(cc: &eframe::CreationContext<'_>, cfg: Cfg) -> Self {
        if !cfg.font_fam.is_empty() {
            if let Ok(handle) = SystemSource::new().select_family_by_name(&cfg.font_fam) {
                if let Some(font_handle) = handle.fonts().first() {
                    if let Ok(font) = font_handle.load() {
                        if let Some(data) = font.copy_font_data() {
                            let mut fonts = egui::FontDefinitions::default();
                            fonts.font_data.insert("custom_font".into(), egui::FontData::from_owned((*data).clone()));
                            fonts.families.get_mut(&egui::FontFamily::Monospace).unwrap().insert(0, "custom_font".into());
                            fonts.families.get_mut(&egui::FontFamily::Proportional).unwrap().insert(0, "custom_font".into());
                            cc.egui_ctx.set_fonts(fonts);
                        }
                    }
                }
            }
        }

        let mut vis = egui::Visuals::light();
        vis.panel_fill = cfg.bg; vis.extreme_bg_color = cfg.bg; vis.override_text_color = Some(cfg.fg);
        vis.widgets.noninteractive.rounding = egui::Rounding::ZERO;
        vis.widgets.inactive.rounding = egui::Rounding::ZERO;
        vis.widgets.active.rounding = egui::Rounding::ZERO;
        vis.widgets.hovered.rounding = egui::Rounding::ZERO;
        cc.egui_ctx.set_visuals(vis);
        let (tx, rx) = channel();
        Self { in_txt: String::new(), res_txt: String::new(), cfg, tx, rx }
    }
}

impl eframe::App for App {
    fn update(&mut self, ctx: &egui::Context, _frame: &mut eframe::Frame) {
        if ctx.input(|i| i.key_pressed(egui::Key::Escape)) { ctx.send_viewport_cmd(egui::ViewportCommand::Close); }
        if let Ok(r) = self.rx.try_recv() { self.res_txt = r; ctx.request_repaint(); }

        let frame = egui::Frame::none().fill(self.cfg.bg).inner_margin(12.0);

        egui::CentralPanel::default().frame(frame).show(ctx, |ui| {
            ui.spacing_mut().item_spacing = egui::vec2(0.0, 6.0);
            
            let edit = egui::TextEdit::singleline(&mut self.in_txt)
                .font(egui::FontId::proportional(self.cfg.font_in))
                .hint_text(egui::RichText::new(&self.cfg.hint).color(self.cfg.hint_c))
                .frame(false)
                .desired_width(f32::INFINITY);

            let resp = ui.add(edit);
            resp.request_focus();

            if self.in_txt.is_empty() { self.res_txt.clear(); }

            if resp.has_focus() && ctx.input(|i| i.key_pressed(egui::Key::Enter)) {
                let w = self.in_txt.trim().to_string();
                if !w.is_empty() {
                    let (tx, ctx_c) = (self.tx.clone(), ctx.clone());
                    let (l_en, l_ru) = (self.cfg.lang_en.clone(), self.cfg.lang_ru.clone());
                    thread::spawn(move || {
                        let is_cyrillic = w.chars().any(|c| ('а'..='я').contains(&c) || ('А'..='Я').contains(&c));
                        let target = format!(":{}", if is_cyrillic { l_en } else { l_ru });
                        if let Ok(out) = Command::new("trans").args(["-b", &target, &w]).output() {
                            let _ = tx.send(String::from_utf8_lossy(&out.stdout).trim().to_string());
                            ctx_c.request_repaint();
                        }
                    });
                }
            }

            if !self.res_txt.is_empty() {
                ui.add_space(4.0);
                ui.label(egui::RichText::new(&self.res_txt).size(self.cfg.font_out).color(self.cfg.res_c));
            }
        });
    }
}

fn main() -> eframe::Result<()> {
    std::env::set_var("LIBGL_ALWAYS_SOFTWARE", "1");

    let cfg = load_cfg();
    let opts = eframe::NativeOptions {
        viewport: egui::ViewportBuilder::default()
            .with_inner_size([cfg.w, cfg.h])
            .with_decorations(false)
            .with_always_on_top()
            .with_resizable(false),
        ..Default::default()
    };
    eframe::run_native("grt", opts, Box::new(move |cc| Box::new(App::new(cc, cfg))))
}
