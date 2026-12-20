#!/bin/sh
${CVI_SHOPTS}

export LD_LIBRARY_PATH="/lib:/lib/3rd:/usr/lib:/usr/local/lib:/mnt/system/lib:/mnt/system/usr/lib:/mnt/system/usr/lib/3rd"
export PATH="/usr/local/bin:/usr/bin:/bin:/usr/local/sbin:/usr/sbin:/sbin:/mnt/system/usr/bin:/mnt/system/usr/sbin"

sample_panel --panel=LT9611_720x576_50 --show-pattern=6
if i2cdetect -y -r 1 0x3b 0x3b 2>/dev/null | grep -q "3b"; then
    lt9611 --resolution=720x576_50HZ &
fi

if [ -f "/root/sample_tracker" ]; then
   cd /mnt/sd
   /root/crypto_launcher /root/sample_tracker.enc
else
   exit 1
fi
