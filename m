Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DD96606A329
	for <amd-gfx@archiver.kernel.org>; Mon, 14 Dec 2026 13:55:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QFeiRpix
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D118510F67C;
	Mon, 14 Dec 2026 13:55:35 +0000 (UTC)
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com
 [209.85.128.54])
 by gabe.freedesktop.org (Postfix) with ESMTPS id ECA0D10E600
 for <amd-gfx@lists.freedesktop.org>; Sun, 13 Dec 2026 13:07:58 +0000 (UTC)
Received: by mail-wm1-f54.google.com with SMTP id
 5b1f17b1804b1-4bbd2c5931bso17029705e9.2
 for <amd-gfx@lists.freedesktop.org>; Sun, 13 Dec 2026 05:07:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797167277; x=1797772077; darn=lists.freedesktop.org;
 h=content-language:subject:to:from:user-agent:mime-version:date
 :message-id:content-type:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=UuEnq/CGTT+wgBwAUqKnUzb62H4oYKchUlco5pU6/fE=;
 b=QFeiRpixlhFvcQzNaWzJPNgXdCP1ep2bPHqKFzNd/Q1t7braVlWSBco1ITiCNWBcB/
 VmsRoDoJhS665Sgx3PK5yv389EXtFpamiU18CwPzW32+SL9a5eVIwutszUKhztGo6QZh
 091CiOHtYgHJjOYJPO0S3Eaoc5dbpjQoT/3I/aQ8vX7PXN5FIT/Ytra0nYjJW0acXQnI
 030gj3mcIYpyZA+hi3jOe74P92uP4cT73pP0SQ14R9e0NzG7kkhX5jwKW4yJ4kIDaAfM
 P1gDpNM5gHhJpoTJzN9kaZdyO5XwbEXqHy4ystIlODrt8WsZ2WTNqy/oAI27e+nPAX0G
 bI0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797167277; x=1797772077;
 h=content-language:subject:to:from:user-agent:mime-version:date
 :message-id:content-type:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=UuEnq/CGTT+wgBwAUqKnUzb62H4oYKchUlco5pU6/fE=;
 b=qFzYL3iR2YVbl/L2tMS1TvHdpEF0U6fIlDgHk1sZuLWep5yn1Zuf5sFKibwAel8LM7
 gWNcdRbMoaGlWRMHvsosDg8bWE6AhUJsEM5pzPfypQTOrZ4b2O5+o+PVuH9tRxGp8EQB
 NtMg6Ql0s9gIuIeiq1PivYO9DOEKqM3cUqXl925NDJiPafnvyXWah9/yWc472rTFBqJA
 CfbERTrDwME3NR/2zWJtsHM8aShqImyEbVbeTntxvgkHvMWlDXkmppOBc4VPj8meCMMy
 zX1tD/b+JeDyLfw63rbChJ2wxKDOhcKw5sIIhnZc9pLUDAXpq4c/sADDuBYtArUSmlu7
 oQDg==
X-Gm-Message-State: APuU4Z+YSAsx2xbQuMIuRW57/3ApTCw430fyHf+z9fU2mw7cnl+6KMlm
 PNTMoLCyULwh4a+JnnA1wZUaHuz3fp5mUTw72OX/PUpvgM4hPyg7K1F+kkmE0KbV
X-Gm-Gg: AZFdTZffZK2nYynrFXxCBeM/NEgj/97rjF43UoIEC3UF08sjwStCiWlr3XBucYEk3jD
 uDJxCT/c0E2oE5fFEgmUZBuN3x8p1f+MCcv0RX+z3arCxt06Qrr6VWQMpOicWahNaPJkXHu2EU4
 rZ2JQ/2kzl6K2EstfPnXc9LEjJ5Isguq/TTMJpSS290yWJrRMZsvjlZLv4iFhlTVAcEV6Yw7wv/
 ZZ3vkqhKYvRCjYWXT+lRDAjt4fx1BNLmI3hwr5MXZWb1hhyVVKn43AXTXoGXwH2LkHFJNtBC/lt
 J9GwQiWjxoHOwUYqJ+XkY8nPCqplHSasVrVELmpJkf2UAQOD6QXLTUaNxVHDhPtGCKMZxtbu4Pg
 T+5yx3gIHjv1Sew0pdzmb1eiEljDY1LF50LQHQEujChH3OGqbaEn+YWCXiTLr+aEwR/nQA+F+gI
 7yXJjJXnUoBk7WiQQ+GhWNxWkzKtRU8bb2TOZ1aqZzFJjMlC6eGLKwNaYZz0Zyy0pvrYFX1Gnct
 LkizwCu0TMD2C/LKnyuajTGoykKF3i1Z2sQImymZYClqppZTsRQ5nBMZEu03kThE1ETz1Lw2k8C
 ReE1bicgN0kRs1s1Hlm8njnlGgZB8qsT
