#!/usr/bin/env python3
"""Generate the 1:1 paper alignment template from elitebook_645_g9_htpc.scad.

Reads the hardware parameters straight from the OpenSCAD source (no OpenSCAD
install needed) and writes, in docs/:
  1_TO_1_PRINTABLE_ALIGNMENT_TEMPLATE.svg  full-size drawing
  ALIGNMENT_TEMPLATE_A3.pdf                one A3 landscape sheet + A4 checklist
  ALIGNMENT_TEMPLATE_A4_TILED.pdf          A4 landscape sheets to tape together + checklist

The drawing uses the same view as the .scad and the reference photo
PXL_20261025_100633829.jpg: hinge at the BOTTOM, RJ-45 daughterboard on the
LEFT, board components facing up. Standard library only:

    python tools/make_alignment_template.py
"""
import datetime
import json
import math
import re
import zlib
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
SCAD = ROOT / 'elitebook_645_g9_htpc.scad'
DOCS = ROOT / 'docs'

MM_TO_PT = 72 / 25.4

# Drawing layout (mm): space around the enclosure for header, port labels and rulers
LEFT, TOP, RIGHT_MARGIN, BOTTOM_MARGIN = 28.0, 40.0, 22.0, 18.0

INK, GREY, LIGHT_GREY = '#0f172a', '#64748b', '#94a3b8'
RED, BLUE, GREEN, PURPLE = '#dc2626', '#2563eb', '#059669', '#7c3aed'
ORANGE, ORANGE_DK, ORANGE_LT = '#f59e0b', '#b45309', '#fde68a'
NAVY, MAGENTA, PRINTED = '#1e3a8a', '#db2777', '#cbd5e1'

MB_DESC = ['Front-left, next to SSD connector', 'Front-middle, left of battery connector',
           'Centre, between the two SODIMMs', 'Front-right, left of WWAN slot',
           'Rear-left, end of VRM inductors', 'Rear-right, on port bracket near hinge']
DB_DESC = ['Daughterboard front', 'Daughterboard rear (behind RJ-45)']
FAN_DESC = ['Fan tab front-left (M2x4 2-tri)', 'Fan tab rear-left (M2x4 1-tri)', 'Fan tab right (M2x4 3-tri)']
RIGHT_PORT_NAMES = ['USB-C PD/DP', 'USB-A #1', 'USB-A #2', 'HDMI 2.0', 'DC-in / Audio']
LEFT_PORT_NAMES = ['RJ-45', 'USB-A']

# Helvetica advance widths (1/1000 em) for ASCII 32..126, used to anchor PDF text
HELV = [278, 278, 355, 556, 556, 889, 667, 191, 333, 333, 389, 584, 278, 333, 278, 278,
        556, 556, 556, 556, 556, 556, 556, 556, 556, 556, 278, 278, 584, 584, 584, 556, 1015,
        667, 667, 722, 722, 667, 611, 778, 722, 278, 500, 667, 556, 833, 722, 778, 667, 778,
        722, 667, 611, 722, 667, 944, 667, 667, 611, 278, 278, 278, 469, 556, 333,
        556, 556, 500, 556, 556, 278, 556, 556, 222, 222, 500, 222, 833, 556, 556, 556, 556,
        333, 500, 278, 556, 500, 722, 500, 500, 500, 334, 260, 334, 584]


# ---------------------------------------------------------------------------
# Parameters
# ---------------------------------------------------------------------------
def load_params(path):
    """Top-level numeric/list/bool assignments from the .scad (expressions are skipped)."""
    src = path.read_text(encoding='utf-8')
    src = re.sub(r'/\*.*?\*/', '', src, flags=re.S)
    src = re.sub(r'//[^\n]*', '', src)
    params = {}
    for name, rhs in re.findall(r'^\s*(\w+)\s*=\s*([^;]+);', src, flags=re.M):
        try:
            params.setdefault(name, json.loads(rhs))
        except ValueError:
            pass
    return params


def extents(P):
    """Outer enclosure extents in the laptop frame: (x0, y0, x1, y1)."""
    wall, lo = P['wall_thick'], P['lap_origin']
    x0, y0 = lo[0] - wall, lo[1] - wall
    return x0, y0, x0 + P['inner_length'] + 2 * wall, y0 + P['inner_width'] + 2 * wall


def template_size(P):
    x0, y0, x1, y1 = extents(P)
    return LEFT + (x1 - x0) + RIGHT_MARGIN, TOP + (y1 - y0) + BOTTOM_MARGIN


def hole_list(P):
    """[(id, x, y, colour, description, post height)] for every screw post."""
    pcb_top = P['standoff_h'] + P['pcb_th']
    post_h = pcb_top + 1.5
    holes = []

    def add(prefix, pts, col, desc, h, numbered=True):
        for i, (x, y) in enumerate(pts):
            hid = f'{prefix}-{i + 1}' if numbered else prefix
            holes.append((hid, x, y, col, desc[i] if i < len(desc) else '', h))

    add('MB', P['main_board_holes'], RED, MB_DESC, P['standoff_h'])
    add('DB', P['daughter_holes'], BLUE, DB_DESC, P['standoff_h'])
    add('FAN', P['fan_holes'], GREEN, FAN_DESC, P['standoff_h'])
    add('SSD', [P['ssd_screw']], GREEN, ['SSD far-end screw'], post_h, numbered=False)
    if P.get('keep_wwan', True):
        add('WWAN', [P['wwan_screw']], GREEN, ['WWAN adapter far-end screw'], post_h, numbered=False)
    return holes


