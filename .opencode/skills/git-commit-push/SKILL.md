---
name: git-commit-push
description: Use when the user says "commitnojutsu". Performs commit with short Indonesian message, pushes to git, and creates a note in note_git.md. Single trigger: commitnojutsu.
---

# Git Commit, Push & Note — commitnojutsu

Skill ini melakukan 3 langkah otomatis: commit dengan pesan singkat berbahasa Indonesia, push ke remote, dan mencatat perubahan ke `note_git.md`.

## Workflow

### 1. Cek Status

```bash
git branch --show-current
git remote -v
git status
git diff --stat
```

Tampilkan ke user:
- Branch当前: `<nama_branch>`
- Remote: `<nama_remote> <url>`
- Daftar file yang berubah

### 2. Tanya User

Tanyakan secara berurutan:

**a. Branch目标:**
> "Branch当前: `<nama_branch>`. Mau push ke branch apa?" (default: branch当前)

**b. Konfirmasi stage:**
> "Stage semua perubahan?" (ya / pilih file tertentu)

**c. Konfirmasi akhir:**
Tampilkan ringkasan:
```
Branch: <branch当前> → <branch_target>
Pesan: <pesan commit>
File berubah: <daftar file>
```
> "Lanjut commit & push?" (ya / tidak)

Jika user memilih "tidak", batalkan seluruh proses.

### 3. Stage & Commit

```bash
git add <file>        # jika user pilih file tertentu
git add -A            # jika user setuju stage semua
git commit -m "<pesan Indonesia>"
```

Pastikan pesan commit:
- Singkat (maksimal 1 kalimat)
- Berbahasa Indonesia
- Menggambarkan inti perubahan secara jelas

Contoh:
- `Menambahkan section skill pada halaman utama`
- `Memperbaiki layout responsif pada bagian project`
- `Mengupdate model data experience`

### 4. Push

```bash
# Jika branch baru (belum ada di remote)
git push -u origin <branch_target>

# Jika branch sudah ada di remote
git push origin <branch_target>
```

### 5. Catat ke note_git.md

Baca file `note_git.md` yang sudah ada (jika ada), lalu tambahkan entri baru di **bagian atas** (setelah header jika ada) dengan format:

```markdown
## [YYYY-MM-DD HH:MM]

**Commit:** <pesan commit>
**Branch:** <branch_current> → <branch_target>
**File berubah:** <daftar file, dipisah koma>
```

Jika `note_git.md` belum ada, buat file baru dengan header:

```markdown
# Catatan Git

Catatan otomatis dari setiap commit.
```

## Catatan Penting

- Selalu gunakan bahasa Indonesia untuk pesan commit dan catatan.
- Jangan pernah commit file `.env`, `node_modules/`, atau file sensitif lainnya.
- Periksa `.gitignore` sebelum commit.
- Jika working directory bersih (tidak ada perubahan), beri tahu user dan skip commit.
- Hanya trigger: `commitnojutsu`.
