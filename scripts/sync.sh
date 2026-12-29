#!/usr/bin/env bash
# 一键校验并同步 Gemini 哈基米主题插件到 Antigravity 全局插件目录
# 使用方式：./scripts/sync.sh
# 注意：Antigravity 要求壁纸 src 为插件目录内的常规文件，禁止目录外软链接，
#       因此采用 rsync 复制同步而非软链接目录。

set -euo pipefail

# 计算项目根目录（脚本所在目录的上一级）
ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
PLUGIN_DIR="${HOME}/.gemini/config/plugins/gemini-hakimi-theme"

echo "🔍 [1/2] 正在校验插件配置、JSONC 主题文件与壁纸资源..."
python3 - "$ROOT_DIR" <<'PY'
import json
import os
import re
import sys
import xml.etree.ElementTree as ET
from pathlib import Path

root = Path(sys.argv[1]).resolve()

def strip_jsonc(text: str) -> str:
    """移除 JSONC 中的 // 单行注释、/* */ 多行注释与尾逗号（不破坏字符串字面量）"""
    result = []
    i, n = 0, len(text)
    in_str = False
    while i < n:
        ch = text[i]
        if in_str:
            result.append(ch)
            if ch == '\\' and i + 1 < n:
                result.append(text[i + 1])
                i += 2
                continue
            if ch == '"':
                in_str = False
            i += 1
        else:
            if ch == '"':
                in_str = True
                result.append(ch)
                i += 1
            elif ch == '/' and i + 1 < n and text[i + 1] == '/':
                while i < n and text[i] != '\n':
                    i += 1
            elif ch == '/' and i + 1 < n and text[i + 1] == '*':
                i += 2
                while i + 1 < n and not (text[i] == '*' and text[i + 1] == '/'):
                    i += 1
                i += 2
            else:
                result.append(ch)
                i += 1
    cleaned = ''.join(result)
    # 去掉对象或数组右括号前的多余尾逗号
    return re.sub(r',\s*([}\]])', r'\1', cleaned)

# 1. 校验 plugin.json
plugin_json_path = root / "plugin.json"
if not plugin_json_path.is_file():
    sys.exit("❌ 缺少 plugin.json")
manifest = json.loads(plugin_json_path.read_text(encoding="utf-8"))
if not manifest.get("name"):
    sys.exit("❌ plugin.json 缺少 name 字段")
print(f"  ✓ plugin.json: name={manifest['name']}")

# 1b. 校验插件图标（优先读取 plugin.json 中声明的 logo，未声明时兼容检查 assets/logo.svg）
logo_rel = manifest.get("logo")
if logo_rel is not None:
    logo_rel = str(logo_rel)
    if not logo_rel or os.path.isabs(logo_rel) or "://" in logo_rel:
        sys.exit(f"❌ plugin.json 的 logo 必须为插件内相对路径: {logo_rel}")
    logo_path = root / logo_rel
    if logo_path.is_symlink() or not logo_path.is_file():
        sys.exit(f"❌ 插件图标不存在或为软链接: {logo_rel}")
    if root not in logo_path.resolve().parents:
        sys.exit(f"❌ 插件图标路径越界: {logo_rel}")
    logo_ext = logo_path.suffix.lower()
    if logo_ext not in (".png", ".svg", ".jpg", ".jpeg", ".webp"):
        sys.exit(f"❌ 不支持的插件图标格式 ({logo_ext}): {logo_rel}")
else:
    logo_rel = "assets/logo.svg"
    logo_path = root / logo_rel

if logo_path.exists():
    # 兼容未在 plugin.json 显式声明 logo 时对默认 assets/logo.svg 的安全检查
    if logo_path.is_symlink() or not logo_path.is_file():
        sys.exit(f"❌ {logo_rel} 不能是软链接")
    lsz = logo_path.stat().st_size
    if logo_path.suffix.lower() == ".svg":
        if lsz > 512 * 1024:
            sys.exit(f"❌ {logo_rel} 超过 512 KiB 上限 ({lsz} bytes)")
        lraw = logo_path.read_text(encoding="utf-8")
        if "<!DOCTYPE" in lraw.upper() or re.search(r"<script\b", lraw, re.IGNORECASE):
            sys.exit(f"❌ {logo_rel} 包含禁止的 DTD 或 script")
        lel = ET.fromstring(lraw)
        if lel.tag != "{http://www.w3.org/2000/svg}svg":
            sys.exit(f"❌ {logo_rel} 根节点必须带 xmlns='http://www.w3.org/2000/svg'")
    elif lsz > 4 * 1024 * 1024:
        sys.exit(f"❌ {logo_rel} 超过 4 MiB 上限 ({lsz} bytes)")
    print(f"  ✓ logo ({logo_rel}): {lsz}B")

