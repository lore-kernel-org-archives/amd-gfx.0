Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0379606A336
	for <amd-gfx@archiver.kernel.org>; Thu, 17 Dec 2026 19:28:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=xwax.org header.i=@xwax.org header.a=rsa-sha256 header.s=swing header.b=rw0FXU6e
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6CBC210E502;
	Thu, 17 Dec 2026 19:28:06 +0000 (UTC)
X-Greylist: delayed 1750 seconds by postgrey-1.36 at gabe;
 Thu, 17 Dec 2026 19:27:58 UTC
Received: from disco.xwax.uk (disco.xwax.uk [93.93.128.62])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EBE6410E502
 for <amd-gfx@lists.freedesktop.org>; Thu, 17 Dec 2026 19:27:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=xwax.org;
 s=swing; h=Content-Type:MIME-Version:Message-ID:Subject:To:From:Date:Cc:
 Reply-To:In-Reply-To:References:Content-Transfer-Encoding:Content-ID:
 Content-Description; bh=lTMubz7oz7nx7g1TFj8/5zonh1Jdxs3P3LmI6vFtB6o=; b=rw0FX
 U6erd6J1Wcl5gN3IQdauhL0qLPLDxkOlgqjAi6GMuSfviWVQs+qBWHF/UXArAsTjhfuJ9vath74VK
 /dXqGkaynhqizHQubhdekwI9l4MO0Y0LXvyZSlwmwFX374A5tqfekKuBJ5NxYKBNL6YKjgNw7Sdst
 rcmV72zgRfSE=;
Date: Thu, 17 Dec 2026 18:58:46 +0000 (GMT)
From: Mark Hills <mark@xwax.org>
To: amd-gfx@lists.freedesktop.org
Subject: A redraw fault on Radeon Pro WX7100 acceleration
Message-ID: <c65a37bf-ded2-79df-c16c-7fdfbcaf8e72@xwax.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-BeenThere: amd-gfx@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Discussion list for AMD gfx <amd-gfx.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/amd-gfx>
List-Post: <mailto:amd-gfx@lists.freedesktop.org>
List-Help: <mailto:amd-gfx-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/amd-gfx>,
 <mailto:amd-gfx-request@lists.freedesktop.org?subject=subscribe>
Sender: "amd-gfx" <amd-gfx-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Please see the screenshot of redraw errors when moving windows. Not 
consistently, but very often:

  https://www.pogo.org.uk/~mark/tmp/window-move-redraw.png

It seems to go away with "AccelMode" "none".

Other things which _don't_ affect it:

- "modeset" vs "amdgpu" drivers: both affected
- rotating the monitors 90 degrees or normal
- Xorg + kernel upgrades (problem has been happening a while)

Notably the redraw is broken for FVWM window titles, and multiple app 
content (xterm, Firefox and more)

Also, it happens using FVWMs "OpaqueMove 0" option. This is a 'classic' 
window move where the user sees a wireframe window, and it seems to 
pause X screen updates.

"OpaqueMove 100" is smooth moves. The window draws every few pixels and 
other applications update, no redraw bugs seen.

So it seems to be some kind of race in the GPU acceleration?

Some diagnostics below.

If this isn't the correct place to report this, please let me know and it 
would be good to understand the components in play.

Thanks

-- 
Mark


$ grep -E '(amdgpu|EE|modeset)' /var/log/Xorg.0.log
[2026-12-17 18:13:42] Current Operating System: Linux stax 7.1.5-mh #195 SMP PREEMPT Mon Jul 27 12:45:05 BST 2026 x86_64
	(WW) warning, (EE) error, (NI) not implemented, (??) unknown.