def port_list(P):
    """[(wall, name, [y_centre, width, height, z_above_board])]"""
    ports = [('Right', RIGHT_PORT_NAMES[i] if i < len(RIGHT_PORT_NAMES) else f'Port {i + 1}', p)
             for i, p in enumerate(P['right_ports'])]
    if P.get('include_audio_cutout'):
        ports.append(('Right', '3.5 mm audio', P['audio_port']))
    ports += [('Left', LEFT_PORT_NAMES[i] if i < len(LEFT_PORT_NAMES) else f'Port {i + 1}', p)
              for i, p in enumerate(P['left_ports'])]
    return ports


# ---------------------------------------------------------------------------
# Vector canvas (mm, y down) with SVG and PDF back ends
# ---------------------------------------------------------------------------
class Canvas:
    def __init__(self):
        self.ops = []

    def path(self, pts, closed=False, **style):
        self.ops.append(('path', [tuple(p) for p in pts], closed, style))

    def line(self, x1, y1, x2, y2, **style):
        self.path([(x1, y1), (x2, y2)], **style)

    def rect(self, x, y, w, h, **style):
        self.path([(x, y), (x + w, y), (x + w, y + h), (x, y + h)], True, **style)

    def circle(self, cx, cy, r, **style):
        self.ops.append(('circle', cx, cy, r, style))

    def text(self, x, y, s, size=2.6, anchor='start', bold=False, color=INK, rotate=0):
        self.ops.append(('text', x, y, s, size, anchor, bold, color, rotate))


def rounded_rect_pts(x, y, w, h, r, n=8):
    r = max(0.0, min(r, w / 2, h / 2))
    pts = []
    for cx, cy, a0 in ((x + w - r, y + r, -90), (x + w - r, y + h - r, 0),
                       (x + r, y + h - r, 90), (x + r, y + r, 180)):
        for i in range(n + 1):
            a = math.radians(a0 + 90 * i / n)
            pts.append((cx + r * math.cos(a), cy + r * math.sin(a)))
    return pts


def stadium_pts(cx, y_top, y_bot, r, n=12):
    """Vertical slot: semicircle around (cx, y_top) then around (cx, y_bot)."""
    pts = [(cx + r * math.cos(math.radians(180 + 180 * i / n)),
            y_top + r * math.sin(math.radians(180 + 180 * i / n))) for i in range(n + 1)]
    pts += [(cx + r * math.cos(math.radians(180 * i / n)),
             y_bot + r * math.sin(math.radians(180 * i / n))) for i in range(n + 1)]
    return pts


def text_width(s, size, bold=False):
    w = sum(HELV[ord(ch) - 32] if 32 <= ord(ch) <= 126 else 556 for ch in s)
    return w * size / 1000 * (1.06 if bold else 1.0)


def _xml(s):
    return s.replace('&', '&amp;').replace('<', '&lt;').replace('>', '&gt;').replace('"', '&quot;')


def _svg_style(st):
    out = f' fill="{st.get("fill") or "none"}"'
    if st.get('stroke'):
        out += f' stroke="{st["stroke"]}" stroke-width="{st.get("width", 0.25):g}" stroke-linejoin="round"'
        if st.get('dash'):
            out += f' stroke-dasharray="{",".join(f"{d:g}" for d in st["dash"])}"'
    return out


def to_svg(c, w, h, title):
    out = ['<?xml version="1.0" encoding="UTF-8"?>',
           f'<svg xmlns="http://www.w3.org/2000/svg" width="{w:g}mm" height="{h:g}mm" viewBox="0 0 {w:g} {h:g}">',
           f'  <title>{_xml(title)}</title>',
           f'  <rect width="{w:g}" height="{h:g}" fill="#ffffff"/>']
    for op in c.ops:
        if op[0] == 'path':
            _, pts, closed, st = op
            d = 'M' + ' L'.join(f'{x:.3f},{y:.3f}' for x, y in pts) + (' Z' if closed else '')
            out.append(f'  <path d="{d}"{_svg_style(st)}/>')
        elif op[0] == 'circle':
            _, cx, cy, r, st = op
            out.append(f'  <circle cx="{cx:.3f}" cy="{cy:.3f}" r="{r:.3f}"{_svg_style(st)}/>')
        else:
            _, x, y, s, size, anchor, bold, color, rot = op
            weight = ' font-weight="bold"' if bold else ''
            tr = f' transform="rotate({rot:g} {x:.3f} {y:.3f})"' if rot else ''
            out.append(f'  <text x="{x:.3f}" y="{y:.3f}" font-family="Helvetica, Arial, sans-serif" '
                       f'font-size="{size:g}" fill="{color}" text-anchor="{anchor}"{weight}{tr}>{_xml(s)}</text>')
    out.append('</svg>')
    return '\n'.join(out) + '\n'


def _rgb(hex_colour):
    h = hex_colour.lstrip('#')
    return ' '.join(f'{int(h[i:i + 2], 16) / 255:.3f}' for i in (0, 2, 4))


def _pdf_str(s):
    raw = s.encode('cp1252', errors='replace').decode('latin-1')
    return raw.replace('\\', '\\\\').replace('(', '\\(').replace(')', '\\)')


