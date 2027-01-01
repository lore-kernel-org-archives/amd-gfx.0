Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DFDE606A683
	for <amd-gfx@archiver.kernel.org>; Sat,  2 Jan 2027 10:51:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=INQ5HfaY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 35F8E10EC49;
	Sat,  2 Jan 2027 10:51:38 +0000 (UTC)
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com
 [209.85.221.54])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D9A7710F55D
 for <amd-gfx@lists.freedesktop.org>; Fri,  1 Jan 2027 00:21:23 +0000 (UTC)
Received: by mail-wr1-f54.google.com with SMTP id
 ffacd0b85a97d-4efc9afdbe8so5008884f8f.1
 for <amd-gfx@lists.freedesktop.org>; Thu, 31 Dec 2026 16:21:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798762882; x=1799367682; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=JV29fnO0Lg990ytLPFJGSziGbvRzE4DmGHd0p34tDjk=;
 b=INQ5HfaYlqAX+P5mXHR7ZaMwj28IIkNEkcqHY3kpJummj4GcUyD9ZubANctvfVTH+k
 v/jrQpfHT5KE1PJiCu8sR7OJWzflis40zI/CNo+/oLap7pGuNn/AA75zZvHx/GMs0Xqf
 JlvW8rF4/pChCPvu5poPHWD1tnZVcLGqioqHi60tbjwgT8yXbi/v7KfdKgc7t8nK/zjj
 u4b2AscQ6OMow4FKzvvj2aA9BOlr7MWZ1Z0+ybrd55w7jtjA05kEQPNY5/cRj2RBOvzO
 HQaKvtB4ue95Qg7Zpwqbpx+VMhgZQE+6nGCBwfv9xV/dfmXbvHZXJhDIMAenEOpjOmzo
 /JLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798762882; x=1799367682;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=JV29fnO0Lg990ytLPFJGSziGbvRzE4DmGHd0p34tDjk=;
 b=oYu5LFNj4nitrZ/wlEsrOz0qfOSR//xxYxEQOcOIAO08hXsh6gIoU7TzaCBxi+nprP
 7gAjo8zNUced4g5mutqqo7B+oUYdLlY1XiFpv46Qtg4xo8/3ovonNejYlJkCuklFRssB
 xQT8vkAkEHSAp39tdJXj2WQMEjuBbxeT27xlY16k6e8K0tmoT+KHGEjmdRY0UTPVfDYS
 jSCjiG/adjOWKZqdGtNI1DXWQYVCu1FguN3p5amvik7gM+IuGk+XBxvhft6Bvw8xEPli
 Ra82ddPG8kP3eQT4+zv5cO0OvPmMmBkRwO3JlMVGieqJWZXxpzCYzgUBynuZR6rgEMix
 kGsg==
X-Forwarded-Encrypted: i=1;
 AL+hErGPpHqUXyufvBTbi1BY/YU05CE/VlgbAJYr7fMD7sd2ABcLwx6xZ7znbwDg+oN6Etj7eEFgicwQ@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGliGnNAlwRlU8QdzoIMMsHWdU7Dl+pVbKaPmOdmzYLW9BZBuaX
 4lIVWnxqrsIWGeEbsHeGsm1duN/dPOG4ERYrrzfg6AHr7tTY3PkZcXLT
X-Gm-Gg: AZFdTZe4QzWesq4mmMNONKcL3BRN47HpHfIQYVmHuKwPqE9VFn2EdcSXx+QvXaWyMbo
 WYG6nu9donnCympSud7diNq0cUTwh1i6pJOlpV77rJs8cPPlny/jilEhung1I/Wvq2Vo1r+x3uE
 2FdTS329uxyekMIwTL7tZCiBMEZms1yUMO87y3Y9Esp5JeEVVgQqYL4ALp5nHVgXidsDChvTwsE
 4E/dHyZDKqma6BSnyg6n6TAhqx3Z1jZ7brUPkiKsBnDmO2f27y8TVTjrudmO5+X8uq6zOooma95
 qLVUk5CjS1kpTA90IdUcAx+Wk4pAwmXGh7xAKqGGG5xbiAiMC0Kn3KclKhXE+q3ZKYaTNXrdIgZ
 61Ajj9B9GSJtyphbZpRkTYhmd1y2xvEfSVbBfW1hN1qazgyKZg7PdR97hbgH6dPL0gpvxSVSuDF
 JTfgd1fbFsvg5stv0G3GA/Mr0/EMNLYv7lXImcMH7gKdZL1+GDc1h8jZb9ACq5ENT3g5AnB4IAk
 70RTdQPInSesS5SFg3jijV4NyBDID5wZVxf6KIteLbQZ3XfjaF/AEObSSSjFfkeF+vpotTevr2e
 p/RZE3NRiJoUw0HGaB/LmXIF7NAoPD9lkm81k9SsR+MrQiHMU/fT0y6kOeE+HuUQfr3l3tCynUm
 WQpY=
