no-links =
    .text = TIADA PAUTAN
    .tts = Tiada pautan
    .morse = TIADA PAUTAN

incoming-text =
    .text = { $source } berkata: { $body }
    .tts = { $kind ->
        [node] Nod { $source } berkata: { $body }
       *[callsign] { $source } berkata: { $body }
        }
    .morse = { $source } KATA { $body }

peer-connected-local =
    .text = { $peer } bersambung
    .tts = { $peer } bersambung
    .morse = { $peer } BERSAMBUNG

peer-disconnected-local =
    .text = { $peer } terputus
    .tts = { $peer } terputus
    .morse = { $peer } PUTUS

link-status =
    .text = { $count ->
        [1] PAUTAN { $peer } { $mode ->
            [transceive] DUA ARAH
            [monitor] PANTAU
           *[local] LOKAL
        }
       *[other] { $count } PAUTAN { $peer } { $mode ->
            [transceive] DUA ARAH
            [monitor] PANTAU
           *[local] LOKAL
        }
    }
    .tts = { $count ->
        [1] Pautan { $peer } { $mode ->
            [transceive] dua arah
            [monitor] pantau
           *[local] lokal
        }
       *[other] { $count } pautan. { $peer } { $mode ->
            [transceive] dua arah
            [monitor] pantau
           *[local] lokal
        }
    }
    .morse = { $count ->
        [1] PAUTAN { $peer } { $mode ->
            [transceive] PANCAR TERIMA
            [monitor] TERIMA SAHAJA
           *[local] SETEMPAT
        }
       *[other] { $count } PAUTAN { $peer } { $mode ->
            [transceive] PANCAR TERIMA
            [monitor] TERIMA SAHAJA
           *[local] SETEMPAT
        }
    }

last-keyed-none =
    .text = TIADA PANCARAN TERAKHIR
    .tts = Tiada stesen yang memancar
    .morse = TIADA PANCARAN

last-keyed =
    .text = PANCARAN TERAKHIR { $peer }
    .tts = Nod terakhir yang memancar { $peer }
    .morse = PANCARAN TERAKHIR { $peer }

peer-connected-third-party =
    .text = { $first } BERSAMBUNG KE { $second }
    .tts = { $first } bersambung ke { $second }
    .morse = { $first } SAMBUNG KE { $second }

peer-disconnected-third-party =
    .text = { $first } TERPUTUS DARI { $second }
    .tts = { $first } terputus dari { $second }
    .morse = { $first } PUTUS DARI { $second }

day-of-week =
    .text = { $day ->
        [sunday] Ahad
        [monday] Isnin
        [tuesday] Selasa
        [wednesday] Rabu
        [thursday] Khamis
        [friday] Jumaat
        *[saturday] Sabtu
    }
    .tts = { $day ->
        [sunday] Ahad
        [monday] Isnin
        [tuesday] Selasa
        [wednesday] Rabu
        [thursday] Khamis
        [friday] Jumaat
        *[saturday] Sabtu
    }
    .morse = { $day ->
        [sunday] AHAD
        [monday] ISNIN
        [tuesday] SELASA
        [wednesday] RABU
        [thursday] KHAMIS
        [friday] JUMAAT
        *[saturday] SABTU
    }

greeting-morning =
    .text = Selamat pagi
    .tts = Selamat pagi
    .morse = SELAMAT PAGI

greeting-afternoon =
    .text = Selamat tengah hari
    .tts = Selamat tengah hari
    .morse = SELAMAT PETANG

greeting-evening =
    .text = Selamat petang
    .tts = Selamat petang
    .morse = SELAMAT MALAM

time-announcement =
    .text = { $greeting_text }. Sekarang pukul { $time }.
    .tts = { $greeting_tts }. Sekarang pukul { $time }.
    .morse = { $time }

# The renderer supplies distinct written and spoken clock components. The join
# argument keeps the locale's component order when the controller assembles PCM.
clock-twelve-hour =
    .text = { $clock }
    .tts = { $hour }{ $exact_hour ->
        [yes] { $join }tepat
       *[no] { " " }lewat{ $join }{ $minute } minit{ $include_seconds ->
            [yes] { " " }dan{ $join }{ $second } { $second_number ->
                [1] saat
               *[other] saat
            }
           *[no] { "" }
        }
    }{ $join }{ $period ->
        [am] A M
       *[pm] P M
    }
    .morse = { $clock }

