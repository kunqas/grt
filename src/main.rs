// grt — minimalist GUI wrapper around translate-shell
// Copyright © 2026 kunqa <kunqa@disroot.org>

// This file is part of grt.

// grt is free software: you can redistribute it and/or modify it
// under the terms of the GNU General Public License as published by
// the Free Software Foundation, either version 3 of the License, or
// (at your option) any later version.

// grt is distributed in the hope that it will be useful, but WITHOUT
// ANY WARRANTY; without even the implied warranty of MERCHANTABILITY
// or FITNESS FOR A PARTICULAR PURPOSE.  See the GNU General Public
// License for more details.

// You should have received a copy of the GNU General Public License
// along with grt.  If not, see <https://www.gnu.org/licenses/>.

use eframe::egui;
use font_kit::source::SystemSource;
use std::{
    fs,
    io::{Read, Write},
    process::{Command, Stdio},
    sync::mpsc::{channel, Receiver, Sender},
    thread,
    time::{Duration, Instant},
};

// Written on first launch when ~/.config/grt/configuration.scm is absent
const DEFAULT_CFG: &str = r##"(config
  (width 450.0)
  (height 110.0)
  (languages "en" "ru")
  (scale false)
  (font-family "monospace")
  (hint-text "Translate...")
  (input-font-size 20.0)
  (result-font-size 22.0)
  (timeout 20)
  (bg-color "#ffffff")
  (text-color "#000000")
  (hint-color "#969696")
  (result-color "#000000")
)
"##;

// Frames of the text spinner shown while a translation is in flight.
const SPINNER: [&str; 4] = ["-", "\\", "|", "/"];

// ── Configuration ────────────────────────────────────────────────────────────

/// All user-visible settings loaded from `~/.config/grt/configuration.scm`.
struct Config {
    width: f32,
    height: f32,
    /// Whether the window can be resized (`(scale true)`).
    scale: bool,
    font_input: f32,
    font_result: f32,
    font_family: String,
    /// Source language code (input when text is Latin).
    lang_src: String,
    /// Target language code (input when text is Cyrillic).
    lang_dst: String,
    hint: String,
    /// Translation timeout in seconds.
    timeout: u64,
    bg: egui::Color32,
    fg: egui::Color32,
    hint_color: egui::Color32,
    result_color: egui::Color32,
}

impl Default for Config {
    fn default() -> Self {
        Self {
            width: 450.0,
            height: 110.0,
            scale: false,
            font_input: 20.0,
            font_result: 22.0,
            font_family: "monospace".into(),
            lang_src: "en".into(),
            lang_dst: "ru".into(),
            hint: "Translate...".into(),
            timeout: 20,
            bg: egui::Color32::WHITE,
            fg: egui::Color32::BLACK,
            hint_color: egui::Color32::GRAY,
            result_color: egui::Color32::BLACK,
        }
    }
}

/// Parse a `#rrggbb` hex color from a Scheme token like `"#1a2b3c"`.
fn parse_hex_color(token: &str) -> Option<egui::Color32> {
    // Strip surrounding quotes, parens, and the leading '#'.
    let hex = token
        .trim_matches(|c: char| c == '"' || c == '(' || c == ')')
        .trim_start_matches('#');
    if hex.len() == 6 {
        Some(egui::Color32::from_rgb(
            u8::from_str_radix(&hex[0..2], 16).ok()?,
            u8::from_str_radix(&hex[2..4], 16).ok()?,
            u8::from_str_radix(&hex[4..6], 16).ok()?,
        ))
    } else {
        None
    }
}

/// Return the first double-quoted string value from a config line.
fn parse_quoted_str(line: &str) -> Option<String> {
    let start = line.find('"')? + 1;
    let end = line[start..].find('"')? + start;
    Some(line[start..end].to_owned())
}