X-Received: by 2002:a05:6000:4515:b0:4f1:71dc:aca2 with SMTP id
 ffacd0b85a97d-4f171dcadcdmr11355389f8f.44.1798762882161; 
 Thu, 31 Dec 2026 16:21:22 -0800 (PST)
Received: from [192.168.0.13] ([24.133.120.15])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ef86d7efacsm72849226f8f.38.2026.12.31.16.21.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 31 Dec 2026 16:21:21 -0800 (PST)
From: =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
Date: Fri, 01 Jan 2027 03:21:13 +0300
Subject: [PATCH 2/2] drm/radeon: Check that async DMA packets fit in the IB
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20270101-radeon-reloc-idx-v1-2-2ccc54b3363c@gmail.com>
References: <20270101-radeon-reloc-idx-v1-0-2ccc54b3363c@gmail.com>
In-Reply-To: <20270101-radeon-reloc-idx-v1-0-2ccc54b3363c@gmail.com>
To: Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
Cc: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
 =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798762878; l=10562;
 i=sariorkunemin@gmail.com; s=20261103; h=from:subject:message-id;
 bh=Y9JYHVcEB60Ly4UJSaEGx0y0FAOpNn7sNTCTNP6m6BI=;
 b=q+lPiK/y83hj/CN46FjPtQBOTG6HhKzkY0+yFTEVYcvxYS5cmfLY57KhpXhUEFeG4j6PumaH8
 93RZ7m+a51kD0d+lB5WYuaaKEmaL/tU1JkHfezakUbdAZNq2Ic9Si5G
X-Developer-Key: i=sariorkunemin@gmail.com; a=ed25519;
 pk=MJ3Y3somkGDQVAXOSR189QAqWOcfzYCRkL1cSQgJXnE=
X-Mailman-Approved-At: Sat, 02 Jan 2027 10:51:37 +0000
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

r600_dma_cs_parse() and evergreen_dma_cs_parse() only check that the
packet header is within the IB. They then read and patch the dwords at
fixed offsets after the header, up to idx + 6 on r6xx/r7xx and idx + 9
on evergreen/cayman, without checking that those are part of the IB as
well, and several of the patches happen before the buffer size checks
that can reject the packet.

So an IB that ends with, for example, a DMA_PACKET_WRITE or a tiled
DMA_PACKET_COPY header makes the parser read past the IB and add
relocation offsets to the dwords that follow it. p->ib.ptr comes from
the shared IB pool, so these are the first dwords of whatever IB was
allocated after it, possibly another client's IB that was already
checked, or the guard page at the end of the pool. Any user with access
to the render node can do this on the DMA rings of these chips.

Check that the whole packet, with the size the parsers already use to
advance to the next packet, fits in the IB before touching it.

An IB that ends in an incomplete packet used to pass when only the
header was inspected; it is now rejected. Mesa's r600 driver emits
complete DMA packets and pads DMA IBs with NOPs, so it isn't affected.

Fixes: cf4ccd016bae ("drm/radeon/kms: add 6xx/7xx CS parser for async DMA (v2)")
Fixes: d2ead3eaf8a4 ("drm/radeon/kms: add evergreen/cayman CS parser for async DMA (v2)")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Orkun Emin Sarı <sariorkunemin@gmail.com>
---
 drivers/gpu/drm/radeon/evergreen_cs.c | 28 ++++++++++++++++++++++++++++
 drivers/gpu/drm/radeon/r600.h         |  1 +
 drivers/gpu/drm/radeon/r600_cs.c      | 31 +++++++++++++++++++++++++++++++
 3 files changed, 60 insertions(+)