def pdf_ops(ops):
    """Content-stream operators for canvas ops, in a mm / y-down user space."""
    out = []
    for op in ops:
        if op[0] in ('path', 'circle'):
            st = op[-1]
            g = ['q', '1 j']
            if st.get('fill'):
                g.append(f'{_rgb(st["fill"])} rg')
            if st.get('stroke'):
                g.append(f'{_rgb(st["stroke"])} RG {st.get("width", 0.25):.3f} w')
                g.append(f'[{" ".join(f"{d:.3f}" for d in st["dash"])}] 0 d' if st.get('dash') else '[] 0 d')
            if op[0] == 'path':
                pts, closed = op[1], op[2]
                g.append(f'{pts[0][0]:.3f} {pts[0][1]:.3f} m')
                g += [f'{x:.3f} {y:.3f} l' for x, y in pts[1:]]
                if closed:
                    g.append('h')
            else:
                cx, cy, r = op[1:4]
                k = 0.5523 * r
                g.append(f'{cx + r:.3f} {cy:.3f} m')
                for (ax, ay), (bx, by), (ex, ey) in (
                        ((cx + r, cy + k), (cx + k, cy + r), (cx, cy + r)),
                        ((cx - k, cy + r), (cx - r, cy + k), (cx - r, cy)),
                        ((cx - r, cy - k), (cx - k, cy - r), (cx, cy - r)),
                        ((cx + k, cy - r), (cx + r, cy - k), (cx + r, cy))):
                    g.append(f'{ax:.3f} {ay:.3f} {bx:.3f} {by:.3f} {ex:.3f} {ey:.3f} c')
                g.append('h')
            fill, stroke = bool(st.get('fill')), bool(st.get('stroke'))
            g.append('B' if fill and stroke else 'f' if fill else 'S' if stroke else 'n')
            g.append('Q')
            out.append('\n'.join(g))
        else:
            _, x, y, s, size, anchor, bold, color, rot = op
            ca, sa = math.cos(math.radians(rot)), math.sin(math.radians(rot))
            shift = {'start': 0, 'middle': -0.5, 'end': -1}[anchor] * text_width(s, size, bold)
            x, y = x + shift * ca, y + shift * sa
            font = '/F2' if bold else '/F1'
            out.append(f'q {_rgb(color)} rg BT {font} {size:.3f} Tf {ca:.4f} {sa:.4f} {sa:.4f} {-ca:.4f} '
                       f'{x:.3f} {y:.3f} Tm ({_pdf_str(s)}) Tj ET Q')
    return out


class Pdf:
    def __init__(self):
        self.pages = []

    def add_page(self, w_mm, h_mm, parts):
        """parts: [(ops, clip_rect_mm or None, (dx, dy))] drawn in page mm coordinates."""
        s = [f'q {MM_TO_PT:.6f} 0 0 {-MM_TO_PT:.6f} 0 {h_mm * MM_TO_PT:.3f} cm']
        for ops, clip, (dx, dy) in parts:
            s.append('q')
            if clip:
                s.append(f'{clip[0]:.3f} {clip[1]:.3f} {clip[2]:.3f} {clip[3]:.3f} re W n')
            s.append(f'1 0 0 1 {dx:.3f} {dy:.3f} cm')
            s += pdf_ops(ops)
            s.append('Q')
        s.append('Q')
        self.pages.append((w_mm, h_mm, '\n'.join(s).encode('latin-1')))

    def save(self, path):
        objs = [None, None]
        objs.append(b'<< /Type /Font /Subtype /Type1 /BaseFont /Helvetica /Encoding /WinAnsiEncoding >>')
        objs.append(b'<< /Type /Font /Subtype /Type1 /BaseFont /Helvetica-Bold /Encoding /WinAnsiEncoding >>')
        kids = []
        for w, h, content in self.pages:
            data = zlib.compress(content)
            objs.append(b'<< /Length %d /Filter /FlateDecode >>\nstream\n' % len(data) + data + b'\nendstream')
            objs.append((f'<< /Type /Page /Parent 2 0 R /MediaBox [0 0 {w * MM_TO_PT:.2f} {h * MM_TO_PT:.2f}] '
                         f'/Resources << /Font << /F1 3 0 R /F2 4 0 R >> >> /Contents {len(objs)} 0 R >>').encode())
            kids.append(len(objs))
        # PrintScaling /None makes Acrobat-style viewers default to "Actual size"
        objs[0] = b'<< /Type /Catalog /Pages 2 0 R /ViewerPreferences << /PrintScaling /None >> >>'
        objs[1] = (f'<< /Type /Pages /Kids [{" ".join(f"{k} 0 R" for k in kids)}] '
                   f'/Count {len(kids)} >>').encode()
        out = bytearray(b'%PDF-1.6\n%\xe2\xe3\xcf\xd3\n')
        offsets = []
        for i, body in enumerate(objs, 1):
            offsets.append(len(out))
            out += f'{i} 0 obj\n'.encode() + body + b'\nendobj\n'
        xref = len(out)
        out += f'xref\n0 {len(objs) + 1}\n0000000000 65535 f \n'.encode()
        out += b''.join(f'{o:010d} 00000 n \n'.encode() for o in offsets)
        out += f'trailer\n<< /Size {len(objs) + 1} /Root 1 0 R >>\nstartxref\n{xref}\n%%EOF\n'.encode()
        path.write_bytes(bytes(out))