X-Received: by 2002:a05:600c:4ecc:b0:4bd:812a:58a with SMTP id
 5b1f17b1804b1-4bd812a077fmr14289975e9.3.1797167277092; 
 Sun, 13 Dec 2026 05:07:57 -0800 (PST)
Received: from [192.168.0.25] ([31.223.98.81])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc27a0e290sm131101555e9.0.2026.12.13.05.07.56
 for <amd-gfx@lists.freedesktop.org>
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Sun, 13 Dec 2026 05:07:56 -0800 (PST)
Content-Type: multipart/mixed; boundary="------------7XRmT4T1ktKVJIVBGEH5lFKF"
Message-ID: <a8f926d3-6fda-4042-9ff7-6b9620cc1ea7@gmail.com>
Date: Sun, 13 Dec 2026 16:07:55 +0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Volkan Gazioglu <vgazioglu@gmail.com>
To: amd-gfx@lists.freedesktop.org
Subject: Re: VCN 4.0 ring reset cannot recover a power-gated block, taking
 down the whole GPU (Phoenix, vcn_v4_0)
Content-Language: tr
X-Mailman-Approved-At: Mon, 14 Dec 2026 13:55:19 +0000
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
X-Spam-Status: No, score=-4.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This is a multi-part message in MIME format.
--------------7XRmT4T1ktKVJIVBGEH5lFKF
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hello Lukas, hello list,

I can reproduce the same failure on the same SoC and the same VCN IP
block, with the same register-miss pattern. Adding my data as another
data point.

Hardware / software
-------------------
- HP Victus 15-fb2xxx, AMD Ryzen 7 8845HS w/ Radeon 780M (Phoenix3,
   1002:1900 rev c5), iGPU 0000:06:00.0, DCN 3.1.4, vcn_v4_0_0.
- VCN firmware: ENC 1.19 DEC 7 VEP 0 Revision 0.
- linux-firmware 20240318.git3b128b60-0ubuntu3.5 
(linux-firmware-amd-graphics).
- Kernel 7.0.0-44-generic (Ubuntu 24.04 base / Linux Mint 22.3).
- Mesa 25.2.8-0ubuntu0.24.04.5 radeonsi VA-API.
- amdgpu: gpu_recovery=-1, reset_method=-1, pg_mask=0xFFFFFFFF (defaults).
- Internal panel is driven by the iGPU (eDP-1); the NVIDIA RTX 4060 is
   render-only.
- BIOS: HP/AMI F.04 (2024-07-24).

Symptom is identical: during VA-API hardware decode the unified VCN ring
stops retiring work, the ring reset fails because regUVD_POWER_STATUS
stays at 0x2 instead of 0x1, the MODE2 full-adapter reset reports
success, resuming vcn_v4_0 times out (-110), and the driver gives up
with "GPU Recovery Failed: -110". The display dies while the CPU/kernel
keeps running; the machine has to be hard-reset.

Two occurrences in ~9 days, both during VA-API decode:
- 2026-12-04 18:45, Celluloid (GStreamer VA-API), thread celluloid:cs0.
- 2026-12-13 15:47, OpenCode desktop (Electron/Chromium VA-API),
   thread ai.opencod:cs0. The kernel stayed alive: an Ollama service
   kept answering requests for ~2 minutes after the display was dead.
   Hard reset was used at ~15:50.

No suspend/resume involved. No OOM: ~3.1 GB of 15.2 GB RAM available,
swap ~60% free, earlyoom never fired. Two other boots in the same
period had no VCN timeout, so it is intermittent.