clock-twenty-four-hour =
    .text = { $clock }
    .tts = { $hour }{ $exact_hour ->
        [yes] { $join }tepat
       *[no] { " " }lewat{ $join }{ $minute } minit{ $include_seconds ->
            [yes] { " " }dan{ $join }{ $second } { $second_number ->
                [1] saat
               *[other] saat
            }
           *[no] { "" }
        }
    }
    .morse = { $clock }

clock-padded =
    .text = { $number }
    .tts = { $join }{ $number ->
        [0] sifar
       *[other] { clock-cardinal.tts }
    }
    .morse = { $number }

clock-cardinal =
    .text = { $number }
    .tts = { $number ->
        [0] sifar
        [1] satu
        [2] dua
        [3] tiga
        [4] empat
        [5] lima
        [6] enam
        [7] tujuh
        [8] delapan
        [9] sembilan
        [10] sepuluh
        [11] sebelas
        [12] dua belas
        [13] tiga belas
        [14] empat belas
        [15] lima belas
        [16] enam belas
        [17] tujuh belas
        [18] delapan belas
        [19] sembilan belas
        [20] dua puluh
        [21] dua puluh satu
        [22] dua puluh dua
        [23] dua puluh tiga
        [24] dua puluh empat
        [25] dua puluh lima
        [26] dua puluh enam
        [27] dua puluh tujuh
        [28] dua puluh delapan
        [29] dua puluh sembilan
        [30] tiga puluh
        [31] tiga puluh satu
        [32] tiga puluh dua
        [33] tiga puluh tiga
        [34] tiga puluh empat
        [35] tiga puluh lima
        [36] tiga puluh enam
        [37] tiga puluh tujuh
        [38] tiga puluh delapan
        [39] tiga puluh sembilan
        [40] empat puluh
        [41] empat puluh satu
        [42] empat puluh dua
        [43] empat puluh tiga
        [44] empat puluh empat
        [45] empat puluh lima
        [46] empat puluh enam
        [47] empat puluh tujuh
        [48] empat puluh delapan
        [49] empat puluh sembilan
        [50] lima puluh
        [51] lima puluh satu
        [52] lima puluh dua
        [53] lima puluh tiga
        [54] lima puluh empat
        [55] lima puluh lima
        [56] lima puluh enam
        [57] lima puluh tujuh
        [58] lima puluh delapan
        [59] lima puluh sembilan
       *[other] { $number }
    }
    .morse = { $number }

binding-node =
    .text = { $node }
    .tts = nod,{ $digits }
    .morse = { $node }

binding-date =
    .text = { $date }
    .tts = { $date }
    .morse = { $date }

binding-time =
    .text = { $clock }
    .tts = { $clock }
    .morse = { $clock }

site-time =
    .text = { $time }
    .tts = Sekarang pukul { $time }.
    .morse = { $time }

site-temperature =
    .text = Suhu: { $temperature }
    .tts = Suhu { $temperature }.
    .morse = SUHU { $temperature }

site-link-status =
    .text = { $links }
    .tts = { $links }
    .morse = { $links }

site-value-unavailable =
    .text = { $label } tidak tersedia
    .tts = { $label } tidak tersedia.
    .morse = { $label } TIDAK TERSEDIA

site-query-unavailable =
    .text = Bacaan tapak tidak tersedia
    .tts = Bacaan tapak yang diminta tidak tersedia.
    .morse = BACAAN TIDAK TERSEDIA

site-meter-report =
    .text = { $label }: { $value }{ $unit }
    .tts = { $label } bernilai { $value }{ $unit }.
    .morse = { $label } { $value }{ $unit }

site-input-active =
    .text = { $label } aktif
    .tts = { $label } aktif.
    .morse = { $label } AKTIF

site-input-inactive =
    .text = { $label } tidak aktif
    .tts = { $label } tidak aktif.
    .morse = { $label } TIDAK AKTIF

site-unit-volts =
    .text = volt
    .tts = volt
    .morse = V

site-unit-amps =
    .text = ampere
    .tts = ampere
    .morse = A