# ---------------------------------------------------------------------------
# Template drawing
# ---------------------------------------------------------------------------
LABEL_POS = {  # per-hole label offset from the hole centre (paper mm) + anchor
    'DB-1': (3.6, 4.6, 'start'), 'DB-2': (3.6, -3.0, 'start'),
    'FAN-1': (3.6, 4.6, 'start'), 'FAN-3': (-3.6, -3.0, 'end'), 'SSD': (3.6, -3.0, 'start'),
    'MB-6': (-3.6, -3.0, 'end'), 'MB-4': (-3.6, -3.0, 'end'),
    'WWAN': (-3.6, 4.6, 'end'),
}


def draw_header(c, P, width):
    date = datetime.date.today().isoformat()
    c.text(8, 8, 'HP EliteBook 645 G9 HTPC - 1:1 board alignment template', size=5, bold=True)
    c.text(8, 13.5, f'Generated from elitebook_645_g9_htpc.scad on {date}. Print at 100 % / "Actual size" '
                    '- never "Fit to page" - and measure the 100 mm bar before trusting anything.', size=2.6)
    c.text(8, 17.5, 'View matches photo PXL_20261025_100633829: hinge edge at the BOTTOM, RJ-45 daughterboard '
                    'on the LEFT. Lay the bare boards components-UP (keyboard side on the paper).', size=2.6)
    c.text(8, 21.5, 'Coordinates are the .scad laptop frame: X = mm from the laptop\'s left outer edge, '
                    'Y = mm from the hinge edge. The rulers and 10 mm grid use the same frame.', size=2.6)

    # 100 mm calibration bar
    bx, by = width - 112, 4.0
    for i in range(10):
        c.rect(bx + 10 * i, by, 10, 4, fill=INK if i % 2 == 0 else '#ffffff', stroke=INK, width=0.2)
    for v in (0, 50, 100):
        c.text(bx + v, by + 7.2, f'{v}', size=2.4, anchor='middle', bold=True)
    c.text(bx + 50, by + 11, 'CALIBRATION: must measure exactly 100.0 mm', size=2.4, anchor='middle', bold=True)

    # Legend
    x, y = 8.0, 28.5
    items = [('dot', RED, 'main board holes (M2)'), ('dot', BLUE, 'daughterboard holes'),
             ('dot', GREEN, 'fan / SSD / WWAN posts'), ('box', ORANGE, 'wall cut-outs'),
             ('box', LIGHT_GREY, 'printed ribs, posts, cradles'), ('ring', PURPLE, 'VESA keyholes in floor'),
             ('dash', NAVY, 'board outlines (photo estimate)'), ('line', GREY, 'components (photo estimate)')]
    for kind, col, label in items:
        if kind == 'dot':
            c.circle(x + 1.2, y - 0.9, 1.1, stroke=col, width=0.35)
        elif kind == 'box':
            c.rect(x, y - 2.2, 2.6, 2.6, fill=col, stroke=GREY, width=0.15)
        elif kind == 'ring':
            c.circle(x + 1.2, y - 0.9, 1.2, stroke=col, width=0.3, dash=(0.6, 0.4))
        else:
            c.line(x, y - 0.9, x + 2.8, y - 0.9, stroke=col, width=0.35, dash=(1.0, 0.6) if kind == 'dash' else None)
        c.text(x + 4, y, label, size=2.4)
        x += 4 + text_width(label, 2.4) + 6