[2026-12-17 18:13:42] (EE) dbus-core: error connecting to system bus: org.freedesktop.DBus.Error.FileNotFound (Failed to connect to socket /var/run/dbus/system_bus_socket: No such file or directory)
[2026-12-17 18:13:42] (II) LoadModule: "modesetting"
[2026-12-17 18:13:42] (II) Loading /usr/lib64/xorg/modules/drivers/modesetting_drv.so
[2026-12-17 18:13:42] (II) Module modesetting: vendor="X.Org Foundation"
[2026-12-17 18:13:42] (II) modesetting: Driver for Modesetting Kernel Drivers: kms
[2026-12-17 18:13:42] (II) modeset(0): using drv /dev/dri/card0
[2026-12-17 18:13:42] (II) modeset(0): Creating default Display subsection in Screen section
[2026-12-17 18:13:42] (==) modeset(0): Depth 24, (==) framebuffer bpp 32
[2026-12-17 18:13:42] (**) modeset(0): Option "AccelMethod" "none"
[2026-12-17 18:13:42] (==) modeset(0): RGB weight 888
[2026-12-17 18:13:42] (==) modeset(0): Default visual is TrueColor
[2026-12-17 18:13:42] (==) modeset(0): Cursor size optimization: disabled
[2026-12-17 18:13:42] (**) modeset(0): glamor disabled
[2026-12-17 18:13:42] (II) modeset(0): ShadowFB: preferred YES, enabled YES
[2026-12-17 18:13:42] (II) modeset(0): Double-buffered shadow updates: off
[2026-12-17 18:13:42] (II) modeset(0): Atomic modesetting disabled
[2026-12-17 18:13:42] (WW) modeset(0): TearFree requires Glamor acceleration
[2026-12-17 18:13:42] (II) modeset(0): Output DP-1 using monitor section DP-1
[2026-12-17 18:13:42] (II) modeset(0): Output DP-2 using monitor section DP-2
[2026-12-17 18:13:42] (**) modeset(0): Option "RightOf" "DP-1"
[2026-12-17 18:13:42] (II) modeset(0): Output DP-3 has no monitor section
[2026-12-17 18:13:42] (II) modeset(0): Output DP-4 has no monitor section
[2026-12-17 18:13:42] (II) modeset(0): EDID for output DP-1
[2026-12-17 18:13:42] (II) modeset(0): Manufacturer: GSM  Model: 5bf5  Serial#: 421907
[2026-12-17 18:13:42] (II) modeset(0): Year: 2024  Week: 5
[2026-12-17 18:13:42] (II) modeset(0): EDID Version: 1.4
[2026-12-17 18:13:42] (II) modeset(0): Digital Display Input
[2026-12-17 18:13:42] (II) modeset(0): 10 bits per channel
[2026-12-17 18:13:42] (II) modeset(0): Digital interface is DisplayPort
[2026-12-17 18:13:42] (II) modeset(0): Max Image Size [cm]: horiz.: 47  vert.: 52
[2026-12-17 18:13:42] (II) modeset(0): Gamma: 2.20
[2026-12-17 18:13:42] (II) modeset(0): DPMS capabilities: StandBy
[2026-12-17 18:13:42] (II) modeset(0): Supported color encodings: RGB 4:4:4 YCrCb 4:4:4 YCrCb 4:2:2
[2026-12-17 18:13:42] (II) modeset(0): Default color space is primary color space
[2026-12-17 18:13:42] (II) modeset(0): First detailed timing is preferred mode
[2026-12-17 18:13:42] (II) modeset(0): Preferred mode is native pixel format and refresh rate
[2026-12-17 18:13:42] (II) modeset(0): redX: 0.684 redY: 0.311   greenX: 0.259 greenY: 0.668
[2026-12-17 18:13:42] (II) modeset(0): blueX: 0.145 blueY: 0.059   whiteX: 0.313 whiteY: 0.329
[2026-12-17 18:13:42] (II) modeset(0): Supported established timings:
[2026-12-17 18:13:42] (II) modeset(0): 640x480@60Hz
[2026-12-17 18:13:42] (II) modeset(0): 800x600@60Hz
[2026-12-17 18:13:42] (II) modeset(0): 1024x768@60Hz
[2026-12-17 18:13:42] (II) modeset(0): Manufacturer's mask: 0
[2026-12-17 18:13:42] (II) modeset(0): Supported standard timings:
[2026-12-17 18:13:42] (II) modeset(0): #0: hsize: 1920  vsize 1080  refresh: 60  vid: 49361
[2026-12-17 18:13:42] (II) modeset(0): #1: hsize: 1024  vsize 768  refresh: 60  vid: 16481
[2026-12-17 18:13:42] (II) modeset(0): Supported detailed timing:
[2026-12-17 18:13:42] (II) modeset(0): clock: 483.2 MHz   Image Size:  465 x 523 mm
[2026-12-17 18:13:42] (II) modeset(0): h_active: 2560  h_sync: 2608  h_sync_end 2640 h_blank_end 2720 h_border: 0
[2026-12-17 18:13:42] (II) modeset(0): v_active: 2880  v_sync: 2883  v_sync_end 2893 v_blanking: 2962 v_border: 0
[2026-12-17 18:13:42] (II) modeset(0): Ranges: V min: 59 V max: 61 Hz, H min: 30 H max: 178 kHz, PixClock max 495 MHz
[2026-12-17 18:13:42] (II) modeset(0): Monitor name: LG SDQHD
[2026-12-17 18:13:42] (II) modeset(0): Serial No: 405NTFACD907
[2026-12-17 18:13:42] (II) modeset(0): Number of EDID sections to follow: 1
[2026-12-17 18:13:42] (II) modeset(0): EDID (in hex):
[2026-12-17 18:13:42] (II) modeset(0): 	00ffffffffffff001e6df55b13700600
[2026-12-17 18:13:42] (II) modeset(0): 	05220104b52f34789e2405af4f42ab25
[2026-12-17 18:13:42] (II) modeset(0): 	0f5054210800d1c06140010101010101
[2026-12-17 18:13:42] (II) modeset(0): 	010101010101c5bc00a0a04052b03020
[2026-12-17 18:13:42] (II) modeset(0): 	3a00d10b1200001a000000fd003b3d1e
[2026-12-17 18:13:42] (II) modeset(0): 	b231000a202020202020000000fc004c
[2026-12-17 18:13:42] (II) modeset(0): 	472053445148440a20202020000000ff
[2026-12-17 18:13:42] (II) modeset(0): 	003430354e54464143443930370a0180
[2026-12-17 18:13:42] (II) modeset(0): 	0203207123090707480103049012131f
[2026-12-17 18:13:42] (II) modeset(0): 	2283010000e305c000e6060501525251
[2026-12-17 18:13:42] (II) modeset(0): 	00000000000000000000000000000000
[2026-12-17 18:13:42] (II) modeset(0): 	00000000000000000000000000000000
[2026-12-17 18:13:42] (II) modeset(0): 	00000000000000000000000000000000
[2026-12-17 18:13:42] (II) modeset(0): 	00000000000000000000000000000000
[2026-12-17 18:13:42] (II) modeset(0): 	00000000000000000000000000000000
[2026-12-17 18:13:42] (II) modeset(0): 	000000000000000000000000000000d7
[2026-12-17 18:13:42] (II) modeset(0): Printing probed modes for output DP-1
[2026-12-17 18:13:42] (II) modeset(0): Modeline "2560x2880"x60.0  483.25  2560 2608 2640 2720  2880 2883 2893 2962 +hsync -vsync (177.7 kHz eP)
[2026-12-17 18:13:42] (II) modeset(0): Modeline "2880x1620"x60.0  303.79  2880 2928 2960 3040  1620 1623 1628 1666 +hsync -vsync (99.9 kHz d)
[2026-12-17 18:13:42] (II) modeset(0): Modeline "2560x1600"x60.0  268.54  2560 2608 2640 2720  1600 1603 1609 1646 +hsync -vsync (98.7 kHz d)
[2026-12-17 18:13:42] (II) modeset(0): Modeline "2560x1440"x60.0  241.62  2560 2608 2640 2720  1440 1443 1448 1481 +hsync -vsync (88.8 kHz d)
[2026-12-17 18:13:42] (II) modeset(0): Modeline "2048x1536"x60.0  266.87  2048 2200 2424 2800  1536 1537 1540 1589 -hsync +vsync (95.3 kHz d)
[2026-12-17 18:13:42] (II) modeset(0): Modeline "1920x1440"x60.0  233.93  1920 2048 2256 2600  1440 1441 1444 1500 -hsync +vsync (90.0 kHz d)
[2026-12-17 18:13:42] (II) modeset(0): Modeline "1856x1392"x60.0  218.20  1856 1952 2176 2528  1392 1393 1396 1439 -hsync +vsync (86.3 kHz d)
[2026-12-17 18:13:42] (II) modeset(0): Modeline "1792x1344"x60.0  204.69  1792 1920 2120 2448  1344 1345 1348 1394 -hsync +vsync (83.6 kHz d)
[2026-12-17 18:13:42] (II) modeset(0): Modeline "2048x1152"x60.0  156.94  2048 2096 2128 2208  1152 1155 1160 1185 +hsync -vsync (71.1 kHz d)
[2026-12-17 18:13:42] (II) modeset(0): Modeline "1920x1200"x60.0  154.08  1920 1968 2000 2080  1200 1203 1209 1235 +hsync -vsync (74.1 kHz d)
[2026-12-17 18:13:42] (II) modeset(0): Modeline "1920x1080"x60.0  148.50  1920 2008 2052 2200  1080 1084 1089 1125 -hsync -vsync (67.5 kHz e)
[2026-12-17 18:13:42] (II) modeset(0): Modeline "1920x1080"x60.0  148.50  1920 2008 2052 2200  1080 1084 1089 1125 +hsync +vsync (67.5 kHz e)
[2026-12-17 18:13:42] (II) modeset(0): Modeline "1920x1080"x50.0  148.50  1920 2448 2492 2640  1080 1084 1089 1125 +hsync +vsync (56.2 kHz e)
[2026-12-17 18:13:42] (II) modeset(0): Modeline "1920x1080"x59.9  148.35  1920 2008 2052 2200  1080 1084 1089 1125 +hsync +vsync (67.4 kHz e)
[2026-12-17 18:13:42] (II) modeset(0): Modeline "1920x1080"x60.0  138.61  1920 1968 2000 2080  1080 1083 1088 1111 +hsync -vsync (66.6 kHz d)
[2026-12-17 18:13:42] (II) modeset(0): Modeline "1920x1080"x30.0   74.25  1920 2008 2052 2200  1080 1084 1089 1125 +hsync +vsync (33.8 kHz e)
[2026-12-17 18:13:42] (II) modeset(0): Modeline "1920x1080"x30.0   74.18  1920 2008 2052 2200  1080 1084 1089 1125 +hsync +vsync (33.7 kHz e)
[2026-12-17 18:13:42] (II) modeset(0): Modeline "1600x1200"x60.0  161.95  1600 1664 1856 2160  1200 1201 1204 1250 +hsync +vsync (75.0 kHz d)
[2026-12-17 18:13:42] (II) modeset(0): Modeline "1680x1050"x60.0  119.19  1680 1728 1760 1840  1050 1053 1059 1080 +hsync -vsync (64.8 kHz d)
[2026-12-17 18:13:42] (II) modeset(0): Modeline "1400x1050"x60.0  122.01  1400 1488 1640 1880  1050 1052 1064 1082 +hsync +vsync (64.9 kHz d)
[2026-12-17 18:13:42] (II) modeset(0): Modeline "1600x900"x60.0   97.75  1600 1648 1680 1760  900 903 908 926 +hsync -vsync (55.5 kHz d)
[2026-12-17 18:13:42] (II) modeset(0): Modeline "1280x1024"x60.0  107.93  1280 1328 1440 1688  1024 1025 1028 1066 +hsync +vsync (63.9 kHz d)
[2026-12-17 18:13:42] (II) modeset(0): Modeline "1400x900"x60.0   86.65  1400 1448 1480 1560  900 903 913 926 +hsync -vsync (55.5 kHz d)
[2026-12-17 18:13:42] (II) modeset(0): Modeline "1280x960"x60.0  107.97  1280 1376 1488 1800  960 961 964 1000 +hsync +vsync (60.0 kHz d)
[2026-12-17 18:13:42] (II) modeset(0): Modeline "1440x810"x60.0  151.89  1440 1464 1480 1520  810 811 814 833 doublescan +hsync -vsync (99.9 kHz d)
[2026-12-17 18:13:42] (II) modeset(0): Modeline "1368x768"x60.0   72.40  1368 1416 1448 1528  768 771 781 790 +hsync -vsync (47.4 kHz d)
[2026-12-17 18:13:42] (II) modeset(0): Modeline "1280x800"x60.0   71.08  1280 1328 1360 1440  800 803 809 823 +hsync -vsync (49.4 kHz d)
[2026-12-17 18:13:42] (II) modeset(0): Modeline "1280x720"x60.0   74.25  1280 1390 1430 1650  720 725 730 750 +hsync +vsync (45.0 kHz e)
[2026-12-17 18:13:42] (II) modeset(0): Modeline "1280x720"x50.0   74.25  1280 1720 1760 1980  720 725 730 750 +hsync +vsync (37.5 kHz e)
[2026-12-17 18:13:42] (II) modeset(0): Modeline "1280x720"x59.9   74.18  1280 1390 1430 1650  720 725 730 750 +hsync +vsync (45.0 kHz e)
[2026-12-17 18:13:42] (II) modeset(0): Modeline "1280x720"x60.0   64.00  1280 1328 1360 1440  720 723 728 741 +hsync -vsync (44.4 kHz d)
[2026-12-17 18:13:42] (II) modeset(0): Modeline "1024x768"x60.0   65.00  1024 1048 1184 1344  768 771 777 806 -hsync -vsync (48.4 kHz e)
[2026-12-17 18:13:42] (II) modeset(0): Modeline "1024x768"x60.0   64.97  1024 1048 1184 1344  768 771 777 806 -hsync -vsync (48.3 kHz d)
[2026-12-17 18:13:42] (II) modeset(0): Modeline "960x720"x60.0  116.96  960 1024 1128 1300  720 720 722 750 doublescan -hsync +vsync (90.0 kHz d)
[2026-12-17 18:13:42] (II) modeset(0): Modeline "928x696"x60.0  109.02  928 976 1088 1264  696 696 698 719 doublescan -hsync +vsync (86.3 kHz d)
[2026-12-17 18:13:42] (II) modeset(0): Modeline "896x672"x60.0  102.34  896 960 1060 1224  672 672 674 697 doublescan -hsync +vsync (83.6 kHz d)
[2026-12-17 18:13:42] (II) modeset(0): Modeline "1024x576"x60.0   42.11  1024 1072 1104 1184  576 579 584 593 +hsync -vsync (35.6 kHz d)
[2026-12-17 18:13:42] (II) modeset(0): Modeline "960x600"x60.0   76.98  960 984 1000 1040  600 601 604 617 doublescan +hsync -vsync (74.0 kHz d)
[2026-12-17 18:13:42] (II) modeset(0): Modeline "960x540"x60.0   37.35  960 1008 1040 1120  540 543 548 556 +hsync -vsync (33.3 kHz d)
[2026-12-17 18:13:42] (II) modeset(0): Modeline "800x600"x60.3   40.00  800 840 968 1056  600 601 605 628 +hsync +vsync (37.9 kHz e)
[2026-12-17 18:13:42] (II) modeset(0): Modeline "800x600"x60.0   38.39  800 824 896 1024  600 601 603 625 +hsync +vsync (37.5 kHz d)
[2026-12-17 18:13:42] (II) modeset(0): Modeline "840x525"x60.0   59.60  840 864 880 920  525 526 529 540 doublescan +hsync -vsync (64.8 kHz d)
[2026-12-17 18:13:42] (II) modeset(0): Modeline "864x486"x60.0   30.71  864 912 944 1024  486 489 494 500 +hsync -vsync (30.0 kHz d)
[2026-12-17 18:13:42] (II) modeset(0): Modeline "720x576"x50.0   27.00  720 732 796 864  576 581 586 625 -hsync -vsync (31.2 kHz e)
[2026-12-17 18:13:42] (II) modeset(0): Modeline "700x525"x60.0   61.01  700 744 820 940  525 526 532 541 doublescan +hsync +vsync (64.9 kHz d)
[2026-12-17 18:13:42] (II) modeset(0): Modeline "800x450"x60.0   48.88  800 824 840 880  450 451 454 463 doublescan +hsync -vsync (55.5 kHz d)
[2026-12-17 18:13:42] (II) modeset(0): Modeline "720x480"x60.0   27.03  720 736 798 858  480 489 495 525 -hsync -vsync (31.5 kHz e)
[2026-12-17 18:13:42] (II) modeset(0): Modeline "720x480"x59.9   27.00  720 736 798 858  480 489 495 525 -hsync -vsync (31.5 kHz e)
[2026-12-17 18:13:42] (II) modeset(0): Modeline "640x512"x60.0   53.97  640 664 720 844  512 512 514 533 doublescan +hsync +vsync (63.9 kHz d)
[2026-12-17 18:13:42] (II) modeset(0): Modeline "700x450"x60.0   43.32  700 724 740 780  450 451 456 463 doublescan +hsync -vsync (55.5 kHz d)
[2026-12-17 18:13:42] (II) modeset(0): Modeline "640x480"x60.0   25.20  640 656 752 800  480 490 492 525 -hsync -vsync (31.5 kHz e)
[2026-12-17 18:13:42] (II) modeset(0): Modeline "640x480"x60.0   25.19  640 656 752 800  480 490 492 525 -hsync -vsync (31.5 kHz d)
[2026-12-17 18:13:42] (II) modeset(0): Modeline "640x480"x59.9   25.18  640 656 752 800  480 490 492 525 -hsync -vsync (31.5 kHz e)
[2026-12-17 18:13:42] (II) modeset(0): Modeline "720x405"x60.0   22.12  720 768 800 880  405 408 413 419 +hsync -vsync (25.1 kHz d)
[2026-12-17 18:13:42] (II) modeset(0): Modeline "684x384"x60.0   36.20  684 708 724 764  384 385 390 395 doublescan +hsync -vsync (47.4 kHz d)
[2026-12-17 18:13:42] (II) modeset(0): Modeline "640x360"x60.0   17.95  640 688 720 800  360 363 368 374 +hsync -vsync (22.4 kHz d)
[2026-12-17 18:13:42] (II) modeset(0): Modeline "512x384"x60.0   32.49  512 524 592 672  384 385 388 403 doublescan -hsync -vsync (48.3 kHz d)
[2026-12-17 18:13:42] (II) modeset(0): Modeline "512x288"x60.0   21.02  512 536 552 592  288 289 292 296 doublescan +hsync -vsync (35.5 kHz d)
[2026-12-17 18:13:42] (II) modeset(0): Modeline "480x270"x60.0   18.68  480 504 520 560  270 271 274 278 doublescan +hsync -vsync (33.3 kHz d)
[2026-12-17 18:13:42] (II) modeset(0): Modeline "400x300"x60.0   19.16  400 412 448 512  300 300 301 312 doublescan +hsync +vsync (37.4 kHz d)
[2026-12-17 18:13:42] (II) modeset(0): Modeline "432x243"x60.0   15.36  432 456 472 512  243 244 247 250 doublescan +hsync -vsync (30.0 kHz d)
[2026-12-17 18:13:42] (II) modeset(0): Modeline "320x240"x60.0   12.57  320 328 376 400  240 245 246 262 doublescan -hsync -vsync (31.4 kHz d)
[2026-12-17 18:13:42] (II) modeset(0): Modeline "360x202"x60.0   11.03  360 384 400 440  202 204 206 209 doublescan +hsync -vsync (25.1 kHz d)
[2026-12-17 18:13:42] (II) modeset(0): Modeline "320x180"x60.0    8.97  320 344 360 400  180 181 184 187 doublescan +hsync -vsync (22.4 kHz d)
[2026-12-17 18:13:42] (II) modeset(0): EDID for output DP-2
[2026-12-17 18:13:42] (II) modeset(0): Manufacturer: GSM  Model: 5bf5  Serial#: 346929
[2026-12-17 18:13:42] (II) modeset(0): Year: 2021  Week: 12
[2026-12-17 18:13:42] (II) modeset(0): EDID Version: 1.4
[2026-12-17 18:13:42] (II) modeset(0): Digital Display Input
[2026-12-17 18:13:42] (II) modeset(0): 10 bits per channel
[2026-12-17 18:13:42] (II) modeset(0): Digital interface is DisplayPort
[2026-12-17 18:13:42] (II) modeset(0): Max Image Size [cm]: horiz.: 47  vert.: 52
[2026-12-17 18:13:42] (II) modeset(0): Gamma: 2.20
[2026-12-17 18:13:42] (II) modeset(0): DPMS capabilities: StandBy
[2026-12-17 18:13:42] (II) modeset(0): Supported color encodings: RGB 4:4:4 YCrCb 4:4:4 YCrCb 4:2:2
[2026-12-17 18:13:42] (II) modeset(0): Default color space is primary color space
[2026-12-17 18:13:42] (II) modeset(0): First detailed timing is preferred mode
[2026-12-17 18:13:42] (II) modeset(0): Preferred mode is native pixel format and refresh rate
[2026-12-17 18:13:42] (II) modeset(0): redX: 0.684 redY: 0.311   greenX: 0.259 greenY: 0.668
[2026-12-17 18:13:42] (II) modeset(0): blueX: 0.145 blueY: 0.059   whiteX: 0.313 whiteY: 0.329
[2026-12-17 18:13:42] (II) modeset(0): Supported established timings:
[2026-12-17 18:13:42] (II) modeset(0): 640x480@60Hz
[2026-12-17 18:13:42] (II) modeset(0): 800x600@60Hz
[2026-12-17 18:13:42] (II) modeset(0): 1024x768@60Hz
[2026-12-17 18:13:42] (II) modeset(0): Manufacturer's mask: 0
[2026-12-17 18:13:42] (II) modeset(0): Supported standard timings:
[2026-12-17 18:13:42] (II) modeset(0): #0: hsize: 1920  vsize 1080  refresh: 60  vid: 49361
[2026-12-17 18:13:42] (II) modeset(0): #1: hsize: 1024  vsize 768  refresh: 60  vid: 16481
[2026-12-17 18:13:42] (II) modeset(0): Supported detailed timing:
[2026-12-17 18:13:42] (II) modeset(0): clock: 483.2 MHz   Image Size:  465 x 523 mm
[2026-12-17 18:13:42] (II) modeset(0): h_active: 2560  h_sync: 2608  h_sync_end 2640 h_blank_end 2720 h_border: 0
[2026-12-17 18:13:42] (II) modeset(0): v_active: 2880  v_sync: 2883  v_sync_end 2893 v_blanking: 2962 v_border: 0
[2026-12-17 18:13:42] (II) modeset(0): Ranges: V min: 59 V max: 61 Hz, H min: 30 H max: 178 kHz, PixClock max 495 MHz
[2026-12-17 18:13:42] (II) modeset(0): Monitor name: LG SDQHD
[2026-12-17 18:13:42] (II) modeset(0): Serial No: 112NTTQA6929
[2026-12-17 18:13:42] (II) modeset(0): Number of EDID sections to follow: 1
[2026-12-17 18:13:42] (II) modeset(0): EDID (in hex):
[2026-12-17 18:13:42] (II) modeset(0): 	00ffffffffffff001e6df55b314b0500
[2026-12-17 18:13:42] (II) modeset(0): 	0c1f0104b52f34789e2405af4f42ab25
[2026-12-17 18:13:42] (II) modeset(0): 	0f5054210800d1c06140010101010101
[2026-12-17 18:13:42] (II) modeset(0): 	010101010101c5bc00a0a04052b03020
[2026-12-17 18:13:42] (II) modeset(0): 	3a00d10b1200001a000000fd003b3d1e
[2026-12-17 18:13:42] (II) modeset(0): 	b231000a202020202020000000fc004c
[2026-12-17 18:13:42] (II) modeset(0): 	472053445148440a20202020000000ff
[2026-12-17 18:13:42] (II) modeset(0): 	003131324e54545141363932390a0177
[2026-12-17 18:13:42] (II) modeset(0): 	0203207123090707480103049012131f
[2026-12-17 18:13:42] (II) modeset(0): 	2283010000e305c000e6060501525251
[2026-12-17 18:13:42] (II) modeset(0): 	00000000000000000000000000000000
[2026-12-17 18:13:42] (II) modeset(0): 	00000000000000000000000000000000
[2026-12-17 18:13:42] (II) modeset(0): 	00000000000000000000000000000000
[2026-12-17 18:13:42] (II) modeset(0): 	00000000000000000000000000000000
[2026-12-17 18:13:42] (II) modeset(0): 	00000000000000000000000000000000
[2026-12-17 18:13:42] (II) modeset(0): 	000000000000000000000000000000d7
[2026-12-17 18:13:42] (II) modeset(0): Printing probed modes for output DP-2
[2026-12-17 18:13:42] (II) modeset(0): Modeline "2560x2880"x60.0  483.25  2560 2608 2640 2720  2880 2883 2893 2962 +hsync -vsync (177.7 kHz eP)
[2026-12-17 18:13:42] (II) modeset(0): Modeline "2880x1620"x60.0  303.79  2880 2928 2960 3040  1620 1623 1628 1666 +hsync -vsync (99.9 kHz d)
[2026-12-17 18:13:42] (II) modeset(0): Modeline "2560x1600"x60.0  268.54  2560 2608 2640 2720  1600 1603 1609 1646 +hsync -vsync (98.7 kHz d)
[2026-12-17 18:13:42] (II) modeset(0): Modeline "2560x1440"x60.0  241.62  2560 2608 2640 2720  1440 1443 1448 1481 +hsync -vsync (88.8 kHz d)
[2026-12-17 18:13:42] (II) modeset(0): Modeline "2048x1536"x60.0  266.87  2048 2200 2424 2800  1536 1537 1540 1589 -hsync +vsync (95.3 kHz d)
[2026-12-17 18:13:42] (II) modeset(0): Modeline "1920x1440"x60.0  233.93  1920 2048 2256 2600  1440 1441 1444 1500 -hsync +vsync (90.0 kHz d)
[2026-12-17 18:13:42] (II) modeset(0): Modeline "1856x1392"x60.0  218.20  1856 1952 2176 2528  1392 1393 1396 1439 -hsync +vsync (86.3 kHz d)
[2026-12-17 18:13:42] (II) modeset(0): Modeline "1792x1344"x60.0  204.69  1792 1920 2120 2448  1344 1345 1348 1394 -hsync +vsync (83.6 kHz d)
[2026-12-17 18:13:42] (II) modeset(0): Modeline "2048x1152"x60.0  156.94  2048 2096 2128 2208  1152 1155 1160 1185 +hsync -vsync (71.1 kHz d)
[2026-12-17 18:13:42] (II) modeset(0): Modeline "1920x1200"x60.0  154.08  1920 1968 2000 2080  1200 1203 1209 1235 +hsync -vsync (74.1 kHz d)
[2026-12-17 18:13:42] (II) modeset(0): Modeline "1920x1080"x60.0  148.50  1920 2008 2052 2200  1080 1084 1089 1125 -hsync -vsync (67.5 kHz e)
[2026-12-17 18:13:42] (II) modeset(0): Modeline "1920x1080"x60.0  148.50  1920 2008 2052 2200  1080 1084 1089 1125 +hsync +vsync (67.5 kHz e)
[2026-12-17 18:13:42] (II) modeset(0): Modeline "1920x1080"x50.0  148.50  1920 2448 2492 2640  1080 1084 1089 1125 +hsync +vsync (56.2 kHz e)
[2026-12-17 18:13:42] (II) modeset(0): Modeline "1920x1080"x59.9  148.35  1920 2008 2052 2200  1080 1084 1089 1125 +hsync +vsync (67.4 kHz e)
[2026-12-17 18:13:42] (II) modeset(0): Modeline "1920x1080"x60.0  138.61  1920 1968 2000 2080  1080 1083 1088 1111 +hsync -vsync (66.6 kHz d)
[2026-12-17 18:13:42] (II) modeset(0): Modeline "1920x1080"x30.0   74.25  1920 2008 2052 2200  1080 1084 1089 1125 +hsync +vsync (33.8 kHz e)
[2026-12-17 18:13:42] (II) modeset(0): Modeline "1920x1080"x30.0   74.18  1920 2008 2052 2200  1080 1084 1089 1125 +hsync +vsync (33.7 kHz e)
[2026-12-17 18:13:42] (II) modeset(0): Modeline "1600x1200"x60.0  161.95  1600 1664 1856 2160  1200 1201 1204 1250 +hsync +vsync (75.0 kHz d)
[2026-12-17 18:13:42] (II) modeset(0): Modeline "1680x1050"x60.0  119.19  1680 1728 1760 1840  1050 1053 1059 1080 +hsync -vsync (64.8 kHz d)
[2026-12-17 18:13:42] (II) modeset(0): Modeline "1400x1050"x60.0  122.01  1400 1488 1640 1880  1050 1052 1064 1082 +hsync +vsync (64.9 kHz d)
[2026-12-17 18:13:42] (II) modeset(0): Modeline "1600x900"x60.0   97.75  1600 1648 1680 1760  900 903 908 926 +hsync -vsync (55.5 kHz d)
[2026-12-17 18:13:42] (II) modeset(0): Modeline "1280x1024"x60.0  107.93  1280 1328 1440 1688  1024 1025 1028 1066 +hsync +vsync (63.9 kHz d)
[2026-12-17 18:13:42] (II) modeset(0): Modeline "1400x900"x60.0   86.65  1400 1448 1480 1560  900 903 913 926 +hsync -vsync (55.5 kHz d)
[2026-12-17 18:13:42] (II) modeset(0): Modeline "1280x960"x60.0  107.97  1280 1376 1488 1800  960 961 964 1000 +hsync +vsync (60.0 kHz d)
[2026-12-17 18:13:42] (II) modeset(0): Modeline "1440x810"x60.0  151.89  1440 1464 1480 1520  810 811 814 833 doublescan +hsync -vsync (99.9 kHz d)
[2026-12-17 18:13:42] (II) modeset(0): Modeline "1368x768"x60.0   72.40  1368 1416 1448 1528  768 771 781 790 +hsync -vsync (47.4 kHz d)
[2026-12-17 18:13:42] (II) modeset(0): Modeline "1280x800"x60.0   71.08  1280 1328 1360 1440  800 803 809 823 +hsync -vsync (49.4 kHz d)
[2026-12-17 18:13:42] (II) modeset(0): Modeline "1280x720"x60.0   74.25  1280 1390 1430 1650  720 725 730 750 +hsync +vsync (45.0 kHz e)
[2026-12-17 18:13:42] (II) modeset(0): Modeline "1280x720"x50.0   74.25  1280 1720 1760 1980  720 725 730 750 +hsync +vsync (37.5 kHz e)
[2026-12-17 18:13:42] (II) modeset(0): Modeline "1280x720"x59.9   74.18  1280 1390 1430 1650  720 725 730 750 +hsync +vsync (45.0 kHz e)
[2026-12-17 18:13:42] (II) modeset(0): Modeline "1280x720"x60.0   64.00  1280 1328 1360 1440  720 723 728 741 +hsync -vsync (44.4 kHz d)
[2026-12-17 18:13:42] (II) modeset(0): Modeline "1024x768"x60.0   65.00  1024 1048 1184 1344  768 771 777 806 -hsync -vsync (48.4 kHz e)
[2026-12-17 18:13:42] (II) modeset(0): Modeline "1024x768"x60.0   64.97  1024 1048 1184 1344  768 771 777 806 -hsync -vsync (48.3 kHz d)
[2026-12-17 18:13:42] (II) modeset(0): Modeline "960x720"x60.0  116.96  960 1024 1128 1300  720 720 722 750 doublescan -hsync +vsync (90.0 kHz d)
[2026-12-17 18:13:42] (II) modeset(0): Modeline "928x696"x60.0  109.02  928 976 1088 1264  696 696 698 719 doublescan -hsync +vsync (86.3 kHz d)
[2026-12-17 18:13:42] (II) modeset(0): Modeline "896x672"x60.0  102.34  896 960 1060 1224  672 672 674 697 doublescan -hsync +vsync (83.6 kHz d)
[2026-12-17 18:13:42] (II) modeset(0): Modeline "1024x576"x60.0   42.11  1024 1072 1104 1184  576 579 584 593 +hsync -vsync (35.6 kHz d)
[2026-12-17 18:13:42] (II) modeset(0): Modeline "960x600"x60.0   76.98  960 984 1000 1040  600 601 604 617 doublescan +hsync -vsync (74.0 kHz d)
[2026-12-17 18:13:42] (II) modeset(0): Modeline "960x540"x60.0   37.35  960 1008 1040 1120  540 543 548 556 +hsync -vsync (33.3 kHz d)
[2026-12-17 18:13:42] (II) modeset(0): Modeline "800x600"x60.3   40.00  800 840 968 1056  600 601 605 628 +hsync +vsync (37.9 kHz e)
[2026-12-17 18:13:42] (II) modeset(0): Modeline "800x600"x60.0   38.39  800 824 896 1024  600 601 603 625 +hsync +vsync (37.5 kHz d)
[2026-12-17 18:13:42] (II) modeset(0): Modeline "840x525"x60.0   59.60  840 864 880 920  525 526 529 540 doublescan +hsync -vsync (64.8 kHz d)
[2026-12-17 18:13:42] (II) modeset(0): Modeline "864x486"x60.0   30.71  864 912 944 1024  486 489 494 500 +hsync -vsync (30.0 kHz d)
[2026-12-17 18:13:42] (II) modeset(0): Modeline "720x576"x50.0   27.00  720 732 796 864  576 581 586 625 -hsync -vsync (31.2 kHz e)
[2026-12-17 18:13:42] (II) modeset(0): Modeline "700x525"x60.0   61.01  700 744 820 940  525 526 532 541 doublescan +hsync +vsync (64.9 kHz d)
[2026-12-17 18:13:42] (II) modeset(0): Modeline "800x450"x60.0   48.88  800 824 840 880  450 451 454 463 doublescan +hsync -vsync (55.5 kHz d)
[2026-12-17 18:13:42] (II) modeset(0): Modeline "720x480"x60.0   27.03  720 736 798 858  480 489 495 525 -hsync -vsync (31.5 kHz e)
[2026-12-17 18:13:42] (II) modeset(0): Modeline "720x480"x59.9   27.00  720 736 798 858  480 489 495 525 -hsync -vsync (31.5 kHz e)
[2026-12-17 18:13:42] (II) modeset(0): Modeline "640x512"x60.0   53.97  640 664 720 844  512 512 514 533 doublescan +hsync +vsync (63.9 kHz d)
[2026-12-17 18:13:42] (II) modeset(0): Modeline "700x450"x60.0   43.32  700 724 740 780  450 451 456 463 doublescan +hsync -vsync (55.5 kHz d)
[2026-12-17 18:13:42] (II) modeset(0): Modeline "640x480"x60.0   25.20  640 656 752 800  480 490 492 525 -hsync -vsync (31.5 kHz e)
[2026-12-17 18:13:42] (II) modeset(0): Modeline "640x480"x60.0   25.19  640 656 752 800  480 490 492 525 -hsync -vsync (31.5 kHz d)
[2026-12-17 18:13:42] (II) modeset(0): Modeline "640x480"x59.9   25.18  640 656 752 800  480 490 492 525 -hsync -vsync (31.5 kHz e)
[2026-12-17 18:13:42] (II) modeset(0): Modeline "720x405"x60.0   22.12  720 768 800 880  405 408 413 419 +hsync -vsync (25.1 kHz d)
[2026-12-17 18:13:42] (II) modeset(0): Modeline "684x384"x60.0   36.20  684 708 724 764  384 385 390 395 doublescan +hsync -vsync (47.4 kHz d)
[2026-12-17 18:13:42] (II) modeset(0): Modeline "640x360"x60.0   17.95  640 688 720 800  360 363 368 374 +hsync -vsync (22.4 kHz d)
[2026-12-17 18:13:42] (II) modeset(0): Modeline "512x384"x60.0   32.49  512 524 592 672  384 385 388 403 doublescan -hsync -vsync (48.3 kHz d)
[2026-12-17 18:13:42] (II) modeset(0): Modeline "512x288"x60.0   21.02  512 536 552 592  288 289 292 296 doublescan +hsync -vsync (35.5 kHz d)
[2026-12-17 18:13:42] (II) modeset(0): Modeline "480x270"x60.0   18.68  480 504 520 560  270 271 274 278 doublescan +hsync -vsync (33.3 kHz d)
[2026-12-17 18:13:42] (II) modeset(0): Modeline "400x300"x60.0   19.16  400 412 448 512  300 300 301 312 doublescan +hsync +vsync (37.4 kHz d)
[2026-12-17 18:13:42] (II) modeset(0): Modeline "432x243"x60.0   15.36  432 456 472 512  243 244 247 250 doublescan +hsync -vsync (30.0 kHz d)
[2026-12-17 18:13:42] (II) modeset(0): Modeline "320x240"x60.0   12.57  320 328 376 400  240 245 246 262 doublescan -hsync -vsync (31.4 kHz d)
[2026-12-17 18:13:42] (II) modeset(0): Modeline "360x202"x60.0   11.03  360 384 400 440  202 204 206 209 doublescan +hsync -vsync (25.1 kHz d)
[2026-12-17 18:13:42] (II) modeset(0): Modeline "320x180"x60.0    8.97  320 344 360 400  180 181 184 187 doublescan +hsync -vsync (22.4 kHz d)
[2026-12-17 18:13:42] (II) modeset(0): EDID for output DP-3
[2026-12-17 18:13:42] (II) modeset(0): EDID for output DP-4
[2026-12-17 18:13:42] (II) modeset(0): Output DP-1 connected
[2026-12-17 18:13:42] (II) modeset(0): Output DP-2 connected
[2026-12-17 18:13:42] (II) modeset(0): Output DP-3 disconnected
[2026-12-17 18:13:42] (II) modeset(0): Output DP-4 disconnected
[2026-12-17 18:13:42] (II) modeset(0): Using user preference for initial modes
[2026-12-17 18:13:42] (II) modeset(0): Output DP-1 using initial mode 2560x2880 +0+0
[2026-12-17 18:13:42] (II) modeset(0): Output DP-2 using initial mode 2560x2880 +0+0
[2026-12-17 18:13:42] (==) modeset(0): Using gamma correction (1.0, 1.0, 1.0)
[2026-12-17 18:13:42] (==) modeset(0): DPI set to (96, 96)
[2026-12-17 18:13:42] (==) modeset(0): Backing store enabled
[2026-12-17 18:13:42] (==) modeset(0): Silken mouse enabled
[2026-12-17 18:13:42] (II) modeset(0): Initializing kms color map for depth 24, 8 bpc.
[2026-12-17 18:13:42] (==) modeset(0): DPMS enabled
[2026-12-17 18:13:42] (II) Initializing extension MIT-SCREEN-SAVER
[2026-12-17 18:13:42] (II) modeset(0): Damage tracking initialized
[2026-12-17 18:13:42] (II) modeset(0): Setting screen physical size to 1354 x 762
[2026-12-17 18:13:42] (II) XINPUT: Adding extended input device "Logitech USB Receiver" (type: TOUCHSCREEN, id 14)
[2026-12-17 18:13:42] (EE) dbus-core: error connecting to system bus: org.freedesktop.DBus.Error.FileNotFound (Failed to connect to socket /var/run/dbus/system_bus_socket: No such file or directory)
[2026-12-17 18:13:42] (II) modeset(0): Disabling kernel dirty updates, not required.