site-unit-celsius =
    .text = derajat Celsius
    .tts = derajat Celsius
    .morse = C

site-unit-watts =
    .text = watt
    .tts = watt
    .morse = W

site-unit-joules =
    .text = joule
    .tts = joule
    .morse = J

site-unit-rpm =
    .text = RPM
    .tts = putaran per minit
    .morse = RPM

site-unit-percent =
    .text = persen
    .tts = persen
    .morse = PERATUS

loop-rejected =
    .text = PAUTAN KE NOD { $node } DITOLAK: MENYEBABKAN GELUNG
    .tts = Sambungan ke { $node } ditolak kerana akan membentuk gelung pautan
    .morse = PAUTAN NOD { $node } DITOLAK GELUNG

remote-command-unsupported =
    .text = PERINTAH JARAK JAUH TIDAK DIDUKUNG NOD { $node }
    .tts = Arahan jauh tidak disokong oleh { $node }
    .morse = NOD { $node } TIADA ARAHAN JAUH

echo-peer-identity =
    .text = { $mode ->
        [callsign] { $callsign }
        [both] nod { $node } { $callsign }
       *[node] nod { $node }
    }
    .tts = { $mode ->
        [callsign] { $callsign }
        [both] nod { $node } { $callsign }
       *[node] nod { $node }
    }
    .morse = { $mode ->
        [callsign] { $callsign }
        [both] NOD { $node } { $callsign }
       *[node] NOD { $node }
    }

priority-group-selected =
    .text = { $group }: NOD { $peer } BERSAMBUNG
    .tts = { $group }. { $peer } bersambung
    .morse = { $group } NOD { $peer } BERSAMBUNG

priority-group-unavailable =
    .text = { $group } TIDAK TERSEDIA
    .tts = { $group } tidak tersedia
    .morse = { $group } TIDAK TERSEDIA

scheduled-link-change =
    .text = { $direction ->
        [connect] Menyambung ke { $target } dalam { $time_remaining }
       *[disconnect] Memutus sambungan dari { $target } dalam { $time_remaining }
        }
    .tts = { scheduled-link-change.text }
    .morse = { $direction ->
        [connect] SAMBUNG { $target } DALAM { $time_remaining }
       *[disconnect] PUTUS { $target } DALAM { $time_remaining }
        }

repeater-timed-out =
    .text = Had masa pancar ulang dicapai selepas { $duration }.
    .tts = Had masa pancar ulang dicapai selepas { $duration }.
    .morse = HAD PANCAR ULANG TAMAT SELEPAS { $duration }

repeater-timeout-cleared =
    .text = Keadaan tamat masa pancar ulang telah dipulihkan.
    .tts = Keadaan tamat masa pancar ulang telah dipulihkan.
    .morse = HAD MASA PANCAR ULANG DIPULIHKAN

duration-unit =
    .text = { $unit ->
        [month] { $count ->
            [one] { $count } bulan
           *[other] { $count } bulan
            }
        [week] { $count ->
            [one] { $count } minggu
           *[other] { $count } minggu
            }
        [day] { $count ->
            [one] { $count } hari
           *[other] { $count } hari
            }
        [hour] { $count ->
            [one] { $count } jam
           *[other] { $count } jam
            }
        [minute] { $count ->
            [one] { $count } minit
           *[other] { $count } minit
            }
       *[second] { $count ->
            [one] { $count } saat
           *[other] { $count } saat
            }
        }
    .tts = { duration-unit.text }
    .morse = { $count }{ $unit ->
        [month] M
        [week] W
        [day] D
        [hour] H
        [minute] M
       *[second] S
        }

duration-join =
    .text = { $position ->
        [last] { $head }, dan { $tail }
       *[more] { $head }, { $tail }
        }
    .tts = { duration-join.text }
    .morse = { $head } { $tail }

parrot-levels =
    .text = Aras puncak { $peak_dbfs } dBFS. Aras RMS { $rms_dbfs } dBFS.
    .tts = Aras puncak { $peak_dbfs } dBFS. Aras RMS { $rms_dbfs } dBFS.
    .morse = PUNCAK { $peak_dbfs } DBFS RMS { $rms_dbfs } DBFS