def draw_template(c, P, targets=()):
    wall, lo = P['wall_thick'], P['lap_origin']
    il, iw = P['inner_length'], P['inner_width']
    ex0, ey0, ex1, ey1 = extents(P)
    cx0, cy0, cx1, cy1 = lo[0], lo[1], lo[0] + il, lo[1] + iw  # cavity
    width, _ = template_size(P)

    def pt(X, Y):
        return LEFT + X - ex0, TOP + ey1 - Y

    def box(x0, y0, x1, y1, **st):
        x, y = pt(x0, y1)
        c.rect(x, y, x1 - x0, y1 - y0, **st)

    def bbox(b, **st):
        box(b[0][0], b[0][1], b[1][0], b[1][1], **st)

    def label(X, Y, s, size=2.2, color=GREY, **kw):
        x, y = pt(X, Y)
        c.text(x, y, s, size=size, color=color, **kw)

    comp = dict(stroke=GREY, width=0.25)

    draw_header(c, P, width)

    # Walls, cavity and grid
    x, y = pt(ex0, ey1)
    c.path(rounded_rect_pts(x, y, ex1 - ex0, ey1 - ey0, P['corner_rad']), True,
           fill='#e5e7eb', stroke=INK, width=0.4)
    x, y = pt(cx0, cy1)
    c.path(rounded_rect_pts(x, y, il, iw, P['corner_rad'] - wall), True, fill='#ffffff', stroke=GREY, width=0.3)
    for X in range(math.ceil(cx0 / 10) * 10, int(cx1) + 1, 10):
        c.line(*pt(X, cy0), *pt(X, cy1), stroke=PRINTED if X % 50 == 0 else '#e2e8f0', width=0.25 if X % 50 == 0 else 0.15)
    for Y in range(math.ceil(cy0 / 10) * 10, int(cy1) + 1, 10):
        c.line(*pt(cx0, Y), *pt(cx1, Y), stroke=PRINTED if Y % 50 == 0 else '#e2e8f0', width=0.25 if Y % 50 == 0 else 0.15)

    # Wall cut-outs (dark = through-cut, light = 1.4 mm thinned recess around it)
    recess = wall - P['port_wall_t']
    for side, name, p in port_list(P):
        yc, w = p[0], p[1]
        if side == 'Right':
            box(ex1 - recess, yc - w / 2 - 3, ex1, yc + w / 2 + 3, fill=ORANGE_LT)
            box(cx1, yc - w / 2, ex1, yc + w / 2, fill=ORANGE, stroke=ORANGE_DK, width=0.25)
            x, y = pt(ex1, yc)
            c.text(x + 3.4, y, name, size=2.3, anchor='middle', rotate=-90, color=ORANGE_DK, bold=True)
        else:
            box(ex0, yc - w / 2 - 3, ex0 + recess, yc + w / 2 + 3, fill=ORANGE_LT)
            box(ex0, yc - w / 2, cx0, yc + w / 2, fill=ORANGE, stroke=ORANGE_DK, width=0.25)
            x, y = pt(ex0, yc)
            c.text(x - 1.0, y, name, size=2.3, anchor='middle', rotate=-90, color=ORANGE_DK, bold=True)
    xl = P['exhaust_x'][0]
    while xl <= P['exhaust_x'][1] - 4.5 + 1e-9:
        box(xl, ey0, xl + 4.5, cy0, fill=ORANGE, stroke=ORANGE_DK, width=0.2)
        xl += 6.5
    x, y = pt(sum(P['exhaust_x']) / 2, ey0)
    c.text(x, y + 3.0, 'rear exhaust louvres', size=2.3, anchor='middle', color=ORANGE_DK, bold=True)
    x, y = pt(230, ey0)
    c.text(x, y + 3.0, 'REAR - HINGE EDGE', size=2.3, anchor='middle', bold=True)
    if 'pwr_btn_x' in P and 'pwr_btn_d' in P:
        pb, d = P['pwr_btn_x'], P['pwr_btn_d']
        box(pb - d / 2, cy1, pb + d / 2, ey1, fill=ORANGE, stroke=ORANGE_DK, width=0.25)
        label(pb, cy1 - 3.4, f'power button bore {d:g}', anchor='middle', color=ORANGE_DK)
        label(185, cy1 - 3.4, 'FRONT - BATTERY EDGE', anchor='middle', color=INK, bold=True)
    else:
        label(185, cy1 - 3.4, 'FRONT - BATTERY EDGE (BIOS Auto-Power on AC)', anchor='middle', color=INK, bold=True)
    x, y = pt(ex1, (cy0 + cy1) / 2)
    c.text(x + 3.4, y, 'RIGHT SIDE', size=2.3, anchor='middle', rotate=-90, bold=True)
    x, y = pt(ex0, (cy0 + cy1) / 2)
    c.text(x - 1.0, y, 'LEFT SIDE', size=2.3, anchor='middle', rotate=-90, bold=True)

    # Components (photo estimates)
    bbox(P['ram_shield'], **comp)
    label((P['ram_shield'][0][0] + P['ram_shield'][1][0]) / 2, P['ram_shield'][1][1] - 5,
          'RAM SHIELD (2x DDR4 SODIMM)', anchor='middle')
    bbox(P['fan_housing'], dash=(1.5, 1.0), **comp)
    fx, fy = pt(*P['fan_center'])
    c.circle(fx, fy, P['fan_intake_r'], **comp)
    c.text(fx, fy + 1, f'BLOWER FAN (intake {2 * P["fan_intake_r"]:g})', size=2.2, color=GREY, anchor='middle')
    bbox(P['fin_stack'], fill='#f1f5f9', **comp)
    label((P['fin_stack'][0][0] + P['fin_stack'][1][0]) / 2, P['fin_stack'][0][1] + 7,
          'HEATSINK FIN STACK', anchor='middle')
    bbox(P['cpu_plate'], **comp)
    label((P['cpu_plate'][0][0] + P['cpu_plate'][1][0]) / 2, P['cpu_plate'][0][1] + 15, 'CPU PLATE', anchor='middle')
    bbox(P['ssd_box'], **comp)
    label(P['ssd_box'][0][0] + 10, P['ssd_box'][0][1] + 4, 'M.2 2280 SSD')
    bbox(P['ribbon_box'], dash=(0.6, 0.6), **comp)
    bbox(P['wlan_box'], **comp)
    label((P['wlan_box'][0][0] + P['wlan_box'][1][0]) / 2, P['wlan_box'][0][1] + 4, 'Wi-Fi', anchor='middle')
    if P.get('keep_wwan', True):
        bbox(P['wwan_box'], **comp)
        label((P['wwan_box'][0][0] + P['wwan_box'][1][0]) / 2, P['wwan_box'][0][1] + 20,
              'WWAN>USB', anchor='middle')

    # 2.5" drive (if configured in .scad)
    if 'drive_x0' in P:
        dx0, dy0, dl, dw = P['drive_x0'], P['drive_y0'], P['drive_len'], P['drive_wid']
    # v5 ultra-slim profile (no 2.5" bay)
        box(dx0, dy0, dx0 + dl, dy0 + dw, stroke=INK, width=0.3, dash=(2.0, 1.2))
        label(dx0 + dl / 2, dy0 + dw / 2 + 1, '2.5" DRIVE', anchor='middle', color=INK, bold=True)
        pass
        pass
        pass
        for ry in (dy0 - 3.3, dy0 + dw + 0.3):
            box(dx0 - 2, ry, dx0 + dl + 2, ry + 3.0, stroke=GREY, width=0.15, dash=(1.0, 0.6))
        box(dx0 + dl, dy0 + 12, dx0 + dl + 16, dy0 + 57, dash=(1.0, 0.6), **comp)
        label(dx0 + dl + 8, dy0 + 34.5, 'SATA-USB', anchor='middle', rotate=-90)
        if 'drive_cable_slot' in P:
            sy, sw = P['drive_cable_slot'][0], P['drive_cable_slot'][1]
            box(cx1, sy - sw / 2, cx1 + wall, sy + sw / 2, fill='#ffffff', stroke=INK, width=0.2)
            label(cx1 - 2, sy + 4.2, 'drive cable slot (top of wall)', anchor='end')
                
        


    if False:  # Board-mounted right ports under X80 R bracket (no separate floor cradle at Y=22)
        jy, jw, jd = 101.5, 9.4, 10.5
        box(cx1 - jd - 2.5, jy - jw / 2 - 2, cx1 - jd, jy + jw / 2 + 2, fill=LIGHT_GREY, stroke=GREY, width=0.15)
        box(cx1 - jd - 2.5, jy - jw / 2 - 2, cx1, jy - jw / 2, fill=LIGHT_GREY, stroke=GREY, width=0.15)
        box(cx1 - jd - 2.5, jy + jw / 2, cx1, jy + jw / 2 + 2, fill=LIGHT_GREY, stroke=GREY, width=0.15)
        box(cx1 - jd, jy - jw / 2, cx1, jy + jw / 2, fill='#e2e8f0', stroke=GREY, width=0.15)
        label(cx1 - jd - 4, jy - 0.8, 'DC-jack cradle', anchor='end')

    # Lid corner posts and zip-tie anchors
    for X, Y in ((cx0 + 5, cy0 + 5), (cx1 - 5, cy0 + 5), (cx0 + 5, cy1 - 5), (cx1 - 5, cy1 - 5)):
        x, y = pt(X, Y)
        c.circle(x, y, 4.5, fill=LIGHT_GREY, stroke=GREY, width=0.2)
        c.circle(x, y, P['m3_insert_id'] / 2, fill='#ffffff', stroke=GREY, width=0.15)
    for X, Y, rot in P['ziptie_anchors']:
        hw, hh = (2.7, 4.5) if rot % 180 else (4.5, 2.7)
        box(X - hw, Y - hh, X + hw, Y + hh, fill=LIGHT_GREY, stroke=GREY, width=0.15)

    # Board outlines
    for outline in (P['main_board_outline'], P['daughter_outline']):
        c.path([pt(X, Y) for X, Y in outline], True, stroke=NAVY, width=0.35, dash=(2.0, 1.2))
    label(205, 30.5, 'main board edge (photo estimate)', anchor='middle', color=NAVY)

    # VESA 100x100 keyholes in the floor (enclosure frame -> laptop frame)
    if P.get('include_vesa_keyholes'):
        kx, ky = P['vesa_keyhole_cx'] - wall + lo[0], P['vesa_keyhole_cy'] - wall + lo[1]
        for ddx in (-50, 50):
            for ddy in (-50, 50):
                X, Y = kx + ddx, ky + ddy
                x, y_low = pt(X, Y)
                _, y_high = pt(X, Y + 8)
                c.path(stadium_pts(x, y_high, y_low, 2.3), True, stroke=PURPLE, width=0.2)
                c.circle(x, y_low, 4.6, stroke=PURPLE, width=0.25)
                c.text(x + 8.2, (y_low + y_high) / 2 + 0.7, f'VESA ({X:g}, {Y:g})', size=2.0, color=PURPLE)

    # Screw posts: crosshair, M2 hole, standoff outline, label
    for hid, X, Y, col, _, _ in hole_list(P):
        x, y = pt(X, Y)
        c.circle(x, y, P['standoff_od'] / 2, stroke=LIGHT_GREY, width=0.2, dash=(0.8, 0.6))
        c.line(x - 6, y, x + 6, y, stroke=INK, width=0.12)
        c.line(x, y - 6, x, y + 6, stroke=INK, width=0.12)
        c.circle(x, y, 1.1, stroke=col, width=0.35)
        lx, ly, anchor = LABEL_POS.get(hid, (3.6, -3.0, 'start'))
        c.text(x + lx, y + ly, f'{hid} ({X:g}, {Y:g})', size=2.5, bold=True, color=col, anchor=anchor)

    draw_rulers(c, P, pt)

    for x, y in targets:
        c.circle(x, y, 2.5, stroke=MAGENTA, width=0.3)
        c.line(x - 5, y, x + 5, y, stroke=MAGENTA, width=0.2)
        c.line(x, y - 5, x, y + 5, stroke=MAGENTA, width=0.2)