# 2. 校验 themes/*.json
theme_files = sorted((root / "themes").glob("*.json"))
if not theme_files:
    sys.exit("❌ themes/ 目录下没有主题文件")
if len(theme_files) > 32:
    sys.exit("❌ 单个插件最多支持 32 套主题")

core_keys = ["background", "foreground", "primary", "primaryForeground", "codeForeground"]
opaque_hex = re.compile(r"^#(?:[0-9a-fA-F]{3}|[0-9a-fA-F]{6})$")
seen_ids = set()

for tf in theme_files:
    size = tf.stat().st_size
    if size > 64 * 1024:
        sys.exit(f"❌ 主题文件超过 64 KiB 上限: {tf.name} ({size} bytes)")
    data = json.loads(strip_jsonc(tf.read_text(encoding="utf-8")))
    tid = data.get("id", tf.stem)
    if tid in seen_ids:
        sys.exit(f"❌ 检测到重复主题 id: {tid}")
    seen_ids.add(tid)

    # 检查核心种子色必须为不透明 #rgb / #rrggbb
    seeds = data.get("seeds", {})
    for key in core_keys:
        if key in seeds and not opaque_hex.match(str(seeds[key])):
            sys.exit(f"❌ {tf.name} 核心种子色 {key}={seeds[key]} 不是有效的不透明 hex")

    # 检查壁纸资源
    wallpapers = data.get("wallpapers", {})
    for surface, cfg in wallpapers.items():
        if surface not in ("home", "chat", "chatColumn"):
            sys.exit(f"❌ {tf.name} 包含未知壁纸槽位: {surface}")
        src = cfg.get("src", "")
        if not src or os.path.isabs(src) or "://" in src:
            sys.exit(f"❌ {tf.name} walls.{surface}.src 必须为插件内相对路径: {src}")
        asset_path = root / src
        if asset_path.is_symlink():
            sys.exit(f"❌ 壁纸资源不能是软链接: {src}")
        if not asset_path.is_file():
            sys.exit(f"❌ 找不到壁纸文件: {src}")
        if root not in asset_path.resolve().parents:
            sys.exit(f"❌ 壁纸路径越界: {src}")

        ext = asset_path.suffix.lower()
        asize = asset_path.stat().st_size
        if ext == ".svg":
            if asize > 512 * 1024:
                sys.exit(f"❌ SVG 超过 512 KiB 上限: {src} ({asize} bytes)")
            raw = asset_path.read_text(encoding="utf-8")
            if "<!DOCTYPE" in raw.upper():
                sys.exit(f"❌ SVG 不允许包含 DTD: {src}")
            if re.search(r"<script\b", raw, re.IGNORECASE):
                sys.exit(f"❌ SVG 不允许包含 script: {src}")
            el = ET.fromstring(raw)
            if el.tag != "{http://www.w3.org/2000/svg}svg":
                sys.exit(f"❌ SVG 根节点必须带 xmlns='http://www.w3.org/2000/svg': {src}")
        elif ext in (".webp", ".png", ".jpg", ".jpeg"):
            if asize > 4 * 1024 * 1024:
                sys.exit(f"❌ 位图超过 4 MiB 上限: {src} ({asize} bytes)")
        else:
            sys.exit(f"❌ 不支持的壁纸格式 ({ext}): {src}")

    print(f"  ✓ {tf.name}: id={tid}, mode={data.get('mode')}, label={data.get('label')}, size={size}B")

print("✅ 预检全部通过！")
PY

echo "📦 [2/2] 正在同步插件包到: ${PLUGIN_DIR}"
mkdir -p "${PLUGIN_DIR}/themes" "${PLUGIN_DIR}/assets"

# 同步运行时文件与面向用户的 README.md（README 不会被 agent 自动读入上下文，仅排除 scripts/、LICENSE 等开发文件）
cp -f "${ROOT_DIR}/plugin.json" "${PLUGIN_DIR}/plugin.json"
if [[ -f "${ROOT_DIR}/README.md" ]]; then
  cp -f "${ROOT_DIR}/README.md" "${PLUGIN_DIR}/README.md"
fi
rsync -av --delete --copy-links "${ROOT_DIR}/themes/" "${PLUGIN_DIR}/themes/"
rsync -av --delete --copy-links "${ROOT_DIR}/assets/" "${PLUGIN_DIR}/assets/"

echo "🎉 同步完成！Antigravity 会自动刷新插件文件；请在 Customizations 页面点击 Apply 应用主题。"
