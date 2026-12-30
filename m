Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74697606A31F
	for <amd-gfx@archiver.kernel.org>; Sat,  2 Jan 2027 10:51:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=SgfUfMG8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 49F6510EC69;
	Sat,  2 Jan 2027 10:51:48 +0000 (UTC)
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com
 [209.85.128.51])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C962410E00F
 for <amd-gfx@lists.freedesktop.org>; Wed, 30 Dec 2026 12:47:44 +0000 (UTC)
Received: by mail-wm1-f51.google.com with SMTP id
 5b1f17b1804b1-4a1fbd52ab6so48598275e9.0
 for <amd-gfx@lists.freedesktop.org>; Wed, 30 Dec 2026 04:47:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=pereq.eu; s=google; t=1798634863; x=1799239663; darn=lists.freedesktop.org; 
 h=content-disposition:content-type:mime-version:message-id:subject:cc
 :to:from:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=REN81MQJcxsImaKbRUDuL2S3Fse+n8FsTY7gTUasZNw=;
 b=SgfUfMG817clc4EJVfGVlBqV6e5x2ziIOwKXQjQ4RtGofTyTPvUHhTvigezA+NfH/T
 +IT+Vjw8r5F+lyADRWVy6/MB1ITpYoKCm4H1X9igvt32KnAKmFJQLqbATxDWpJsOatlf
 2VjVIip2Zn/DSkA9Gzo/325SYBzU8XDff245ycL76BN59xOW/5AduG4TFATgSxmZYmgh
 rHjNHfUTWckKqayn/GSiNE3gFZEihOlsHvXIlOfBRMK85CxDxqKC8hMGUWJbzn1uYrXw
 bGR5wNELok54FDlRxVEWW8xMdW2kRSKpVCy99vgS5eZT5sT1QJz/8+xFdhg4HnlsYNwl
 YvkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798634863; x=1799239663;
 h=content-disposition:content-type:mime-version:message-id:subject:cc
 :to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=REN81MQJcxsImaKbRUDuL2S3Fse+n8FsTY7gTUasZNw=;
 b=jMe8sgEwphGS0jNEYOkt3kdrumE3ajPXrRRY31GhH/tZcUuceEI+/NhSo7NHKCS/pA
 aUM3fZwP5dxnIdSM0A/6aTKLMp5bxbIPhi1yiwH6o0gD2GkgfTMMrNtZs6lqnKlfnnC2
 dHWgaSZNTSQ/AeoBF+tmcjJ6zt1UPQ/gbtFaJ9T0eLv5735rbTWl8Flm+k74i8WZzAU7
 3W36xph7n5uBeG97HIbtfWa1dswm6UigLPOZ/2iQTy2IZLq6+If9fXkEB+XEJD2vINcT
 cNNcyBqE0CXHaB1o3GFImU4D1qxccfX6pPLMuap4EXhvZSDlOQZ3QbDc41tsVY0lW5G9
 vRiA==
X-Forwarded-Encrypted: i=1;
 AL+hErE7U8CT5DZVRNowKrTSMs3c3wDugvLAQywpL2Fv2EHMEyXLwgw2KKXoIXyBsSdRtzvokE2V6VOd@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFmYPtkEi03Vcc3C6M4OuWbTbV37deR97OteIHenmsD/QVubher
 ckVpd+yEuXKSpdx1PqsbDmCUEa2PZyNR/fBcIPH3CUU+7Ed26PDRofhZZHDCJwctHdo=