$ lspci -vv
[...]
01:00.0 VGA compatible controller: Advanced Micro Devices, Inc. [AMD/ATI] Ellesmere [Radeon Pro WX 7100] (prog-if 00 [VGA controller])
	Subsystem: Advanced Micro Devices, Inc. [AMD/ATI] Device 0b0d
	Control: I/O+ Mem+ BusMaster+ SpecCycle- MemWINV- VGASnoop- ParErr- Stepping- SERR- FastB2B- DisINTx+
	Status: Cap+ 66MHz- UDF- FastB2B- ParErr- DEVSEL=fast >TAbort- <TAbort- <MAbort- >SERR- <PERR- INTx-
	Latency: 0, Cache Line Size: 64 bytes
	Interrupts: pin B disabled, MSI(X) routed to IRQ 134
	Region 0: Memory at d0000000 (64-bit, prefetchable) [size=256M]
	Region 2: Memory at e0000000 (64-bit, prefetchable) [size=2M]
	Region 4: I/O ports at e000 [size=256]
	Region 5: Memory at efe00000 (32-bit, non-prefetchable) [size=256K]
	Expansion ROM at 000c0000 [disabled] [size=128K]
	Capabilities: [48] Vendor Specific Information: Len=08 <?>
	Capabilities: [50] Power Management version 3
		Flags: PMEClk- DSI- D1+ D2+ AuxCurrent=0mA PME(D0-,D1+,D2+,D3hot+,D3cold+)
		Status: D0 NoSoftRst+ PME-Enable- DSel=0 DScale=0 PME-
	Capabilities: [58] Express (v2) Legacy Endpoint, IntMsgNum 0
		DevCap:	MaxPayload 256 bytes, PhantFunc 0, Latency L0s <4us, L1 unlimited
			ExtTag+ AttnBtn- AttnInd- PwrInd- RBE+ FLReset- TEE-IO-
		DevCtl:	CorrErr- NonFatalErr- FatalErr- UnsupReq-
			RlxdOrd+ ExtTag+ PhantFunc- AuxPwr- NoSnoop+
			MaxPayload 256 bytes, MaxReadReq 512 bytes
		DevSta:	CorrErr+ NonFatalErr- FatalErr- UnsupReq+ AuxPwr- TransPend-
		LnkCap:	Port #0, Speed 8GT/s, Width x16, ASPM L1, Exit Latency L1 <1us
			ClockPM- Surprise- LLActRep- BwNot- ASPMOptComp+
		LnkCtl:	ASPM L1 Enabled; RCB 64 bytes, LnkDisable- CommClk+
			ExtSynch- ClockPM- AutWidDis- BWInt- AutBWInt- FltModeDis-
		LnkSta:	Speed 8GT/s, Width x16
			TrErr- Train- SlotClk+ DLActive- BWMgmt- ABWMgmt-
		DevCap2: Completion Timeout: Not Supported, TimeoutDis- NROPrPrP- LTR+
			 10BitTagComp- 10BitTagReq- OBFF Not Supported, ExtFmt+ EETLPPrefix+, MaxEETLPPrefixes 1
			 EmergencyPowerReduction Not Supported, EmergencyPowerReductionInit-
			 FRS-
			 AtomicOpsCap: 32bit+ 64bit+ 128bitCAS-
		DevCtl2: Completion Timeout: 50us to 50ms, TimeoutDis-
			 AtomicOpsCtl: ReqEn+
			 IDOReq- IDOCompl- LTR+ EmergencyPowerReductionReq-
			 10BitTagReq- OBFF Disabled, EETLPPrefixBlk-
		LnkCap2: Supported Link Speeds: 2.5-8GT/s, Crosslink- Retimer- 2Retimers- DRS-
		LnkCtl2: Target Link Speed: 8GT/s, EnterCompliance- SpeedDis-
			 Transmit Margin: Normal Operating Range, EnterModifiedCompliance- ComplianceSOS-
			 Compliance Preset/De-emphasis: -6dB de-emphasis, 0dB preshoot
		LnkSta2: Current De-emphasis Level: -3.5dB, EqualizationComplete+ EqualizationPhase1+
			 EqualizationPhase2+ EqualizationPhase3+ LinkEqualizationRequest-
			 Retimer- 2Retimers- CrosslinkRes: unsupported, FltMode-
	Capabilities: [a0] MSI: Enable+ Count=1/1 Maskable- 64bit+
		Address: 00000000fee00000  Data: 002a
	Kernel driver in use: amdgpu
	Kernel modules: amdgpu