/// Load config from `~/.config/grt/configuration.scm`, creating it if absent.
/// Individual field parse errors are silently skipped; the default holds.
fn load_config() -> Config {
    let path = dirs::config_dir()
        .unwrap_or_else(|| std::path::PathBuf::from("."))
        .join("grt/configuration.scm");

    if !path.exists() {
        if let Some(parent) = path.parent() {
            let _ = fs::create_dir_all(parent);
        }
        let _ = fs::write(&path, DEFAULT_CFG);
    }

    let source = match fs::read_to_string(&path) {
        Ok(s) => s,
        Err(_) => return Config::default(),
    };

    let mut cfg = Config::default();

    for line in source.lines().map(str::trim) {
        // Skip Scheme comments.
        if line.starts_with(';') {
            continue;
        }
        let parts: Vec<&str> = line.splitn(2, char::is_whitespace).collect();
        if parts.len() < 2 {
            continue;
        }
        let key = parts[0].trim_start_matches('(');
        let rest = parts[1];
        // Strip trailing `)` to isolate the bare value.
        let val = rest.trim_end_matches(')').trim();

        match key {
            "width" => {
                if let Ok(v) = val.parse() {
                    cfg.width = v;
                }
            }
            "height" => {
                if let Ok(v) = val.parse() {
                    cfg.height = v;
                }
            }
            // (scale true) / (scale false)
            "scale" => {
                if let Ok(v) = val.parse() {
                    cfg.scale = v;
                }
            }
            "input-font-size" => {
                if let Ok(v) = val.parse() {
                    cfg.font_input = v;
                }
            }
            "result-font-size" => {
                if let Ok(v) = val.parse() {
                    cfg.font_result = v;
                }
            }
            "font-family" => {
                if let Some(s) = parse_quoted_str(rest) {
                    cfg.font_family = s;
                }
            }
            "hint-text" => {
                if let Some(s) = parse_quoted_str(rest) {
                    cfg.hint = s;
                }
            }
            "timeout" => {
                if let Ok(v) = val.parse() {
                    cfg.timeout = v;
                }
            }
            "languages" => {
                // (languages "src" "dst")
                let quoted: Vec<&str> = rest.split('"').collect();
                if quoted.len() >= 4 {
                    cfg.lang_src = quoted[1].to_owned();
                    cfg.lang_dst = quoted[3].to_owned();
                }
            }
            "bg-color" => {
                if let Some(c) = parse_hex_color(val) {
                    cfg.bg = c;
                }
            }
            "text-color" => {
                if let Some(c) = parse_hex_color(val) {
                    cfg.fg = c;
                }
            }
            "hint-color" => {
                if let Some(c) = parse_hex_color(val) {
                    cfg.hint_color = c;
                }
            }
            "result-color" => {
                if let Some(c) = parse_hex_color(val) {
                    cfg.result_color = c;
                }
            }
            _ => {}
        }
    }

    cfg
}

// ── Translation backend ──────────────────────────────────────────────────────

fn drain<R: Read + Send + 'static>(pipe: Option<R>) -> thread::JoinHandle<Vec<u8>> {
    thread::spawn(move || {
        let mut buf = Vec::new();
        if let Some(mut p) = pipe {
            let _ = p.read_to_end(&mut buf);
        }
        buf
    })
}

fn run_trans_chunk(target: &str, chunk: &str, timeout_secs: u64) -> Result<String, String> {
    // Pass text via stdin instead of argv to avoid ARG_MAX limits
    // and prevent texts starting with '-' from being parsed as CLI flags.
    let mut child = Command::new("trans")
        .args(["-b", "-no-ansi", target])
        .stdin(Stdio::piped())
        .stdout(Stdio::piped())
        .stderr(Stdio::piped())
        .spawn()
        .map_err(|e| format!("trans: {e}"))?;

    if let Some(mut stdin) = child.stdin.take() {
        let input_bytes = chunk.as_bytes().to_vec();
        thread::spawn(move || {
            let _ = stdin.write_all(&input_bytes);
        });
    }

    let out_reader = drain(child.stdout.take());
    let err_reader = drain(child.stderr.take());

    // Poll instead of blocking, so a hung network can't freeze us forever.
    let timeout = Duration::from_secs(timeout_secs);
    let deadline = Instant::now() + timeout;
    let status = loop {
        match child.try_wait() {
            Ok(Some(st)) => break st,
            Ok(None) if Instant::now() >= deadline => {
                let _ = child.kill();
                let _ = child.wait();
                // Readers are left to finish on their own: a stray
                // grandchild could still hold the pipes open.
                return Err(format!("trans: timed out after {}s", timeout.as_secs()));
            }
            Ok(None) => thread::sleep(Duration::from_millis(50)),
            Err(e) => return Err(format!("trans: {e}")),
        }
    };

    let out = String::from_utf8_lossy(&out_reader.join().unwrap_or_default())
        .trim()
        .to_owned();
    let err = String::from_utf8_lossy(&err_reader.join().unwrap_or_default())
        .trim()
        .to_owned();

    if status.success() && !out.is_empty() {
        Ok(out)
    } else if !err.is_empty() {
        Err(format!("trans: {err}"))
    } else if !out.is_empty() {
        Ok(out)
    } else {
        Err(format!("trans: no output ({status})"))
    }
}

