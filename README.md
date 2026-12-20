# Cerita Horor Video Skill

Skill produksi video Shorts horor vertikal **Series DIA — Cerita Horor Naufal**:
hook ancaman personal di detik 0, setting bervariasi (kuburan, beringin, sawah,
jembatan, pintu rumah, hutan bambu), cast lock, font thumbnail brush berdarah
sebagai ciri khas, suara natural seram, musik horor CC0, dan QC ketat
(contact sheet, loudness, silence scan) sebelum jadwal jam 19.00 WIB.

## Isi repo

- `SKILL.md` — standar lengkap: konsep/naskah, visual, thumbnail, suara,
  subtitle/ending, paket publikasi, QC final, analitik.
- `skill.yaml` — metadata skill.
- `scripts/qc_video.sh` — QC teknis file final (ffprobe, loudness, silence scan).
- `references/checklist-episode.md` — checklist per episode dari konsep sampai tayang.

## Pakai

Baca `SKILL.md` sebelum memproduksi, merevisi, mengemas, atau mengaudit episode.
Jalankan QC sebelum minta acc:

```bash
bash scripts/qc_video.sh path/ke/episode-final.mp4
```

Butuh `ffmpeg`/`ffprobe` di PATH.

## Lisensi

MIT — lihat `LICENSE`. Standar ini milik channel Cerita Horor Naufal;
musik/SFX/font yang dipakai di video tetap mengikuti lisensi masing-masing
(CC0/free-commercial, dicatat per episode).