01:00.1 Audio device: Advanced Micro Devices, Inc. [AMD/ATI] Ellesmere HDMI Audio [Radeon RX 470/480 / 570/580/590] (prog-if 00 [HDA compatible])
	Subsystem: Advanced Micro Devices, Inc. [AMD/ATI] Ellesmere HDMI Audio [Radeon RX 470/480 / 570/580/590]
	Control: I/O+ Mem+ BusMaster+ SpecCycle- MemWINV- VGASnoop- ParErr- Stepping- SERR- FastB2B- DisINTx-
	Status: Cap+ 66MHz- UDF- FastB2B- ParErr- DEVSEL=fast >TAbort- <TAbort- <MAbort- >SERR- <PERR- INTx-
	Latency: 0, Cache Line Size: 64 bytes
	Interrupts: pin C routed to IRQ 10
	Region 0: Memory at efe60000 (64-bit, non-prefetchable) [size=16K]
	Capabilities: [48] Vendor Specific Information: Len=08 <?>
	Capabilities: [50] Power Management version 3
		Flags: PMEClk- DSI- D1+ D2+ AuxCurrent=0mA PME(D0-,D1-,D2-,D3hot-,D3cold-)
		Status: D0 NoSoftRst+ PME-Enable- DSel=0 DScale=0 PME-
	Capabilities: [58] Express (v2) Legacy Endpoint, IntMsgNum 0
		DevCap:	MaxPayload 256 bytes, PhantFunc 0, Latency L0s <4us, L1 unlimited
			ExtTag+ AttnBtn- AttnInd- PwrInd- RBE+ FLReset- TEE-IO-
		DevCtl:	CorrErr- NonFatalErr- FatalErr- UnsupReq-
			RlxdOrd+ ExtTag+ PhantFunc- AuxPwr- NoSnoop+
			MaxPayload 256 bytes, MaxReadReq 512 bytes
		DevSta:	CorrErr+ NonFatalErr- FatalErr- UnsupReq+ AuxPwr- TransPend-
		LnkCap:	Port #0, Speed 8GT/s, Width x16, ASPM L1, Exit Latency L1 <1us
			ClockPM- Surprise- LLActRep- BwNot- ASPMOptComp+
		LnkCtl:	ASPM L1 Enabled; RCB 64 bytes, LnkDisable- CommClk+
			ExtSynch- ClockPM- AutWidDis- BWInt- AutBWInt- FltModeDis-
		LnkSta:	Speed 8GT/s, Width x16
			TrErr- Train- SlotClk+ DLActive- BWMgmt- ABWMgmt-
		DevCap2: Completion Timeout: Not Supported, TimeoutDis- NROPrPrP- LTR+
			 10BitTagComp- 10BitTagReq- OBFF Not Supported, ExtFmt+ EETLPPrefix+, MaxEETLPPrefixes 1
			 EmergencyPowerReduction Not Supported, EmergencyPowerReductionInit-
			 FRS-
			 AtomicOpsCap: 32bit+ 64bit+ 128bitCAS-
		DevCtl2: Completion Timeout: 50us to 50ms, TimeoutDis-
			 AtomicOpsCtl: ReqEn-
			 IDOReq- IDOCompl- LTR- EmergencyPowerReductionReq-
			 10BitTagReq- OBFF Disabled, EETLPPrefixBlk-
		LnkSta2: Current De-emphasis Level: -3.5dB, EqualizationComplete- EqualizationPhase1-
			 EqualizationPhase2- EqualizationPhase3- LinkEqualizationRequest-
			 Retimer- 2Retimers- CrosslinkRes: unsupported, FltMode-
	Capabilities: [a0] MSI: Enable- Count=1/1 Maskable- 64bit+
		Address: 0000000000000000  Data: 0000