fn run_trans(target: &str, word: &str, timeout_secs: u64) -> String {
    // Split text into safe ~1500-char chunks at newline or space boundaries
    // so Google Translate's GET URL limit never triggers HTTP 400.
    let mut chunks = Vec::new();
    let mut current = String::new();

    for line in word.split_inclusive('\n') {
        if current.len() + line.len() > 1500 && !current.is_empty() {
            chunks.push(std::mem::take(&mut current));
        }
        if line.len() > 1500 {
            for part in line.split_inclusive(' ') {
                if current.len() + part.len() > 1500 && !current.is_empty() {
                    chunks.push(std::mem::take(&mut current));
                }
                current.push_str(part);
            }
        } else {
            current.push_str(line);
        }
    }
    if !current.is_empty() {
        chunks.push(current);
    }

    let mut translated = Vec::with_capacity(chunks.len());
    for chunk in chunks {
        match run_trans_chunk(target, &chunk, timeout_secs) {
            Ok(part) => translated.push(part),
            Err(e) => return e,
        }
    }

    translated.join("\n")
}

// ── Scroll helper ────────────────────────────────────────────────────────────

/// Compute vertical scroll offset delta when LMB is held down:
/// 1) applies mouse wheel scrolling even while drag-selecting text;
/// 2) auto-scrolls smoothly when the pointer approaches or crosses the top/bottom
///    edge margin of the pane during selection.
fn compute_drag_scroll_delta(ctx: &egui::Context, rect: egui::Rect, active_drag: bool) -> f32 {
    if !active_drag {
        return 0.0;
    }

    ctx.input(|i| {
        if !i.pointer.primary_down() {
            return 0.0;
        }

        let mut delta_y = 0.0;

        // Manual wheel delta while LMB is held down (ScrollArea suppresses wheel during widget drag).
        let wheel = i.smooth_scroll_delta.y;
        if wheel != 0.0 {
            delta_y -= wheel;
        }

        // Edge auto-scroll with an inner margin so the user doesn't have to hit the exact pixel border.
        if let Some(pos) = i.pointer.interact_pos() {
            let edge_margin = 18.0;
            let top_zone = rect.top() + edge_margin;
            let bottom_zone = rect.bottom() - edge_margin;

            if pos.y < top_zone {
                let depth = (top_zone - pos.y).clamp(0.0, 60.0);
                delta_y -= 4.0 + depth * 0.35;
            } else if pos.y > bottom_zone {
                let depth = (pos.y - bottom_zone).clamp(0.0, 60.0);
                delta_y += 4.0 + depth * 0.35;
            }
        }

        delta_y
    })
}

// ── Application ──────────────────────────────────────────────────────────────

/// Main application state, owned by eframe across frames.
struct App {
    input: String,
    result: String,
    cfg: Config,
    tx: Sender<String>,
    rx: Receiver<String>,
    /// Fraction of the window height given to the input pane (0..1).
    split: f32,
    /// Number of translation requests still waiting for an answer.
    pending: usize,
    /// True once the window has been centered on the screen.
    centered: bool,
    /// True once the input box has received initial focus.
    focused: bool,
    /// Current vertical scroll offset for the input pane.
    input_scroll_y: f32,
    /// Current vertical scroll offset for the result pane.
    result_scroll_y: f32,
    /// Tracks which pane initiated the active mouse drag (0 = none, 1 = input, 2 = result).
    dragging_pane: u8,
}