pad-test-empty =
    .text = tiada digit
    .tts = tiada digit
    .morse = TIADA DIGIT
pad-test-overflow =
    .text = terlalu banyak digit
    .tts = terlalu banyak digit
    .morse = DIGIT TERLALU BANYAK
dtmf-symbol =
    .text = { $symbol }
    .tts = { $kind ->
        [star] bintang
        [pound] pagar
       *[other] { $symbol }
        }
    .morse = { $kind ->
        [star] BINTANG
        [pound] PAGAR
       *[other] { $symbol }
        }

# Remote-base results. Selector numbers are stable machine identifiers.
remote-applied =
    .text = { remote-applied.tts }
    .tts = Arahan radio jauh selesai.
    .morse = ARAHAN JAUH SELESAI
remote-error =
    .text = { remote-error.tts }
    .tts = { $reason ->
        [busy] Radio jauh sedang sibuk. Cuba lagi.
        [stopped] Radio jauh tidak tersedia.
        [stale_source] Arahan radio jauh dibatalkan.
       *[rejected] Arahan radio jauh gagal. Ralat { $code }.
        }
    .morse = ARAHAN JAUH { $reason ->
        [busy] SIBUK
        [stopped] TIDAK TERSEDIA
        [stale_source] BATAL
       *[rejected] RALAT { $code }
        }
remote-unit =
    .text = { remote-unit.tts }
    .tts = { $units ->
        [1] hertz
        [2] miliwatt
        [3] D C S
        [4] desibel
        [5] kata per minit
        [6] rasio
       *[0] { "" }
        }
    .morse = { $units ->
        [1] HZ
        [2] MW
        [3] DCS
        [4] DB
        [5] WPM
        [6] NISBAH
       *[0] { "" }
        }
remote-setting-name =
    .text = { remote-setting-name.tts }
    .tts = { $selector ->
        [1] Frekuensi terima
        [2] Frekuensi pancar
        [3] Mode
        [4] Lebar pita lolos
        [5] V F O terima
        [6] V F O pancar
        [7] Frekuensi berasingan
        [8] Ofset pancar ulang
        [9] Penalaan tambahan terima
        [10] Penalaan tambahan pancar
        [11] Daya pancar
        [12] C T C S S pancar
        [13] C T C S S terima
        [14] D C S pancar
        [15] D C S terima
        [16] Enkod C T C S S
        [17] Dekod C T C S S
        [20] Tekan untuk bicara
        [21] Pengesanan pembawa
        [100] Gandaan audio
        [101] Gandaan frekuensi radio
        [102] Gandaan mikrofon
        [103] Squelch
        [104] Kompresi
        [105] Kawalan gandaan automatik
        [106] Pergeseran I F
        [107] Prapenguat
        [108] Pelemah
        [109] Pengurangan hingar
        [110] Penapis takik
        [111] Kecepatan keyer
        [200] Antena
        [300] Penyekat hingar denyut
        [301] Pengurangan hingar aktif
        [302] Takik otomatis
        [303] Takik manual
        [304] Kompresor aktif
        [305] Penala antena aktif
        [306] Pantau
        [307] Penalaan tambahan terima aktif
        [308] Penalaan tambahan pancar aktif
        [400] Sumber enkod
        [401] Sumber isyarat dekod
        [402] Sumber pengaturcaraan dekod
        [403] D C S pancar terbalik
        [404] D C S terima terbalik
       *[other] Tetapan { $selector }
        }
    .morse = SET { $selector }
remote-value =
    .text = { remote-value.tts }
    .tts = { remote-setting-name.tts } bernilai { $value } { remote-unit.tts }.
    .morse = { remote-setting-name.morse } { $value } { remote-unit.morse }
remote-state =
    .text = { remote-state.tts }
    .tts = { $state ->
        [requested] Tetapan yang diminta.
        [applied] Tetapan yang diterapkan.
        [observed] Tetapan yang dikesan.
       *[memory] Tetapan memori.
        } { $available ->
        [0] Tidak tersedia.
       *[1] { "" }
        }
    .morse = { $state ->
        [requested] REQ
        [applied] APPL
        [observed] OBS
       *[memory] MEM
        } { $available ->
        [0] N A
       *[1] { "" }
        }