def draw_rulers(c, P, pt):
    ex0, ey0, ex1, ey1 = extents(P)
    ruler = dict(stroke=INK, width=0.2)
    yb, yt = pt(0, ey0)[1] + 5.5, pt(0, ey1)[1] - 4.0
    xl, xr = pt(ex0, 0)[0] - 6.0, pt(ex1, 0)[0] + 6.0
    c.line(pt(ex0, 0)[0], yb, pt(ex1, 0)[0], yb, **ruler)
    c.line(pt(ex0, 0)[0], yt, pt(ex1, 0)[0], yt, **ruler)
    c.line(xl, pt(0, ey0)[1], xl, pt(0, ey1)[1], **ruler)
    c.line(xr, pt(0, ey0)[1], xr, pt(0, ey1)[1], **ruler)
    for X in range(math.ceil(ex0), math.floor(ex1) + 1):
        if X % 5:
            continue
        x = pt(X, 0)[0]
        t = 2.5 if X % 10 == 0 else 1.2
        c.line(x, yb, x, yb + t, **ruler)
        c.line(x, yt, x, yt - t, **ruler)
        if X % 10 == 0:
            c.text(x, yb + 5.2, f'{X}', size=1.9, anchor='middle')
            c.text(x, yt - 3.2, f'{X}', size=1.9, anchor='middle')
    for Y in range(math.ceil(ey0), math.floor(ey1) + 1):
        if Y % 5:
            continue
        y = pt(0, Y)[1]
        t = 2.5 if Y % 10 == 0 else 1.2
        c.line(xl, y, xl - t, y, **ruler)
        c.line(xr, y, xr + t, y, **ruler)
        if Y % 10 == 0:
            c.text(xl - 3.2, y + 0.7, f'{Y}', size=1.9, anchor='end')
            c.text(xr + 3.2, y + 0.7, f'{Y}', size=1.9)
    mid = pt((ex0 + ex1) / 2, (ey0 + ey1) / 2)
    c.text(mid[0], yb + 8.6, 'X  (mm from laptop left outer edge)', size=2.2, anchor='middle', bold=True)
    c.text(xl - 10.5, mid[1], 'Y  (mm from hinge edge)', size=2.2, anchor='middle', bold=True, rotate=-90)
    c.text(xr + 13.5, mid[1], 'Y  (mm from hinge edge)', size=2.2, anchor='middle', bold=True, rotate=-90)