$ lsmod | grep -E '(amdgpu|fb|drm)'
amdgpu              12222464  2
drm_client_lib         16384  1 amdgpu
drm_buddy              12288  1 amdgpu
drm_ttm_helper         16384  2 amdgpu
syscopyarea            12288  1 drm_ttm_helper
ttm                    77824  2 amdgpu,drm_ttm_helper
sysfillrect            12288  1 drm_ttm_helper
sysimgblt              12288  1 drm_ttm_helper
fb_sys_fops            12288  1 drm_ttm_helper
drm_exec               12288  1 amdgpu
drm_suballoc_helper    16384  1 amdgpu
gpu_sched              49152  1 amdgpu
drm_panel_backlight_quirks    12288  1 amdgpu
amdxcp                 12288  1 amdgpu
drm_display_helper    155648  1 amdgpu
drm_kms_helper        155648  4 drm_display_helper,amdgpu,drm_ttm_helper,drm_client_lib
drm                   528384  15 gpu_sched,drm_panel_backlight_quirks,drm_kms_helper,drm_exec,drm_suballoc_helper,drm_display_helper,drm_buddy,amdgpu,drm_ttm_helper,drm_client_lib,ttm,amdxcp
drm_panel_orientation_quirks    32768  1 drm
cec                    57344  2 drm_display_helper,amdgpu
i2c_algo_bit           12288  1 amdgpu
video                  69632  1 amdgpu
fb                    114688  73 drm_kms_helper,drm_ttm_helper
backlight              16384  4 video,drm_display_helper,amdgpu,drm
font                   20480  1 fb
i2c_core               81920  6 i2c_algo_bit,drm_display_helper,i2c_smbus,amdgpu,i2c_i801,drm