impl App {
    fn new(cc: &eframe::CreationContext<'_>, cfg: Config) -> Self {
        // Load the configured font family from the system font registry.
        if !cfg.font_family.is_empty() {
            if let Ok(family) = SystemSource::new().select_family_by_name(&cfg.font_family) {
                if let Some(data) = family
                    .fonts()
                    .first()
                    .and_then(|h| h.load().ok())
                    .and_then(|f| f.copy_font_data())
                {
                    let mut defs = egui::FontDefinitions::default();
                    defs.font_data.insert(
                        "custom".into(),
                        egui::FontData::from_owned((*data).clone()).into(),
                    );
                    for family in [egui::FontFamily::Monospace, egui::FontFamily::Proportional] {
                        if let Some(list) = defs.families.get_mut(&family) {
                            list.insert(0, "custom".into());
                        }
                    }
                    cc.egui_ctx.set_fonts(defs);
                }
            }
        }

        // Flat, chromeless visual style.  `window_fill` and `panel_fill`
        // both matter: the former paints the egui root, the latter the
        // central panel below.
        let mut vis = egui::Visuals::light();
        vis.panel_fill = cfg.bg;
        vis.window_fill = cfg.bg;
        vis.extreme_bg_color = cfg.bg;
        vis.faint_bg_color = cfg.bg;
        vis.override_text_color = Some(cfg.fg);
        for w in [
            &mut vis.widgets.noninteractive,
            &mut vis.widgets.inactive,
            &mut vis.widgets.active,
            &mut vis.widgets.hovered,
        ] {
            w.corner_radius = egui::CornerRadius::ZERO;
        }
        cc.egui_ctx.set_visuals(vis);

        let (tx, rx) = channel();
        Self {
            input: String::new(),
            result: String::new(),
            cfg,
            tx,
            rx,
            split: 0.20,
            pending: 0,
            centered: false,
            focused: false,
            input_scroll_y: 0.0,
            result_scroll_y: 0.0,
            dragging_pane: 0,
        }
    }

    /// Spawn a worker thread that calls `trans -b` and sends the result back.
    fn translate(&mut self, ctx: egui::Context, word: String) {
        // Show the spinner until the answer arrives.
        self.pending += 1;
        self.result.clear();
        self.result_scroll_y = 0.0;

        let tx = self.tx.clone();
        let lang_src = self.cfg.lang_src.clone();
        let lang_dst = self.cfg.lang_dst.clone();
        let timeout = self.cfg.timeout;

        thread::spawn(move || {
            // Compare Cyrillic vs Latin character counts so mixed texts
            // translate in the dominant direction instead of triggering on a single char.
            let mut cyr = 0usize;
            let mut lat = 0usize;
            for c in word.chars() {
                if matches!(c, 'а'..='я' | 'А'..='Я' | 'ё' | 'Ё') {
                    cyr += 1;
                } else if c.is_ascii_alphabetic() {
                    lat += 1;
                }
            }
            // Explicit source:target prevents Google auto-detect from returning
            // untranslated text when technical terms dominate.
            let target = if cyr > lat {
                format!("{}:{}", lang_dst, lang_src)
            } else {
                format!("{}:{}", lang_src, lang_dst)
            };

            let _ = tx.send(run_trans(&target, &word, timeout));
            ctx.request_repaint();
        });
    }
}