# ---------------------------------------------------------------------------
# Checklist page (A4 portrait)
# ---------------------------------------------------------------------------
def draw_table(c, x, y, cols, header, rows, row_h=6.4):
    widths = [w for w, _ in cols]
    total = sum(widths)
    c.rect(x, y, total, row_h, fill='#e2e8f0', stroke=INK, width=0.2)
    cx = x
    for (w, align), h in zip(cols, header):
        c.text(cx + (w / 2 if align == 'middle' else 1.5), y + row_h - 2.0, h, size=2.5, bold=True, anchor=align)
        cx += w
    y += row_h
    for row in rows:
        c.rect(x, y, total, row_h, stroke=INK, width=0.2)
        cx = x
        for (w, align), cell in zip(cols, row):
            c.line(cx, y, cx, y + row_h, stroke=INK, width=0.15)
            if isinstance(cell, tuple):
                cell, colour = cell
            else:
                colour = INK
            c.text(cx + (w / 2 if align == 'middle' else 1.5), y + row_h - 2.0, cell, size=2.6,
                   anchor=align, color=colour, bold=colour != INK)
            cx += w
        c.line(cx, y, cx, y + row_h, stroke=INK, width=0.15)
        y += row_h
    return y


def draw_checklist(c, P):
    c.text(15, 18, 'Alignment check sheet - EliteBook 645 G9 HTPC', size=5, bold=True)
    c.text(15, 24, 'Record how far each real hole sits from its printed crosshair (+X = right, +Y = towards the '
                   'front). Change the .scad if any', size=2.7)
    c.text(15, 28, 'offset is more than 0.8 mm, then run tools/make_alignment_template.py again '
                   'and reprint.', size=2.7)

    rows = [((hid, col), desc, f'{X:g}', f'{Y:g}', f'{h:g}', '', '', '')
            for hid, X, Y, col, desc, h in hole_list(P)]
    cols = [(15, 'start'), (62, 'start'), (14, 'middle'), (14, 'middle'), (14, 'middle'),
            (20, 'middle'), (20, 'middle'), (21, 'middle')]
    y = draw_table(c, 15, 34, cols, ['ID', 'Screw post', 'X', 'Y', 'Post h', 'Offset dX', 'Offset dY', 'OK?'], rows)

    y += 9
    c.text(15, y, 'Wall cut-outs', size=3.6, bold=True)
    rows = [(wall, name, f'{p[0] - p[1] / 2:.1f} - {p[0] + p[1] / 2:.1f}', f'{p[1]:g} x {p[2]:g}', f'{p[3]:g}', '', '')
            for wall, name, p in port_list(P)]
    cols = [(14, 'start'), (30, 'start'), (30, 'middle'), (24, 'middle'), (30, 'middle'), (30, 'middle'), (22, 'middle')]
    y = draw_table(c, 15, y + 3, cols, ['Wall', 'Port', 'Y range', 'W x H', 'Centre above board', 'Measured',
                                         'OK?'], rows)

    y += 9
    c.text(15, y, 'Physical checks', size=3.6, bold=True)
    pcb_bottom = P['standoff_h']
    head_h = 3.1  # ISO 7045 M4 pan head
    wall, lo = P['wall_thick'], P['lap_origin']
    kx, ky = P['vesa_keyhole_cx'] - wall + lo[0], P['vesa_keyhole_cy'] - wall + lo[1]
    # v5 ultra-slim profile (no 2.5" bay)
    checks = [
        'Scale: the 100 mm bar (A3) or the 50 mm bar on each A4 sheet measures exactly right.',
        'Pin through every crosshair into the board holes; fill in the offsets above.',
        f'Underside: boards sit {pcb_bottom:g} mm above the floor. The tallest part on the keyboard side must leave '
        '>= 1.5 mm.',
        'VESA M4 screw heads (purple keyholes) rest on the floor UNDER the main board at '
        f'X {kx - 55:g}-{kx - 45:g} and X {kx + 45:g}-{kx + 55:g},',
        f'      Y {ky - 55:g}-{ky - 37:g} and Y {ky + 45:g}-{ky + 63:g}: about {pcb_bottom - head_h:.1f} mm below the board '
        '- check those areas of the board underside.',
        'Rear-right lid post (315, 7) and MB-6 (307, 22.5): check that the rear-right board corner clears',
        '      the M3 lid corner post at (315, 7) and aligns with the right-rear USB-C cutout (Y 28.5).',
        'Fan: the printed intake circle should be concentric with the real impeller (lid grille is cut here).',
        'Components: check that tallest board components stay below 17.5 mm inner height (>= 1.5 mm clearance).',

        'Front-right lid post: clears the real board front edge at the front-right corner.',
        'Ports: measure each connector centre from the hinge edge and its height above the board top surface.',
    ]
    y += 3
    for line in checks:
        y += 5.2
        if not line.startswith(' '):
            c.rect(15, y - 2.8, 3, 3, stroke=INK, width=0.2)
        c.text(21, y, line.strip(), size=2.7)