remote-field-name =
    .text = { remote-field-name.tts }
    .tts = { $field ->
        [rx_hz] Hertz terima
        [tx_hz] Hertz pancar
        [mode] Mode
        [bandwidth_hz] Lebar pita lolos dalam hertz
        [rx_vfo] V F O terima
        [tx_vfo] V F O pancar
        [split] Frekuensi berasingan aktif
        [offset_hz] Ofset dalam hertz
        [rit_hz] Penalaan tambahan terima dalam hertz
        [rit_enabled] Penalaan tambahan terima aktif
        [xit_hz] Penalaan tambahan pancar dalam hertz
        [xit_enabled] Penalaan tambahan pancar aktif
        [power_mw] Daya dalam miliwatt
        [channel] Saluran
        [encode_source] Sumber enkodr
        [encode_control_source] Sumber kendali enkodr
        [encode_enabled] Enkodr aktif
        [encode_ctcss_tenths_hz] Hertz C T C S S enkod
        [encode_dcs_bits] Kode D C S enkod
        [encode_inverted] Enkod diterbalikkan
        [decode_source] Sumber dekodr
        [decode_control_source] Sumber kendali dekodr
        [decode_enabled] Dekodr aktif
        [decode_ctcss_tenths_hz] Hertz C T C S S dekod
        [decode_dcs_bits] Kode D C S dekod
        [decode_inverted] Dekod diterbalikkan
        [tx_inhibited] Pemancaran disekat
        [receive_permitted] Penerimaan dibenarkan
        [serviced_ptt] Tekan untuk bercakap dilayan
        [running] Imbas sedang berjalan
        [paused] Imbas dijeda
        [list] Senarai imbas
        [activity_hold] Jeda imbas semasa aktif
        [direction] Arah imbas
        [priority] Memori prioritas
        [failed_memory] Memori gagal
        [last_error] Ralat imbas terakhir
        [deadline_ms] Waktu tindakan berikutnya dalam milisaat
        [skipped] Anggota dilewati
        [dwell_ms] Waktu singgah dalam milisaat
        [resume_delay_ms] Jeda sebelum menyambung dalam milisaat
       *[memory] Memori saat ini
        }
    .morse = { $field ->
        [rx_hz] RX HZ
        [tx_hz] TX HZ
        [mode] MODE
        [bandwidth_hz] BW HZ
        [rx_vfo] RX VFO
        [tx_vfo] TX VFO
        [split] SPLIT
        [offset_hz] OFFSET HZ
        [rit_hz] RIT HZ
        [rit_enabled] RIT
        [xit_hz] XIT HZ
        [xit_enabled] XIT
        [power_mw] PWR MW
        [channel] CH
        [encode_source] ENC SRC
        [encode_control_source] ENC CTRL
        [encode_enabled] ENC
        [encode_ctcss_tenths_hz] ENC HZ
        [encode_dcs_bits] ENC DCS
        [encode_inverted] ENC INV
        [decode_source] DEC SRC
        [decode_control_source] DEC CTRL
        [decode_enabled] DEC
        [decode_ctcss_tenths_hz] DEC HZ
        [decode_dcs_bits] DEC DCS
        [decode_inverted] DEC INV
        [tx_inhibited] TX INH
        [receive_permitted] RX OK
        [serviced_ptt] PTT SET
        [running] SCAN
        [paused] PAUSE
        [list] LIST
        [activity_hold] HOLD
        [direction] DIR
        [priority] PRI
        [failed_memory] FAIL MEM
        [last_error] SCAN ERR
        [deadline_ms] NEXT MS
        [skipped] SKIP
        [dwell_ms] DWELL MS
        [resume_delay_ms] RESUME MS
       *[memory] MEM
        }
remote-field-value =
    .text = { remote-field-value.tts }
    .tts = { $field ->
        [mode] { $enum ->
            [1] F M
            [2] A M
            [3] Jalur sisi atas
            [4] Jalur sisi bawah
           *[other] { $value }
            }
        [encode_source] { $enum ->
            [1] D S P pengawal
            [2] Luaran
            [3] Radio
           *[other] { $value }
            }
        [decode_source] { $enum ->
            [1] D S P pengawal
            [2] Luaran
            [3] Radio
           *[other] { $value }
            }
       *[other] { $value }
        }
    .morse = { $field ->
        [mode] { $enum ->
            [1] FM
            [2] AM
            [3] USB
            [4] LSB
           *[other] { $value }
            }
       *[other] { $value }
        }