Register miss counts from the 2026-12-13 boot (they match the counts in
your report exactly):

   8x regUVD_POWER_STATUS expected 0x00000001 read 0x00000002
   4x regUVD_RB_RPTR     expected 0x00000040 read 0x00000000
   1x regUVD_RB_RPTR     expected 0x00000140 read 0x000000c0

Log excerpt (2026-12-13):

amdgpu 0000:06:00.0: ring vcn_unified_0 timeout, signaled seq=47945, 
emitted seq=47947
amdgpu 0000:06:00.0:  Process ai.opencode pid 17053 thread 
ai.opencod:cs0 pid 17362
amdgpu 0000:06:00.0: Starting vcn_unified_0 ring reset
amdgpu 0000:06:00.0: Register(0) [regUVD_POWER_STATUS] failed to reach 
value 0x00000001 != 0x00000002n
amdgpu 0000:06:00.0: Register(0) [regUVD_RB_RPTR] failed to reach value 
0x00000140 != 0x000000c0n
amdgpu 0000:06:00.0: Ring vcn_unified_0 reset failed
amdgpu 0000:06:00.0: GPU reset begin!. Source:  1
amdgpu 0000:06:00.0: MODE2 reset
amdgpu 0000:06:00.0: GPU reset succeeded, trying to resume
amdgpu 0000:06:00.0: SMU is resuming...
amdgpu 0000:06:00.0: SMU is resumed successfully!
amdgpu 0000:06:00.0: [drm:amdgpu_ring_test_helper [amdgpu]] *ERROR* ring 
vcn_unified_0 test failed (-110)
amdgpu 0000:06:00.0: resume of IP block <vcn_v4_0> failed -110
amdgpu 0000:06:00.0: GPU reset end with ret = -110
amdgpu 0000:06:00.0: GPU Recovery Failed: -110

Workaround in use: VA-API disabled in userspace (Firefox
media.ffmpeg.vaapi.enabled=false; mpv/Celluloid hwdec=no;
Chromium/Electron 
--disable-features=VaapiVideoDecoder,VaapiVideoDecodeLinuxGL).
This avoids the trigger but is not a fix.

One configuration note: the kernel command line contains a non-default
pcie_aspm=force. I will remove it and retest; mentioning it for
completeness. No suspend/resume was involved in either occurrence.

I saw your question about the VCN 1.0 suspend-path guard from 2022. If
there is a candidate patch that adds the same guard to the VCN 4.0 ring
reset path, I am happy to test it on this machine and report back.

