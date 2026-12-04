import time
from flask import Flask, render_template, request
import mysql.connector

app = Flask(__name__)

DB_CONFIG = {
    "host": "localhost",
    "user": "root",
    "password": "",
    "database": "destination_wisataa",
}
NAMA_TABEL = "destinasi_wisata"

KOLOM_NAMA = "nama_destinasi"
KOLOM_KATEGORI = "jenis_wisata"
KOLOM_KABUPATEN = "kabupaten_kota"

fitur = {
    1: "Tampilkan semua destinasi wisata",
    2: "Cari berdasarkan jenis wisata",
    3: "Cari berdasarkan kabupaten/kota",
    4: "Cari berdasarkan jenis wisata dan kabupaten/kota",
    5: "Cari berdasarkan kata kunci nama destinasi",
}


def ambil_data():
    conn = mysql.connector.connect(**DB_CONFIG)
    cursor = conn.cursor(dictionary=True)
    cursor.execute(f"SELECT * FROM {NAMA_TABEL}")
    data = cursor.fetchall()
    cursor.close()
    conn.close()
    return data


def teks(nilai):
    return str(nilai or "").strip().lower()


def linear_search(data, cocok):
    hasil = []
    iterasi = 0
    mulai = time.perf_counter()
    for baris in data:
        iterasi += 1
        if cocok(baris):
            hasil.append(baris)
    waktu = (time.perf_counter() - mulai) * 1000
    return hasil, iterasi, waktu


def nilai_unik(data, kolom):
    return sorted({str(b[kolom]).strip() for b in data if b.get(kolom)})


def halaman(tahap, **kwargs):
    return render_template("index.html", tahap=tahap, fitur=fitur, **kwargs)


@app.route("/")
def index():
    return halaman("menu")


@app.route("/pilih", methods=["POST"])
def pilih():
    pilihan = request.form.get("pilihan", "").strip()

    if pilihan not in ("1", "2", "3", "4", "5"):
        return halaman("menu", pesan="Pilihan tidak valid. Masukkan angka 1 sampai 5.")

    no = int(pilihan)
    data = ambil_data()

    if no == 1:
        hasil, iterasi, waktu = linear_search(data, lambda b: True)
        return tampil_hasil(no, hasil, iterasi, waktu, "Semua data")

    if "cari" not in request.form:
        return halaman(
            "form", no=no,
            daftar_kategori=nilai_unik(data, KOLOM_KATEGORI),
            daftar_kabupaten=nilai_unik(data, KOLOM_KABUPATEN),
        )

    kategori = request.form.get("kategori", "")
    kabupaten = request.form.get("kabupaten", "")
    kata_kunci = request.form.get("kata_kunci", "")

    if no == 2:
        cocok = lambda b: teks(b[KOLOM_KATEGORI]) == teks(kategori)
        keterangan = f"Jenis wisata: {kategori}"
    elif no == 3:
        cocok = lambda b: teks(b[KOLOM_KABUPATEN]) == teks(kabupaten)
        keterangan = f"Kabupaten/Kota: {kabupaten}"
    elif no == 4:
        cocok = lambda b: (teks(b[KOLOM_KATEGORI]) == teks(kategori)
                           and teks(b[KOLOM_KABUPATEN]) == teks(kabupaten))
        keterangan = f"Jenis wisata: {kategori}, Kabupaten/Kota: {kabupaten}"
    else:
        if not teks(kata_kunci):
            return halaman("form", no=no, pesan="Kata kunci tidak boleh kosong.")
        cocok = lambda b: teks(kata_kunci) in teks(b[KOLOM_NAMA])
        keterangan = f"Kata kunci: {kata_kunci}"

    hasil, iterasi, waktu = linear_search(data, cocok)
    return tampil_hasil(no, hasil, iterasi, waktu, keterangan)


def tampil_hasil(no, hasil, iterasi, waktu, keterangan):
    kolom = list(hasil[0].keys()) if hasil else []
    return halaman(
        "hasil", no=no, hasil=hasil, kolom=kolom,
        iterasi=iterasi, waktu=f"{waktu:.4f}", keterangan=keterangan,
    )


@app.route("/selesai")
def selesai():
    return halaman("selesai")


if __name__ == "__main__":
    app.run(debug=True)