$ zcat /proc/config.gz | grep -iE '(amdgpu|drm|fb)' | grep -v 'not set'
CONFIG_DRM=m
# DRM debugging options
# end of DRM debugging options
CONFIG_DRM_MIPI_DSI=y
CONFIG_DRM_KMS_HELPER=m
CONFIG_DRM_CLIENT=y
CONFIG_DRM_CLIENT_LIB=m
CONFIG_DRM_CLIENT_SELECTION=m
CONFIG_DRM_CLIENT_SETUP=y
# Supported DRM clients
CONFIG_DRM_FBDEV_EMULATION=y
CONFIG_DRM_FBDEV_OVERALLOC=100
CONFIG_DRM_CLIENT_DEFAULT_FBDEV=y
CONFIG_DRM_CLIENT_DEFAULT="fbdev"
# end of Supported DRM clients
CONFIG_DRM_DISPLAY_HELPER=m
CONFIG_DRM_DISPLAY_DP_HELPER=y
CONFIG_DRM_DISPLAY_DSC_HELPER=y
CONFIG_DRM_DISPLAY_HDCP_HELPER=y
CONFIG_DRM_DISPLAY_HDMI_CEC_NOTIFIER_HELPER=y
CONFIG_DRM_DISPLAY_HDMI_HELPER=y
CONFIG_DRM_TTM=m
CONFIG_DRM_EXEC=m
CONFIG_DRM_BUDDY=m
CONFIG_DRM_TTM_HELPER=m
CONFIG_DRM_SUBALLOC_HELPER=m
CONFIG_DRM_SCHED=m
CONFIG_DRM_PANEL_BACKLIGHT_QUIRKS=m
CONFIG_DRM_AMDGPU=m
CONFIG_DRM_AMD_DC=y
CONFIG_DRM_AMD_DC_FP=y
CONFIG_DRM_BRIDGE=y
CONFIG_DRM_PANEL_BRIDGE=y
CONFIG_DRM_I915=m
CONFIG_DRM_I915_FORCE_PROBE=""
CONFIG_DRM_I915_CAPTURE_ERROR=y
CONFIG_DRM_I915_COMPRESS_ERROR=y
# drm/i915 Debugging
# end of drm/i915 Debugging
# drm/i915 Profile Guided Optimisation
CONFIG_DRM_I915_REQUEST_TIMEOUT=20000
CONFIG_DRM_I915_FENCE_TIMEOUT=10000
CONFIG_DRM_I915_USERFAULT_AUTOSUSPEND=250
CONFIG_DRM_I915_HEARTBEAT_INTERVAL=2500
CONFIG_DRM_I915_PREEMPT_TIMEOUT=640
CONFIG_DRM_I915_PREEMPT_TIMEOUT_COMPUTE=7500
CONFIG_DRM_I915_MAX_REQUEST_BUSYWAIT=8000
CONFIG_DRM_I915_STOP_TIMEOUT=100
CONFIG_DRM_I915_TIMESLICE_DURATION=1
# end of drm/i915 Profile Guided Optimisation
CONFIG_DRM_PANEL=y
CONFIG_DRM_PANEL_ORIENTATION_QUIRKS=m
CONFIG_FB=m
CONFIG_FB_RADEON=m
CONFIG_FB_RADEON_I2C=y
CONFIG_FB_CORE=m
CONFIG_FB_NOTIFY=y
CONFIG_FB_DDC=m
CONFIG_FB_CFB_FILLRECT=m
CONFIG_FB_CFB_COPYAREA=m
CONFIG_FB_CFB_IMAGEBLIT=m
CONFIG_FB_SYS_FILLRECT=m
CONFIG_FB_SYS_COPYAREA=m
CONFIG_FB_SYS_IMAGEBLIT=m
CONFIG_FB_SYSMEM_FOPS=m
CONFIG_FB_DEFERRED_IO=y
CONFIG_FB_IOMEM_FOPS=m
CONFIG_FB_IOMEM_HELPERS=y
CONFIG_FB_SYSMEM_HELPERS=y
CONFIG_FB_SYSMEM_HELPERS_DEFERRED=y
CONFIG_FB_MODE_HELPERS=y
CONFIG_CRYPTO_LIB_AESCFB=m