The full report (with the second occurrence's log) is attached as
plain text.

Best regards,
Volkan Gazioglu

--------------7XRmT4T1ktKVJIVBGEH5lFKF
Content-Type: text/markdown; charset=UTF-8; name="amd-vcn-crash-report.md"
Content-Disposition: attachment; filename="amd-vcn-crash-report.md"
Content-Transfer-Encoding: base64

IyBWQ04gNC4wICh2Y25fdjRfMCwgUmFkZW9uIDc4ME0gLyBQaG9lbml4Myk6IHJpbmcgcmVz
ZXQgY2Fubm90IHJlY292ZXIgcG93ZXItZ2F0ZWQgYmxvY2sg4oaSIEdQVSBSZWNvdmVyeSBG
YWlsZWQgLTExMCwgZGlzcGxheSBkZWFkLCBoYXJkIHJlc2V0IHJlcXVpcmVkCgo+IFJlYWR5
LXRvLXNlbmQgcmVwb3J0LiBSZXBseSB0byB0aGUgZXhpc3RpbmcgYW1kLWdmeCB0aHJlYWQ6
Cj4gaHR0cHM6Ly9saXN0cy5mcmVlZGVza3RvcC5vcmcvYXJjaGl2ZXMvYW1kLWdmeC8yMDI2
LUF1Z3VzdC8xNTEzMTguaHRtbAo+ICgiVkNOIDQuMCByaW5nIHJlc2V0IGNhbm5vdCByZWNv
dmVyIGEgcG93ZXItZ2F0ZWQgYmxvY2ssIHRha2luZyBkb3duIHRoZSB3aG9sZSBHUFUgKFBo
b2VuaXgsIHZjbl92NF8wKSIpCj4KPiBSZWFzb24gZm9yIHJlcGx5aW5nIGluc3RlYWQgb2Yg
b3BlbmluZyBhIG5ldyBpc3N1ZTogc2FtZSBTb0MsIHNhbWUgVkNOIElQIGJsb2NrLAo+IHNh
bWUgZmlybXdhcmUsIHNhbWUgcmVnaXN0ZXItbWlzcyBwYXR0ZXJuIGFzIHRoZSBleGlzdGlu
ZyByZXBvcnQuCgojIyBIYXJkd2FyZSAvIHNvZnR3YXJlCgp8IEl0ZW0gfCBWYWx1ZSB8Cnwt
LS18LS0tfAp8IE1hY2hpbmUgfCBIUCBWaWN0dXMgMTUtZmIyeHh4IChsYXB0b3ApIHwKfCBT
b0MgfCBBTUQgUnl6ZW4gNyA4ODQ1SFMgdy8gUmFkZW9uIDc4ME0gKFBob2VuaXgzLCBgMTAw
MjoxOTAwYCByZXYgYzUpIHwKfCBpR1BVIChkaXNwbGF5KSB8IFJhZGVvbiA3ODBNLCBgMDAw
MDowNjowMC4wYCwgRENOIDMuMS40IHwKfCBkR1BVIHwgTlZJRElBIFJUWCA0MDYwIE1heC1R
IChgMTBkZToyOGEwYCksIGRyaXZlciA1ODAuMTk2LjExIHwKfCBEaXNwbGF5IHwgZURQLTEg
ZHJpdmVuIGJ5IGFtZGdwdSAoaUdQVSk7IE5WSURJQSBpcyByZW5kZXItb25seSB8CnwgVkNO
IElQIGJsb2NrIHwgYHZjbl92NF8wXzBgICh2Y25fdjRfMCkgfAp8IFZDTiBmaXJtd2FyZSB8
IEVOQzogMS4xOSBERUM6IDcgVkVQOiAwIFJldmlzaW9uOiAwIHwKfCBsaW51eC1maXJtd2Fy
ZSB8IGAyMDI0MDMxOC5naXQzYjEyOGI2MC0wdWJ1bnR1My41YCAoYGxpbnV4LWZpcm13YXJl
LWFtZC1ncmFwaGljc2ApIHwKfCBLZXJuZWwgfCBgNy4wLjAtNDQtZ2VuZXJpY2AgKFVidW50
dSAyNC4wNCBiYXNlLCBMaW51eCBNaW50IDIyLjMpIHwKfCBNZXNhIHwgMjUuMi44LTB1YnVu
dHUwLjI0LjA0LjUgKHJhZGVvbnNpLCBWQS1BUEkpIHwKfCBhbWRncHUgcGFyYW1zIHwgYGdw
dV9yZWNvdmVyeT0tMWAsIGByZXNldF9tZXRob2Q9LTFgLCBgcGdfbWFzaz0weEZGRkZGRkZG
YCAoYWxsIGRlZmF1bHQpIHwKfCBCSU9TIHwgQU1JL0hQIEYuMDQgKDIwMjQtMDctMjQpIHwK
CiMjIFN1bW1hcnkKCkR1cmluZyBWQS1BUEkgaGFyZHdhcmUgdmlkZW8gZGVjb2RlLCB0aGUg
dW5pZmllZCBWQ04gcmluZyBzdG9wcyByZXRpcmluZyB3b3JrLgpUaGUgcmluZyByZXNldCBm
YWlscyBiZWNhdXNlIGByZWdVVkRfUE9XRVJfU1RBVFVTYCBuZXZlciByZWFjaGVzIHRoZSBl
eHBlY3RlZAp2YWx1ZSAocmVhZHMgYDB4MmAsIGV4cGVjdHMgYDB4MWApLCB0aGUgZXNjYWxh
dGVkIE1PREUyIGZ1bGwtR1BVIHJlc2V0IHJlcG9ydHMKc3VjY2VzcywgYnV0IHJlc3VtaW5n
IHRoZSBgdmNuX3Y0XzBgIElQIGJsb2NrIHRpbWVzIG91dCAoYC0xMTBgKS4gVGhlIGRyaXZl
cgp0aGVuIGdpdmVzIHVwIHdpdGggYEdQVSBSZWNvdmVyeSBGYWlsZWQ6IC0xMTBgLgoKQmVj
YXVzZSB0aGUgaUdQVSBkcml2ZXMgdGhlIGludGVybmFsIHBhbmVsLCB0aGUgZGlzcGxheSBk
aWVzIHBlcm1hbmVudGx5IHdoaWxlCnRoZSBDUFUva2VybmVsIGtlZXBzIHJ1bm5pbmcuIFRo
ZSBtYWNoaW5lIGhhcyB0byBiZSBoYXJkLXJlc2V0LgoKIyMgUmVwcm9kdWN0aW9uCgpUd28g
b2NjdXJyZW5jZXMgaW4gfjkgZGF5cywgb24gdGhpcyBleGFjdCBtYWNoaW5lLCBib3RoIGR1
cmluZyBWQS1BUEkgZGVjb2RlOgoKMS4gKioyMDI2LTEyLTA0IDE4OjQ1Kiog4oCUIENlbGx1
bG9pZCAoR1N0cmVhbWVyIFZBLUFQSSksIHByb2Nlc3MgYGNlbGx1bG9pZGAsCiAgIHRocmVh
ZCBgY2VsbHVsb2lkOmNzMGAuIFNhbWUgc2lnbmF0dXJlOyBzeXN0ZW0gdW51c2FibGUgfjEg
bWluIGxhdGVyLgoyLiAqKjIwMjYtMTItMTMgMTU6NDcqKiDigJQgT3BlbkNvZGUgZGVza3Rv
cCAoRWxlY3Ryb24vQ2hyb21pdW0gVkEtQVBJKSwKICAgcHJvY2VzcyBgYWkub3BlbmNvZGVg
LCB0aHJlYWQgYGFpLm9wZW5jb2Q6Y3MwYC4gU2FtZSBzaWduYXR1cmUuIFRoZSBrZXJuZWwK
ICAga2VwdCBydW5uaW5nOiBhbiBPbGxhbWEgc2VydmljZSBjb250aW51ZWQgYW5zd2VyaW5n
IHJlcXVlc3RzIHVudGlsIDE1OjQ5OjI5LAogICB3aGlsZSB0aGUgZGlzcGxheSB3YXMgYWxy
ZWFkeSBkZWFkLiBIYXJkIHJlc2V0IGF0IH4xNTo1MC4KCk5vdCB0aWVkIHRvIGEgc3BlY2lm
aWMgY29kZWMgb3Igc2l0ZS4gTm8gc3VzcGVuZC9yZXN1bWUgaW52b2x2ZWQuIE5vIE9PTToK
fjMuMSBHQiBvZiAxNS4yIEdCIFJBTSBhdmFpbGFibGUsIHN3YXAgfjYwJSBmcmVlLCBgZWFy
bHlvb21gIG5ldmVyIGZpcmVkLgpUd28gb3RoZXIgYm9vdHMgaW4gdGhlIHNhbWUgcGVyaW9k
IGhhZCBubyBWQ04gdGltZW91dHMsIHNvIGl0IGlzIGludGVybWl0dGVudC4KCiMjIExvZyDi
gJQgMjAyNi0xMi0xMyAoYm9vdCAtMSkKCmBgYAphbWRncHUgMDAwMDowNjowMC4wOiByaW5n
IHZjbl91bmlmaWVkXzAgdGltZW91dCwgc2lnbmFsZWQgc2VxPTQ3OTQ1LCBlbWl0dGVkIHNl
cT00Nzk0NwphbWRncHUgMDAwMDowNjowMC4wOiAgUHJvY2VzcyBhaS5vcGVuY29kZSBwaWQg
MTcwNTMgdGhyZWFkIGFpLm9wZW5jb2Q6Y3MwIHBpZCAxNzM2MgphbWRncHUgMDAwMDowNjow
MC4wOiBTdGFydGluZyB2Y25fdW5pZmllZF8wIHJpbmcgcmVzZXQKYW1kZ3B1IDAwMDA6MDY6
MDAuMDogUmVnaXN0ZXIoMCkgW3JlZ1VWRF9QT1dFUl9TVEFUVVNdIGZhaWxlZCB0byByZWFj
aCB2YWx1ZSAweDAwMDAwMDAxICE9IDB4MDAwMDAwMDJuCmFtZGdwdSAwMDAwOjA2OjAwLjA6
IFJlZ2lzdGVyKDApIFtyZWdVVkRfUkJfUlBUUl0gZmFpbGVkIHRvIHJlYWNoIHZhbHVlIDB4
MDAwMDAxNDAgIT0gMHgwMDAwMDBjMG4KYW1kZ3B1IDAwMDA6MDY6MDAuMDogUmVnaXN0ZXIo
MCkgW3JlZ1VWRF9QT1dFUl9TVEFUVVNdIGZhaWxlZCB0byByZWFjaCB2YWx1ZSAweDAwMDAw
MDAxICE9IDB4MDAwMDAwMDJuCmFtZGdwdSAwMDAwOjA2OjAwLjA6IFJpbmcgdmNuX3VuaWZp
ZWRfMCByZXNldCBmYWlsZWQKYW1kZ3B1IDAwMDA6MDY6MDAuMDogR1BVIHJlc2V0IGJlZ2lu
IS4gU291cmNlOiAgMQphbWRncHUgMDAwMDowNjowMC4wOiBSZWdpc3RlcigwKSBbcmVnVVZE
X1BPV0VSX1NUQVRVU10gZmFpbGVkIHRvIHJlYWNoIHZhbHVlIDB4MDAwMDAwMDEgIT0gMHgw
MDAwMDAwMm4KYW1kZ3B1IDAwMDA6MDY6MDAuMDogUmVnaXN0ZXIoMCkgW3JlZ1VWRF9SQl9S
UFRSXSBmYWlsZWQgdG8gcmVhY2ggdmFsdWUgMHgwMDAwMDA0MCAhPSAweDAwMDAwMDAwbgph
bWRncHUgMDAwMDowNjowMC4wOiBSZWdpc3RlcigwKSBbcmVnVVZEX1BPV0VSX1NUQVRVU10g
ZmFpbGVkIHRvIHJlYWNoIHZhbHVlIDB4MDAwMDAwMDEgIT0gMHgwMDAwMDAwMm4KYW1kZ3B1
IDAwMDA6MDY6MDAuMDogTU9ERTIgcmVzZXQKYW1kZ3B1IDAwMDA6MDY6MDAuMDogR1BVIHJl
c2V0IHN1Y2NlZWRlZCwgdHJ5aW5nIHRvIHJlc3VtZQphbWRncHUgMDAwMDowNjowMC4wOiBb
ZHJtXSBQQ0lFIEdBUlQgb2YgNTEyTSBlbmFibGVkICh0YWJsZSBhdCAweDAwMDAwMDgwMUZE
MDAwMDApLgphbWRncHUgMDAwMDowNjowMC4wOiBTTVUgaXMgcmVzdW1pbmcuLi4KYW1kZ3B1
IDAwMDA6MDY6MDAuMDogU01VIGlzIHJlc3VtZWQgc3VjY2Vzc2Z1bGx5IQphbWRncHUgMDAw
MDowNjowMC4wOiBbZHJtOmFtZGdwdV9yaW5nX3Rlc3RfaGVscGVyIFthbWRncHVdXSAqRVJS
T1IqIHJpbmcgdmNuX3VuaWZpZWRfMCB0ZXN0IGZhaWxlZCAoLTExMCkKYW1kZ3B1IDAwMDA6
MDY6MDAuMDogcmVzdW1lIG9mIElQIGJsb2NrIDx2Y25fdjRfMD4gZmFpbGVkIC0xMTAKYW1k
Z3B1IDAwMDA6MDY6MDAuMDogR1BVIHJlc2V0IGVuZCB3aXRoIHJldCA9IC0xMTAKYW1kZ3B1
IDAwMDA6MDY6MDAuMDogR1BVIFJlY292ZXJ5IEZhaWxlZDogLTExMApgYGAKCkZvbGxvd2Vk
IGJ5IGEgc2Vjb25kIHRpbWVvdXQgb24gdGhlIHNhbWUgYm9vdDoKCmBgYAphbWRncHUgMDAw
MDowNjowMC4wOiByaW5nIHZjbl91bmlmaWVkXzAgdGltZW91dCwgc2lnbmFsZWQgc2VxPTQ3
OTQ3LCBlbWl0dGVkIHNlcT00Nzk0NwphbWRncHUgMDAwMDowNjowMC4wOiAgUHJvY2VzcyBh
aS5vcGVuY29kZSBwaWQgMTcwNTMgdGhyZWFkIGFpLm9wZW5jb2Q6Y3MwIHBpZCAxNzM2Mgph
bWRncHUgMDAwMDowNjowMC4wOiBSaW5nIHZjbl91bmlmaWVkXzAgcmVzZXQgZmFpbGVkCmFt
ZGdwdSAwMDAwOjA2OjAwLjA6IEdQVSByZXNldCBiZWdpbiEuIFNvdXJjZTogIDEKYGBgCgoj
IyBSZWdpc3RlciBtaXNzIGNvdW50cyAoYm9vdCAtMSkKCk1hdGNoZXMgdGhlIGNvdW50cyBp
biB0aGUgZXhpc3RpbmcgcmVwb3J0IGV4YWN0bHk6CgpgYGAKOHggcmVnVVZEX1BPV0VSX1NU
QVRVUyBleHBlY3RlZCAweDAwMDAwMDAxIHJlYWQgMHgwMDAwMDAwMgo0eCByZWdVVkRfUkJf
UlBUUiAgICAgZXhwZWN0ZWQgMHgwMDAwMDA0MCByZWFkIDB4MDAwMDAwMDAKMXggcmVnVVZE
X1JCX1JQVFIgICAgIGV4cGVjdGVkIDB4MDAwMDAxNDAgcmVhZCAweDAwMDAwMGMwCmBgYAoK
IyMgTG9nIOKAlCAyMDI2LTEyLTA0IChib290IC02LCBDZWxsdWxvaWQpCgpgYGAKYW1kZ3B1
IDAwMDA6MDY6MDAuMDogcmluZyB2Y25fdW5pZmllZF8wIHRpbWVvdXQsIHNpZ25hbGVkIHNl
cT05NzQzLCBlbWl0dGVkIHNlcT05NzQ1CmFtZGdwdSAwMDAwOjA2OjAwLjA6ICBQcm9jZXNz
IGNlbGx1bG9pZCBwaWQgMjM2OTAwIHRocmVhZCBjZWxsdWxvaWQ6Y3MwIHBpZCAyMzY5MzMK
YW1kZ3B1IDAwMDA6MDY6MDAuMDogU3RhcnRpbmcgdmNuX3VuaWZpZWRfMCByaW5nIHJlc2V0
CmFtZGdwdSAwMDAwOjA2OjAwLjA6IFJlZ2lzdGVyKDApIFtyZWdVVkRfUE9XRVJfU1RBVFVT
XSBmYWlsZWQgdG8gcmVhY2ggdmFsdWUgMHgwMDAwMDAwMSAhPSAweDAwMDAwMDAybgphbWRn
cHUgMDAwMDowNjowMC4wOiBSZWdpc3RlcigwKSBbcmVnVVZEX1JCX1JQVFJdIGZhaWxlZCB0
byByZWFjaCB2YWx1ZSAweDAwMDAwMzAwICE9IDB4MDAwMDAyODBuCmFtZGdwdSAwMDAwOjA2
OjAwLjA6IFJlZ2lzdGVyKDApIFtyZWdVVkRfUE9XRVJfU1RBVFVTXSBmYWlsZWQgdG8gcmVh
Y2ggdmFsdWUgMHgwMDAwMDAwMSAhPSAweDAwMDAwMDAybgphbWRncHUgMDAwMDowNjowMC4w
OiBSaW5nIHZjbl91bmlmaWVkXzAgcmVzZXQgZmFpbGVkCmFtZGdwdSAwMDAwOjA2OjAwLjA6
IEdQVSByZXNldCBiZWdpbiEuIFNvdXJjZTogIDEKYW1kZ3B1IDAwMDA6MDY6MDAuMDogTU9E
RTIgcmVzZXQKYW1kZ3B1IDAwMDA6MDY6MDAuMDogR1BVIHJlc2V0IHN1Y2NlZWRlZCwgdHJ5
aW5nIHRvIHJlc3VtZQphbWRncHUgMDAwMDowNjowMC4wOiBTTVUgaXMgcmVzdW1pbmcuLi4K
YW1kZ3B1IDAwMDA6MDY6MDAuMDogU01VIGlzIHJlc3VtZWQgc3VjY2Vzc2Z1bGx5IQphbWRn
cHUgMDAwMDowNjowMC4wOiBbZHJtOmFtZGdwdV9yaW5nX3Rlc3RfaGVscGVyIFthbWRncHVd
XSAqRVJST1IqIHJpbmcgdmNuX3VuaWZpZWRfMCB0ZXN0IGZhaWxlZCAoLTExMCkKYW1kZ3B1
IDAwMDA6MDY6MDAuMDogcmVzdW1lIG9mIElQIGJsb2NrIDx2Y25fdjRfMD4gZmFpbGVkIC0x
MTAKYW1kZ3B1IDAwMDA6MDY6MDAuMDogR1BVIHJlc2V0IGVuZCB3aXRoIHJldCA9IC0xMTAK
YW1kZ3B1IDAwMDA6MDY6MDAuMDogR1BVIFJlY292ZXJ5IEZhaWxlZDogLTExMApgYGAKCiMj
IFdvcmthcm91bmQgaW4gdXNlCgpEaXNhYmxpbmcgVkEtQVBJIGhhcmR3YXJlIHZpZGVvIGRl
Y29kaW5nIGluIHVzZXJzcGFjZSBwcmV2ZW50cyB0aGUgdHJpZ2dlcgooRmlyZWZveDogYG1l
ZGlhLmZmbXBlZy52YWFwaS5lbmFibGVkPWZhbHNlYDsgQ2VsbHVsb2lkL21wdjogYGh3ZGVj
PW5vYDsKQ2hyb21pdW0vRWxlY3Ryb246IGAtLWRpc2FibGUtZmVhdHVyZXM9VmFhcGlWaWRl
b0RlY29kZXIsVmFhcGlWaWRlb0RlY29kZUxpbnV4R0xgKS4KVGhpcyBhdm9pZHMgdGhlIGJ1
ZyBidXQgaXMgbm90IGEgZml4IOKAlCB0aGUgZHJpdmVyIHNob3VsZCBlaXRoZXIgcmVjb3Zl
ciB0aGUKcG93ZXItZ2F0ZWQgVkNOIGJsb2NrIG9yIGF0IGxlYXN0IG5vdCB0YWtlIGRvd24g
dGhlIGRpc3BsYXkuCgojIyBDb25maWd1cmF0aW9uIG5vdGUKCktlcm5lbCBjb21tYW5kIGxp
bmUgY29udGFpbnMgYSBub24tZGVmYXVsdCBgcGNpZV9hc3BtPWZvcmNlYAooYHF1aWV0IHNw
bGFzaCBwY2llX2FzcG09Zm9yY2UgbnZpZGlhLWRybS5tb2Rlc2V0PTFgKS4gTWVudGlvbmlu
ZyBpdCBmb3IKY29tcGxldGVuZXNzOyBpdCBpcyBwbGFubmVkIHRvIGJlIHJlbW92ZWQgYW5k
IHJldGVzdGVkLiBObyBzdXNwZW5kL3Jlc3VtZSB3YXMKaW52b2x2ZWQgaW4gZWl0aGVyIG9j
Y3VycmVuY2UuCgojIyBTaWRlIG9ic2VydmF0aW9uIChwb3NzaWJseSByZWxhdGVkKQoKVGhl
IHNhbWUgbWFjaGluZSBsb2dzIGRpc3BsYXktY29yZSByZWdpc3RlciB3YWl0IHRpbWVvdXRz
IGF0IGV2ZXJ5IGJvb3Q6CgpgYGAKYW1kZ3B1IDAwMDA6MDY6MDAuMDogW2RybV0gUkVHX1dB
SVQgdGltZW91dCAxdXMgKiAxMDAgdHJpZXMgLSBkY24zMV9wcm9ncmFtX2NvbXBidWZfc2l6
ZSBsaW5lOjE0MQphbWRncHUgMDAwMDowNjowMC4wOiBbZHJtXSBSRUdfV0FJVCB0aW1lb3V0
IDF1cyAqIDEwMCB0cmllcyAtIGRjbjMxX3Byb2dyYW1fY29tcGJ1Zl9zaXplIGxpbmU6MTQy
CmBgYAo=

--------------7XRmT4T1ktKVJIVBGEH5lFKF--
