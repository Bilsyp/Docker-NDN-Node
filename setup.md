# 🧠 NDN Docker

Dokumentasi singkat untuk membuat node / router / producer **NDN (Named Data Networking)** berbasis Docker.

---

## 🚀 Tujuan

Membangun node sederhana berbasis Docker dengan **alokasi resource minimal (RAM/CPU)** agar bisa dijalankan dalam jumlah banyak untuk **keperluan simulasi jaringan NDN** seperti NFD, producer, dan consumer.

---

## 🧱 Step 1 — Build Image

Langkah pertama, buat image dari Dockerfile yang sudah disiapkan di direktori kerja kamu:

```bash
docker build -t node-ndn .
```

📦 _Penjelasan singkat:_

- `-t node-ndn` → kasih nama image biar gampang dipanggil nanti
- `.` → berarti Dockerfile ada di direktori saat ini

Setelah proses selesai, cek image-nya udah terdaftar:

```bash
docker images
```

---

## 🧩 Step 2 — Jalankan Container

Selanjutnya, buat container baru berdasarkan image tersebut:

```bash
docker run \
  --name node \
  -d \
  -it \
  --privileged \
  -p 8080:80 \
  --restart unless-stopped \
  -v $(pwd):/app \
  node-ndn \
  bash
```

💡 _Keterangan opsi:_

| Opsi                       | Deskripsi                                                      |
| -------------------------- | -------------------------------------------------------------- |
| `--name node`              | Nama container                                                 |
| `-d`                       | Jalan di background                                            |
| `-it`                      | Mode interaktif (bisa attach terminal)                         |
| `--privileged`             | Memberi akses penuh ke sistem (hati-hati tapi perlu untuk NFD) |
| `-p 8080:80`               | Mapping port host:container                                    |
| `--restart unless-stopped` | Auto-restart kalau crash                                       |
| `-v $(pwd):/app`           | Mount folder lokal ke `/app` di container                      |
| `bash`                     | Command default saat container start                           |

---

## 🤍 Step 3 — Masuk ke Container

Setelah container aktif, masuk ke dalamnya dengan perintah:

```bash
docker exec -it node bash
```

Kalau nama container beda, ganti `node` dengan nama container.

---

## ⚙️ Step 4 — Jalankan NFD

Buka beberapa terminal untuk mensimulasikan node berbeda, lalu masuk ke masing-masing container seperti di Step 3.

Di terminal pertama (anggap ini **router utama**), jalankan:

```bash
nfd
```

Kalau berhasil, akan muncul output seperti:

```
All faces up and running...
```

🎯 Artinya NFD udah aktif dan siap menerima _Interest_ serta _Data packet_ dari node lain.

---

## 🌐 Step 5 — Testing (Optional)

Kamu bisa bikin container tambahan untuk simulasi **producer** dan **consumer**, misalnya:

```bash
docker run --name producer -d -it node-ndn bash
docker run --name consumer -d -it node-ndn bash
```

Masuk ke masing-masing:

```bash
docker exec -it producer bash
docker exec -it consumer bash
```

Lalu jalankan aplikasi NDN seperti:

```bash
# di producer
ndnpingserver /example/data

# di consumer
ndnping /example/data
```

Kalau paket berhasil diterima, berarti jaringan NDN-mu jalan dengan baik 🕸️💨

---

## 🦯 Catatan Tambahan

- Pastikan image kamu sudah berisi **nfd**, **ndnping**, dan tools NDN lainnya.
- Gunakan `docker ps` untuk melihat container aktif.
- Untuk menghentikan container:

  ```bash
  docker stop node
  ```

- Untuk menghapus container:

  ```bash
  docker rm node
  ```

---