impl eframe::App for App {
    fn ui(&mut self, ui: &mut egui::Ui, _frame: &mut eframe::Frame) {
        let ctx = ui.ctx().clone();

        // Center the window once. The monitor size may be unknown on the
        // first frames, so retry until egui can compute the position.
        if !self.centered {
            if let Some(cmd) = egui::ViewportCommand::center_on_screen(&ctx) {
                ctx.send_viewport_cmd(cmd);
                self.centered = true;
            }
        }

        if ctx.input(|i| i.key_pressed(egui::Key::Escape)) {
            ctx.send_viewport_cmd(egui::ViewportCommand::Close);
        }

        // Drain all finished translations; the last one wins.
        while let Ok(text) = self.rx.try_recv() {
            self.pending = self.pending.saturating_sub(1);
            // Drop the answer if the input was cleared in the meantime.
            if !self.input.trim().is_empty() {
                self.result = text;
            }
        }

        // Enter translates, Shift+Enter inserts a newline.
        // Must run before the TextEdit is drawn: consuming Enter here stops
        // the TextEdit from inserting '\n'. Shift+Enter is left untouched,
        // so the TextEdit handles it itself.
        let translate_pressed = ctx.input_mut(|i| {
            !i.modifiers.shift && i.consume_key(egui::Modifiers::NONE, egui::Key::Enter)
        });

        if translate_pressed {
            let word = self.input.trim().to_owned();
            if !word.is_empty() {
                self.translate(ctx.clone(), word);
            }
        }

        // fill the whole viewport
        ui.painter().rect_filled(ui.max_rect(), 0.0, self.cfg.bg);

        let total = ui.max_rect();
        let margin = 12.0;
        let divider_h = 4.0; // height of the drag handle

        // available height after top/bottom margins
        let inner_h = total.height() - margin * 2.0;

        // Clamp split so each pane has at least 24 px
        let min_frac = 24.0 / inner_h.max(48.0);
        self.split = self.split.clamp(min_frac, 1.0 - min_frac);

        let top_h = (inner_h - divider_h) * self.split;
        let bot_h = (inner_h - divider_h) * (1.0 - self.split);

        let input_rect = egui::Rect::from_min_size(
            total.min + egui::vec2(margin, margin),
            egui::vec2(total.width() - margin * 2.0, top_h),
        );
        let result_rect = egui::Rect::from_min_size(
            total.min + egui::vec2(margin, margin + top_h + divider_h),
            egui::vec2(total.width() - margin * 2.0, bot_h),
        );

        // Track which pane started a mouse drag so wheel/edge scrolling stays bound to it.
        ctx.input(|i| {
            if i.pointer.primary_pressed() {
                if let Some(pos) = i.pointer.interact_pos() {
                    if input_rect.contains(pos) {
                        self.dragging_pane = 1;
                    } else if result_rect.contains(pos) {
                        self.dragging_pane = 2;
                    } else {
                        self.dragging_pane = 0;
                    }
                }
            } else if !i.pointer.primary_down() {
                self.dragging_pane = 0;
            }
        });

        // ── Input pane ──
        let input_scroll_delta =
            compute_drag_scroll_delta(&ctx, input_rect, self.dragging_pane == 1);
        if input_scroll_delta != 0.0 {
            self.input_scroll_y = (self.input_scroll_y + input_scroll_delta).max(0.0);
            ctx.request_repaint();
        }

        let mut input_ui = ui.new_child(
            egui::UiBuilder::new()
                .max_rect(input_rect)
                .layout(egui::Layout::top_down(egui::Align::LEFT)),
        );
        input_ui.spacing_mut().item_spacing = egui::vec2(0.0, 0.0);
        input_ui.shrink_clip_rect(input_rect);

        let mut edit_resp = None;
        let input_scroll_out = egui::ScrollArea::vertical()
            .id_salt("input_scroll")
            // Use mouse wheel only so drag-selecting text does not fight ScrollArea dragging.
            .scroll_source(egui::scroll_area::ScrollSource::MOUSE_WHEEL)
            .vertical_scroll_offset(self.input_scroll_y)
            .auto_shrink([false, false])
            .min_scrolled_height(0.0)
            .show(&mut input_ui, |ui| {
                let edit = egui::TextEdit::multiline(&mut self.input)
                    .font(egui::FontId::proportional(self.cfg.font_input))
                    // RichText ignores the TextEdit font, so the hint needs
                    // its own size, otherwise it renders smaller than input.
                    .hint_text(
                        egui::RichText::new(&self.cfg.hint)
                            .size(self.cfg.font_input)
                            .color(self.cfg.hint_color),
                    )
                    .frame(egui::Frame::NONE)
                    .desired_width(f32::INFINITY);

                edit_resp = Some(ui.add(edit));
            });
        self.input_scroll_y = input_scroll_out.state.offset.y;

        // Focus the input field only once on startup so clicking the result
        // pane allows independent Ctrl+A selection without focus stealing.
        let resp = edit_resp.unwrap();
        if !self.focused {
            resp.request_focus();
            self.focused = true;
        }

        if self.input.is_empty() {
            self.result.clear();
            self.input_scroll_y = 0.0;
        }

        // ── Drag divider ──
        let divider_rect = egui::Rect::from_min_size(
            total.min + egui::vec2(0.0, margin + top_h),
            egui::vec2(total.width(), divider_h),
        );
        let div_id = ui.id().with("divider");
        let div_resp = ui.interact(divider_rect, div_id, egui::Sense::drag());

        // Subtle line; brighten on hover/drag.
        let line_color = if div_resp.hovered() || div_resp.dragged() {
            egui::Color32::from_gray(160)
        } else {
            egui::Color32::from_gray(210)
        };
        ui.painter().hline(
            divider_rect.x_range(),
            divider_rect.center().y,
            egui::Stroke::new(1.0, line_color),
        );
        if div_resp.dragged() {
            let delta = div_resp.drag_delta().y;
            self.split += delta / inner_h;
        }
        ctx.output_mut(|o| {
            if div_resp.hovered() || div_resp.dragged() {
                o.cursor_icon = egui::CursorIcon::ResizeVertical;
            }
        });

        // ── Result pane (scrollable) ──
        let loading = self.pending > 0 && !self.input.trim().is_empty();

        if loading || !self.result.is_empty() {
            let result_scroll_delta =
                compute_drag_scroll_delta(&ctx, result_rect, self.dragging_pane == 2);
            if result_scroll_delta != 0.0 {
                self.result_scroll_y = (self.result_scroll_y + result_scroll_delta).max(0.0);
                ctx.request_repaint();
            }

            let mut result_ui = ui.new_child(egui::UiBuilder::new().max_rect(result_rect));
            result_ui.shrink_clip_rect(result_rect);
            let result_scroll_out = egui::ScrollArea::vertical()
                .id_salt("result_scroll")
                .scroll_source(egui::scroll_area::ScrollSource::MOUSE_WHEEL)
                .vertical_scroll_offset(self.result_scroll_y)
                .auto_shrink([false, false])
                .min_scrolled_height(0.0)
                .show(&mut result_ui, |ui| {
                    // While waiting: animated spinner. Afterwards: read-only TextEdit
                    // so Ctrl+A and mouse drag-selection work independently in this pane.
                    if loading {
                        let t = ctx.input(|i| i.time);
                        let spin = SPINNER[(t * 10.0) as usize % SPINNER.len()];
                        ui.add(egui::Label::new(
                            egui::RichText::new(spin)
                                .size(self.cfg.font_result)
                                .color(self.cfg.result_color),
                        ));
                    } else {
                        let mut readonly_text = self.result.as_str();
                        ui.add(
                            egui::TextEdit::multiline(&mut readonly_text)
                                .font(egui::FontId::proportional(self.cfg.font_result))
                                .text_color(self.cfg.result_color)
                                .frame(egui::Frame::NONE)
                                .desired_width(f32::INFINITY),
                        );
                    }
                });
            self.result_scroll_y = result_scroll_out.state.offset.y;

            // Keep animating while the spinner is visible.
            if loading {
                ctx.request_repaint_after(Duration::from_millis(80));
            }
        }
    }
}

// ── Entry point ───────────────────────────────────────────────────────────────

fn main() -> eframe::Result<()> {
    let cfg = load_config();
    let opts = eframe::NativeOptions {
        viewport: egui::ViewportBuilder::default()
            .with_inner_size([cfg.width, cfg.height])
            .with_decorations(false)
            .with_always_on_top()
            // Resizable only when `(scale true)` is set in the config.
            .with_resizable(cfg.scale),
        ..Default::default()
    };

    eframe::run_native(
        "grt",
        opts,
        Box::new(move |cc| Ok(Box::new(App::new(cc, cfg)))),
    )
}