remote-field =
    .text = { remote-field.tts }
    .tts = { remote-field-name.tts } { $available ->
        [0] tidak tersedia
       *[1] { remote-field-value.tts }
        }.
    .morse = { remote-field-name.morse } { $available ->
        [0] N A
       *[1] { remote-field-value.morse }
        }
remote-entry =
    .text = { remote-entry.tts }
    .tts = { $catalog ->
        [memories] Memori
       *[scans] Senarai imbas
        } { $selector }, { $name }.
    .morse = { $catalog ->
        [memories] MEM
       *[scans] SCAN
        } { $selector } { $name }
remote-capability =
    .text = { remote-capability.tts }
    .tts = { remote-setting-name.tts }, pemilih { $selector }. Baca { $read }, tulis { $write }. { $minimum } hingga { $maximum } { remote-unit.tts }, { $places } tempat perpuluhan.
    .morse = SET { $selector } R { $read } W { $write } MIN { $minimum } MAX { $maximum } { remote-unit.morse } DP { $places }
remote-choice =
    .text = { remote-choice.tts }
    .tts = Pemilih { $selector }, pilihan { $value }.
    .morse = SET { $selector } VAL { $value }
remote-empty =
    .text = { remote-empty.tts }
    .tts = Tiada lagi { $catalog ->
        [capabilities] tetapan
        [memories] memori
       *[scans] senarai imbas
        }.
    .morse = TAMAT { $catalog ->
        [capabilities] SET
        [memories] MEM
       *[scans] SCAN
        }

dtmf-macro-stopped =
    .text = Makro arahan dihentikan
    .tts = Makro arahan dihentikan
    .morse = MAKRO DIHENTIKAN

phone-authentication =
    .text = { $state ->
        [login] Masukkan nombor peti suara kemudian pagar
        [password] Masukkan kata laluan kemudian pagar
        [authenticated] Peti suara disahkan
        [unavailable] Operasi yang diminta tidak tersedia
        [failed] Arahan gagal
       *[retry] Gagal log masuk. Masukkan nombor peti suara kemudian pagar
        }
    .tts = { $state ->
        [login] Masukkan nombor peti suara kemudian pagar
        [password] Masukkan kod laluan kemudian pagar
        [authenticated] Peti suara disahkan
        [unavailable] Operasi yang diminta tidak tersedia
        [failed] Arahan gagal
       *[retry] Gagal log masuk. Masukkan nombor peti suara kemudian pagar
        }
    .morse = { $state ->
        [login] NOMBOR PETI SUARA KEMUDIAN PAGAR
        [password] KATA LALUAN KEMUDIAN PAGAR
        [authenticated] LOG MASUK BERJAYA
        [unavailable] TIDAK TERSEDIA
        [failed] ARAHAN GAGAL
       *[retry] GAGAL LOG MASUK NOMBOR PETI SUARA KEMUDIAN PAGAR
        }

operation-result =
    .text = { operation-result.tts }
    .tts = { $result ->
        [unavailable] Operasi yang diminta tidak tersedia
        [muted] Diredam
        [unmuted] Bunyi diaktifkan semula
        [failed] Arahan gagal
       *[completed] Arahan selesai
        }
    .morse = { $result ->
        [unavailable] TIDAK TERSEDIA
        [muted] REDAM
        [unmuted] BUNYI AKTIF
        [failed] ARAHAN GAGAL
       *[completed] ARAHAN SELESAI
        }

phone-dial-failure =
    .text = { phone-dial-failure.tts }
    .tts = { $reason ->
        [busy] Talian sibuk.
        [unanswered] Panggilan tidak dijawab.
        [declined] Panggilan ditolak.
       *[failed] Panggilan tidak dapat disambungkan.
        }
    .morse = PANGGILAN GAGAL