diff --git a/drivers/gpu/drm/radeon/evergreen_cs.c b/drivers/gpu/drm/radeon/evergreen_cs.c
index 9196f85db9..17ec5f49da 100644
--- a/drivers/gpu/drm/radeon/evergreen_cs.c
+++ b/drivers/gpu/drm/radeon/evergreen_cs.c
@@ -2919,6 +2919,8 @@ int evergreen_dma_cs_parse(struct radeon_cs_parser *p)
 			switch (sub_cmd) {
 			/* tiled */
 			case 8:
+				if (!r600_dma_cs_packet_fits(p, idx, count + 7))
+					return -EINVAL;
 				dst_offset = radeon_get_ib_value(p, idx+1);
 				dst_offset <<= 8;
 
@@ -2927,6 +2929,8 @@ int evergreen_dma_cs_parse(struct radeon_cs_parser *p)
 				break;
 			/* linear */
 			case 0:
+				if (!r600_dma_cs_packet_fits(p, idx, count + 3))
+					return -EINVAL;
 				dst_offset = radeon_get_ib_value(p, idx+1);
 				dst_offset |= ((u64)(radeon_get_ib_value(p, idx+2) & 0xff)) << 32;
 
@@ -2958,6 +2962,8 @@ int evergreen_dma_cs_parse(struct radeon_cs_parser *p)
 			switch (sub_cmd) {
 			/* Copy L2L, DW aligned */
 			case 0x00:
+				if (!r600_dma_cs_packet_fits(p, idx, 5))
+					return -EINVAL;
 				/* L2L, dw */
 				src_offset = radeon_get_ib_value(p, idx+2);
 				src_offset |= ((u64)(radeon_get_ib_value(p, idx+4) & 0xff)) << 32;
@@ -2981,6 +2987,8 @@ int evergreen_dma_cs_parse(struct radeon_cs_parser *p)
 				break;
 			/* Copy L2T/T2L */
 			case 0x08:
+				if (!r600_dma_cs_packet_fits(p, idx, 9))
+					return -EINVAL;
 				/* detile bit */
 				if (radeon_get_ib_value(p, idx + 2) & (1 << 31)) {
 					/* tiled src, linear dst */
@@ -3017,6 +3025,8 @@ int evergreen_dma_cs_parse(struct radeon_cs_parser *p)
 				break;
 			/* Copy L2L, byte aligned */
 			case 0x40:
+				if (!r600_dma_cs_packet_fits(p, idx, 5))
+					return -EINVAL;
 				/* L2L, byte */
 				src_offset = radeon_get_ib_value(p, idx+2);
 				src_offset |= ((u64)(radeon_get_ib_value(p, idx+4) & 0xff)) << 32;
@@ -3040,6 +3050,8 @@ int evergreen_dma_cs_parse(struct radeon_cs_parser *p)
 				break;
 			/* Copy L2L, partial */
 			case 0x41:
+				if (!r600_dma_cs_packet_fits(p, idx, 9))
+					return -EINVAL;
 				/* L2L, partial */
 				if (p->family < CHIP_CAYMAN) {
 					dev_warn_once(p->dev, "L2L Partial is cayman only !\n");
@@ -3054,6 +3066,8 @@ int evergreen_dma_cs_parse(struct radeon_cs_parser *p)
 				break;
 			/* Copy L2L, DW aligned, broadcast */
 			case 0x44:
+				if (!r600_dma_cs_packet_fits(p, idx, 7))
+					return -EINVAL;
 				/* L2L, dw, broadcast */
 				r = r600_dma_cs_next_reloc(p, &dst2_reloc);
 				if (r) {
@@ -3091,6 +3105,8 @@ int evergreen_dma_cs_parse(struct radeon_cs_parser *p)
 				break;
 			/* Copy L2T Frame to Field */
 			case 0x48:
+				if (!r600_dma_cs_packet_fits(p, idx, 10))
+					return -EINVAL;
 				if (radeon_get_ib_value(p, idx + 2) & (1 << 31)) {
 					dev_warn_once(p->dev, "bad L2T, frame to fields DMA_PACKET_COPY\n");
 					return -EINVAL;
@@ -3129,6 +3145,8 @@ int evergreen_dma_cs_parse(struct radeon_cs_parser *p)
 				break;
 			/* Copy L2T/T2L, partial */
 			case 0x49:
+				if (!r600_dma_cs_packet_fits(p, idx, 12))
+					return -EINVAL;
 				/* L2T, T2L partial */
 				if (p->family < CHIP_CAYMAN) {
 					dev_warn_once(p->dev, "L2T, T2L Partial is cayman only !\n");
@@ -3152,6 +3170,8 @@ int evergreen_dma_cs_parse(struct radeon_cs_parser *p)
 				break;
 			/* Copy L2T broadcast */
 			case 0x4b:
+				if (!r600_dma_cs_packet_fits(p, idx, 10))
+					return -EINVAL;
 				/* L2T, broadcast */
 				if (radeon_get_ib_value(p, idx + 2) & (1 << 31)) {
 					dev_warn_once(p->dev, "bad L2T, broadcast DMA_PACKET_COPY\n");
@@ -3191,6 +3211,8 @@ int evergreen_dma_cs_parse(struct radeon_cs_parser *p)
 				break;
 			/* Copy L2T/T2L (tile units) */
 			case 0x4c:
+				if (!r600_dma_cs_packet_fits(p, idx, 9))
+					return -EINVAL;
 				/* L2T, T2L */
 				/* detile bit */
 				if (radeon_get_ib_value(p, idx + 2) & (1 << 31)) {
@@ -3228,6 +3250,8 @@ int evergreen_dma_cs_parse(struct radeon_cs_parser *p)
 				break;
 			/* Copy T2T, partial (tile units) */
 			case 0x4d:
+				if (!r600_dma_cs_packet_fits(p, idx, 13))
+					return -EINVAL;
 				/* T2T partial */
 				if (p->family < CHIP_CAYMAN) {
 					dev_warn_once(p->dev, "L2T, T2L Partial is cayman only !\n");
@@ -3239,6 +3263,8 @@ int evergreen_dma_cs_parse(struct radeon_cs_parser *p)
 				break;
 			/* Copy L2T broadcast (tile units) */
 			case 0x4f:
+				if (!r600_dma_cs_packet_fits(p, idx, 10))
+					return -EINVAL;
 				/* L2T, broadcast */
 				if (radeon_get_ib_value(p, idx + 2) & (1 << 31)) {
 					dev_warn_once(p->dev, "bad L2T, broadcast DMA_PACKET_COPY\n");
@@ -3287,6 +3313,8 @@ int evergreen_dma_cs_parse(struct radeon_cs_parser *p)
 				dev_warn_once(p->dev, "bad DMA_PACKET_CONSTANT_FILL\n");
 				return -EINVAL;
 			}
+			if (!r600_dma_cs_packet_fits(p, idx, 4))
+				return -EINVAL;
 			dst_offset = radeon_get_ib_value(p, idx+1);
 			dst_offset |= ((u64)(radeon_get_ib_value(p, idx+3) & 0x00ff0000)) << 16;
 			if ((dst_offset + (count * 4)) > radeon_bo_size(dst_reloc->robj)) {
diff --git a/drivers/gpu/drm/radeon/r600.h b/drivers/gpu/drm/radeon/r600.h
index c3e7ef4e0e..db7e2278e9 100644
--- a/drivers/gpu/drm/radeon/r600.h
+++ b/drivers/gpu/drm/radeon/r600.h
@@ -54,5 +54,6 @@ void r600_hdmi_enable(struct drm_encoder *encoder, bool enable);
 
 int r600_dma_cs_next_reloc(struct radeon_cs_parser *p,
 			   struct radeon_bo_list **cs_reloc);
+bool r600_dma_cs_packet_fits(struct radeon_cs_parser *p, u32 idx, u32 ndw);
 
 #endif				/* __R600_H__ */
diff --git a/drivers/gpu/drm/radeon/r600_cs.c b/drivers/gpu/drm/radeon/r600_cs.c
index 17b2ff2387..60e1026b75 100644
--- a/drivers/gpu/drm/radeon/r600_cs.c
+++ b/drivers/gpu/drm/radeon/r600_cs.c
@@ -2373,6 +2373,25 @@ int r600_dma_cs_next_reloc(struct radeon_cs_parser *p,
 #define GET_DMA_COUNT(h) ((h) & 0x0000ffff)
 #define GET_DMA_T(h) (((h) & 0x00800000) >> 23)
 
+/**
+ * r600_dma_cs_packet_fits() - check that a DMA packet is within the IB
+ * @p:		parser structure holding parsing context.
+ * @idx:	index of the packet header.
+ * @ndw:	size of the packet in dwords.
+ *
+ * The DMA parsers read and patch dwords at fixed offsets from the packet
+ * header, so make sure the whole packet is part of the IB first.
+ **/
+bool r600_dma_cs_packet_fits(struct radeon_cs_parser *p, u32 idx, u32 ndw)
+{
+	if ((u64)idx + ndw <= p->chunk_ib->length_dw)
+		return true;
+
+	dev_warn_once(p->dev, "DMA packet at %d past CS end %d !\n",
+		      idx, p->chunk_ib->length_dw);
+	return false;
+}
+
 /**
  * r600_dma_cs_parse() - parse the DMA IB
  * @p:		parser structure holding parsing context.
@@ -2412,12 +2431,16 @@ int r600_dma_cs_parse(struct radeon_cs_parser *p)
 				return -EINVAL;
 			}
 			if (tiled) {
+				if (!r600_dma_cs_packet_fits(p, idx, count + 5))
+					return -EINVAL;
 				dst_offset = radeon_get_ib_value(p, idx+1);
 				dst_offset <<= 8;
 
 				ib[idx+1] += (u32)(dst_reloc->gpu_offset >> 8);
 				p->idx += count + 5;
 			} else {
+				if (!r600_dma_cs_packet_fits(p, idx, count + 3))
+					return -EINVAL;
 				dst_offset = radeon_get_ib_value(p, idx+1);
 				dst_offset |= ((u64)(radeon_get_ib_value(p, idx+2) & 0xff)) << 32;
 
@@ -2443,6 +2466,8 @@ int r600_dma_cs_parse(struct radeon_cs_parser *p)
 				return -EINVAL;
 			}
 			if (tiled) {
+				if (!r600_dma_cs_packet_fits(p, idx, 7))
+					return -EINVAL;
 				idx_value = radeon_get_ib_value(p, idx + 2);
 				/* detile bit */
 				if (idx_value & (1 << 31)) {
@@ -2469,6 +2494,8 @@ int r600_dma_cs_parse(struct radeon_cs_parser *p)
 				p->idx += 7;
 			} else {
 				if (p->family >= CHIP_RV770) {
+					if (!r600_dma_cs_packet_fits(p, idx, 5))
+						return -EINVAL;
 					src_offset = radeon_get_ib_value(p, idx+2);
 					src_offset |= ((u64)(radeon_get_ib_value(p, idx+4) & 0xff)) << 32;
 					dst_offset = radeon_get_ib_value(p, idx+1);
@@ -2480,6 +2507,8 @@ int r600_dma_cs_parse(struct radeon_cs_parser *p)
 					ib[idx+4] += upper_32_bits(src_reloc->gpu_offset) & 0xff;
 					p->idx += 5;
 				} else {
+					if (!r600_dma_cs_packet_fits(p, idx, 4))
+						return -EINVAL;
 					src_offset = radeon_get_ib_value(p, idx+2);
 					src_offset |= ((u64)(radeon_get_ib_value(p, idx+3) & 0xff)) << 32;
 					dst_offset = radeon_get_ib_value(p, idx+1);
@@ -2513,6 +2542,8 @@ int r600_dma_cs_parse(struct radeon_cs_parser *p)
 				dev_warn_once(p->dev, "bad DMA_PACKET_WRITE\n");
 				return -EINVAL;
 			}
+			if (!r600_dma_cs_packet_fits(p, idx, 4))
+				return -EINVAL;
 			dst_offset = radeon_get_ib_value(p, idx+1);
 			dst_offset |= ((u64)(radeon_get_ib_value(p, idx+3) & 0x00ff0000)) << 16;
 			if ((dst_offset + (count * 4)) > radeon_bo_size(dst_reloc->robj)) {

-- 
2.98.0