X-Gm-Gg: AZFdTZf7gptcUZw5QbkoXrC6TGttAMzDxmOf2UCQj2nFt2ye/dZUtWWPO5os6ElSIVV
 y3hy1BOocZHGBIU8jaFmUw7uhguYOVEsyBlXlhC33qj0MqnoYx4JzhgTj7jq9SsvC6IBd3yfDuc
 cSGwujWz5ir6/eou+PTpN+M777RTx1rs2c2fm0zHuoIVAyIdAgoUqH4fBDU+pB25Rst9TU7HrBz
 IczXE8aZ4GSa+gIp4rs+ZO4CyLpkoW6GrXpKU3O3qnWT8uF/yvmoNHmMEABwYe0jOmqze1Z+d9H
 xe7PsHUCAEB/9LqzwQ3FWySXV78OIjNjuQUJBFN3CPORpa/36p+IaPe/645RfxWl9QJ4dkD/pGt
 +bnHxRQ/EQYQW0E2bHmgBJTCZUt/QXmh25XVNedTz2DVyBs4IqiMwCZsyegUZoteuFyg/+LhPgz
 qLIlTeQjHtEFw8XUtPWbhQixSrLh5DQDI705UXsbXJyazalTK59s1K3aPhVmAN4qZ9xaMJ6f22B
 ntFMRlYbul0tiv+gAXx1lY3rjwaHdLhlN0NnAcBGAporB8oC0laJGrkmDCMeqLD9s246RNZTtcL
 KVb8tBOGm3ky1QPFKvubFwH/GEGTOuSSu+103Z1x
X-Received: by 2002:a05:600c:628f:b0:4a1:6992:f861 with SMTP id
 5b1f17b1804b1-4bdcf85c8e6mr447935525e9.1.1798634863034; 
 Wed, 30 Dec 2026 04:47:43 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f134463fdesm47930569f8f.18.2026.12.30.04.47.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 04:47:42 -0800 (PST)
Date: Wed, 30 Dec 2026 15:47:39 +0300
From: Dan Carpenter <dan@pereq.eu>
To: Tony Cheng <Tony.Cheng@amd.com>
Cc: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Rodrigo Siqueira <siqueira@igalia.com>,
 Alex Deucher <alexander.deucher@amd.com>,
 Christian =?iso-8859-1?Q?K=F6nig?= <christian.koenig@amd.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Tom Chung <chiahsuan.chung@amd.com>,
 Gaghik Khachatrian <gaghik.khachatrian@amd.com>,
 George Zhang <george.zhang@amd.com>, Jun Lei <jun.lei@amd.com>,
 Bhuvanachandra Pinninti <bpinnint@amd.com>,
 Alex Hung <alex.hung@amd.com>, amd-gfx@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org, Austin Zheng <austin.zheng@amd.com>,
 Dillon Varone <dillon.varone@amd.com>,
 Nicholas Kazlauskas <nicholas.kazlauskas@amd.com>,
 Chuanyu Tseng <chuanyu.tseng@amd.com>
Subject: [PATCH] drm/amd/display: move enc->inst assignment after the NULL
 check
Message-ID: <azT9a8j7bWBzD3XM@stanley.mountain>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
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
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The "enc->inst = 0;" assignment dereferences "enc" before the check
for NULL.  The only caller passes a valid pointer, so this doesn't
cause a crash, but it's still backwards.  Move the assignment after the
checks.

Fixes: af5b78daa5ae ("drm/amd/display: Add inst field to encoder structs")
Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
 .../gpu/drm/amd/display/dc/dio/virtual/virtual_stream_encoder.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/display/dc/dio/virtual/virtual_stream_encoder.c b/drivers/gpu/drm/amd/display/dc/dio/virtual/virtual_stream_encoder.c
index f6b1e2a42baac..598d7517d05fe 100644
--- a/drivers/gpu/drm/amd/display/dc/dio/virtual/virtual_stream_encoder.c
+++ b/drivers/gpu/drm/amd/display/dc/dio/virtual/virtual_stream_encoder.c
@@ -190,12 +190,12 @@ bool virtual_stream_encoder_construct(
 	struct dc_context *ctx,
 	struct dc_bios *bp)
 {
-	enc->inst = 0;
 	if (!enc)
 		return false;
 	if (!bp)
 		return false;
 
+	enc->inst = 0;
 	enc->funcs = &virtual_str_enc_funcs;
 	enc->ctx = ctx;
 	enc->id = ENGINE_ID_VIRTUAL;
-- 
2.55.0

