function fish_greeting
    # ล้างหน้าจอก่อนแสดงชื่อ (เลือกใส่หรือไม่ใส่ก็ได้ครับ)
    # clear

    # รูปโลโก้ (sixel) ด้านบน
    set -l logo ~/.config/fastfetch/logo.png
    if test -f $logo; and command -q chafa
        echo
        printf '     '
        chafa -f sixels --size 60x14 --align top,left $logo
    end

    # ตารางข้อมูลค่อยๆ โผล่ทีละบรรทัด
    for line in (fastfetch --logo none --pipe false --key-padding-left 5)
        echo $line
        sleep 0.03
    end
end