# ---------------------------------------------------------------------------
# Main
# ---------------------------------------------------------------------------
def main():
    P = load_params(SCAD)
    W, H = template_size(P)

    c = Canvas()
    draw_template(c, P)
    svg = DOCS / '1_TO_1_PRINTABLE_ALIGNMENT_TEMPLATE.svg'
    svg.write_text(to_svg(c, W, H, 'EliteBook 645 G9 HTPC alignment template'), encoding='utf-8')

    checklist = Canvas()
    draw_checklist(checklist, P)

    # A3 landscape, one sheet
    pdf = Pdf()
    pdf.add_page(420, 297, [(c.ops, None, ((420 - W) / 2, (297 - H) / 2))])
    pdf.add_page(210, 297, [(checklist.ops, None, (0, 0))])
    pdf.save(DOCS / 'ALIGNMENT_TEMPLATE_A3.pdf')

    # A4 landscape tiles with a 15 mm overlap carrying magenta registration targets
    page_w, page_h, margin, overlap = 297.0, 210.0, 15.0, 15.0
    cw, ch = page_w - 2 * margin, page_h - 2 * margin
    cols = max(1, math.ceil((W - cw) / (cw - overlap)) + 1)
    rows = max(1, math.ceil((H - ch) / (ch - overlap)) + 1)
    xs = [i * (cw - overlap) for i in range(cols)]
    ys = [j * (ch - overlap) for j in range(rows)]
    targets = []
    for x in xs[1:]:
        targets += [(x + overlap / 2, y) for y in (40.0, H / 2, H - 25.0)]
    for y in ys[1:]:
        targets += [(x, y + overlap / 2) for x in (60.0, W / 2, W - 40.0)]
    tiled = Canvas()
    draw_template(tiled, P, targets)

    pdf = Pdf()
    for j, ty in enumerate(ys):
        for i, tx in enumerate(xs):
            deco = Canvas()
            name = f'{"ABCDEFGH"[j]}{i + 1}'
            deco.text(margin, 9, f'Sheet {name}  (row {j + 1} of {rows}, column {i + 1} of {cols})', size=3.4, bold=True)
            # Mini map of the sheet layout
            for jj in range(rows):
                for ii in range(cols):
                    deco.rect(page_w - margin - 4 * cols + 4 * ii, 4 + 3 * jj, 4, 3, stroke=INK, width=0.2,
                              fill=INK if (ii, jj) == (i, j) else '#ffffff')
            deco.rect(margin, margin, cw, ch, stroke=PRINTED, width=0.2)
            if i > 0:
                deco.line(margin, margin, margin, margin + ch, stroke=MAGENTA, width=0.3, dash=(2, 1))
                deco.text(margin - 2.5, margin + ch / 2, 'CUT along this line', size=2.6, color=MAGENTA,
                          anchor='middle', rotate=-90, bold=True)
            if j > 0:
                deco.line(margin, margin, margin + cw, margin, stroke=MAGENTA, width=0.3, dash=(2, 1))
                deco.text(margin + cw / 2, margin - 2.5, 'CUT along this line', size=2.6, color=MAGENTA,
                          anchor='middle', bold=True)
            deco.text(margin, page_h - 7, 'Print at 100 % / Actual size. Trim the CUT edges, lay each sheet over '
                                          'its neighbour so the magenta targets and grid line up, then tape.',
                      size=2.5)
            bx = page_w - margin - 50
            for k in range(5):
                deco.rect(bx + 10 * k, page_h - 11, 10, 3, fill=INK if k % 2 == 0 else '#ffffff', stroke=INK, width=0.2)
            deco.text(bx - 2, page_h - 8.6, '50 mm check', size=2.3, anchor='end', bold=True)
            pdf.add_page(page_w, page_h, [(deco.ops, None, (0, 0)),
                                          (tiled.ops, (margin, margin, cw, ch), (margin - tx, margin - ty))])
    pdf.add_page(210, 297, [(checklist.ops, None, (0, 0))])
    pdf.save(DOCS / 'ALIGNMENT_TEMPLATE_A4_TILED.pdf')

    print(f'Drawing {W:g} x {H:g} mm; A4 tiles: {cols} x {rows}')
    for name in ('1_TO_1_PRINTABLE_ALIGNMENT_TEMPLATE.svg', 'ALIGNMENT_TEMPLATE_A3.pdf', 'ALIGNMENT_TEMPLATE_A4_TILED.pdf'):
        print(f'  wrote docs/{name}')


if __name__ == '__main__':
    main()