voice-menu =
    .text = { voice-menu.tts }
    .tts = { $state ->
        [mailbox] Masukkan nombor peti suara kemudian { $terminator }.
        [pin] Masukkan kod laluan kemudian { $terminator }. { voice-menu-back.tts }
        [retry] Gagal log masuk. Masukkan nombor peti suara kemudian { $terminator }.
        [menu] { $voice ->
                [shown] Dengar 1. Tinggalkan mesej 2.
               *[hidden] { "" }
            } { $phone ->
                [shown] Telefon ke radio 3.
               *[hidden] { "" }
            } { $announcement ->
                [shown] Pengumuman 4.
               *[hidden] { "" }
            } Akhiri dengan { $terminator }.
        [folders] 1 peti masuk, 2 disimpan. { voice-menu-back.tts }
        [inbox] 1 main, 2 langkau, 3 simpan, 4 padam. { voice-menu-back.tts }
        [empty] Tiada mesej lagi. { voice-menu-back.tts }
        [destination] Nombor peti suara penerima, kemudian { $terminator }. { voice-menu-back.tts }
        [record-rf] Tekan P T T untuk merakam. Lepas untuk tamat. { voice-menu-back.tts }
        [record-phone] Rakam selepas bip. Tekan { $terminator } untuk tamat. { voice-menu-back.tts }
        [review] Rakaman sedia. 1 main, 2 rakam semula, 3 { $review_action ->
                [send] hantar
               *[save] simpan
            }. { voice-menu-back.tts }
        [saved] Disimpan.
        [full] Storan mesej penuh.
        [interval] Masukkan selang dalam minit kemudian { $terminator }. { voice-menu-back.tts }
        [announcement] Pengumuman baharu 0, yang sedia ada 1. { voice-menu-back.tts }
       *[unavailable] Operasi yang diminta tidak tersedia.
        }
    .morse = { $state ->
        [mailbox] Masukkan nombor peti suara kemudian { $terminator }
        [pin] Masukkan kod laluan kemudian { $terminator } { voice-menu-back.morse }
        [retry] Gagal log masuk Masukkan nombor peti suara kemudian { $terminator }
        [menu] { $voice ->
                [shown] Dengar 1 Tinggalkan mesej 2
               *[hidden] { "" }
            } { $phone ->
                [shown] Telefon ke radio 3
               *[hidden] { "" }
            } { $announcement ->
                [shown] Pengumuman 4
               *[hidden] { "" }
            } Akhiri dengan { $terminator }
        [folders] 1 peti masuk, 2 disimpan { voice-menu-back.morse }
        [inbox] 1 main, 2 langkau, 3 simpan, 4 padam { voice-menu-back.morse }
        [empty] Tiada mesej lagi { voice-menu-back.morse }
        [destination] Nombor peti suara penerima, kemudian { $terminator } { voice-menu-back.morse }
        [record-rf] Tekan P T T untuk merakam Lepas untuk tamat { voice-menu-back.morse }
        [record-phone] Rakam selepas bip Tekan { $terminator } untuk tamat { voice-menu-back.morse }
        [review] Rakaman sedia 1 main, 2 rakam semula, 3 { $review_action ->
                [send] hantar
               *[save] simpan
            } { voice-menu-back.morse }
        [saved] Disimpan
        [full] Storan mesej penuh
        [interval] Masukkan selang dalam minit kemudian { $terminator } { voice-menu-back.morse }
        [announcement] Pengumuman baharu 0, yang sedia ada 1 { voice-menu-back.morse }
       *[unavailable] Operasi yang diminta tidak tersedia
        }

voice-menu-back =
    .text = { voice-menu-back.tts }
    .tts = Kembali: { $back } sifar kemudian { $terminator }.
    .morse = Kembali: { $back } sifar kemudian { $terminator }

voice-unread =
    .text = { voice-unread.tts }
    .tts = { $count ->
        [one] { $callsign } ada satu mesej baharu.
       *[other] { $callsign } ada { $count } mesej baharu.
        }
    .morse = { $count ->
        [one] { $callsign } ada satu mesej baharu
       *[other] { $callsign } ada { $count } mesej baharu
        }


voice-announcement-choice =
    .text = { voice-announcement-choice.tts }
    .tts = { $name }. 1 seterusnya, 2 selang, 3 ganti rakaman. { voice-menu-back.tts }
    .morse = { $name } 1 seterusnya, 2 selang, 3 ganti rakaman { voice-menu-back.morse }
