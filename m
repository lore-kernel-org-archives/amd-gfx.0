Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55730606A31F
	for <amd-gfx@archiver.kernel.org>; Sat,  2 Jan 2027 10:51:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=Y9Q+44dL
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 842E610EC39;
	Sat,  2 Jan 2027 10:51:37 +0000 (UTC)
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com
 [209.85.221.45])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AD60310E00F
 for <amd-gfx@lists.freedesktop.org>; Wed, 30 Dec 2026 12:47:09 +0000 (UTC)
Received: by mail-wr1-f45.google.com with SMTP id
 ffacd0b85a97d-4ef905a69b2so4540011f8f.1
 for <amd-gfx@lists.freedesktop.org>; Wed, 30 Dec 2026 04:47:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=pereq.eu; s=google; t=1798634828; x=1799239628; darn=lists.freedesktop.org; 
 h=content-disposition:content-type:mime-version:message-id:subject:cc
 :to:from:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=4GxKQ8TzOT4xLqw7AbBNhTrKZQcQyA3Vhh9F2NoMfvg=;
 b=Y9Q+44dLA8wpoDpmkZWHk8nEOFZh7nP3ouq++UFHswcsrFHPOLqChl1Hx6bIrqkLed
 5bjwhg/tfzNMXTJAIPFY4At2aKR4CHN3jMbHzR1eJbvO+K9CS5ngOlqIuz/BSyI5ARPX
 X26WWAtyF+QbvDCVTUZLBVFpF/RU15h0KLwuHNPZPPKybDsQ/uh60NfaYSw4er2VW4BQ
 NlIMWhfS6/9sjCpBIz9VaYG2ByoA3Z2CY4Ra6YDXI0FSMONsXEOV+u32ctDSCWNNA539
 d9YrqgQwmLzBAJe+JmgZzaNAurTQ34s9fIzDnYVZ77L7Mqkvucz8H7qhRuHKPEo96+Sb
 myNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798634828; x=1799239628;
 h=content-disposition:content-type:mime-version:message-id:subject:cc
 :to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=4GxKQ8TzOT4xLqw7AbBNhTrKZQcQyA3Vhh9F2NoMfvg=;
 b=fK43f9Y1smZD1Z1vUhEBKIJ5QQgpBxrG9NJUC5k/YO9HlhbkLJx+WLZZhTdkwFdO91
 OW6nbKLcwOijAkX0VIxnuAOmhSZjc3yO/0v7EMlQ6ArnBvNGYfD8ete+aNDiqm75zhgF
 xQpntgAyFJdiY9Y8xp4k29Hml9ZsLP8Vy/onyDyQEGKWx4zeOAOzNjQ1nTvS3v3VIApP
 P1+QxC/BW0ZAp7vivUv4ouX0swfbWHV3zNDcfz07iEt+axueapY3XinzG0meOAz021W3
 lrEtYHvlW2WBrIY0ug5n97q8AsGOxMiE9jEP1951vJfn/Il4P5l0aM7XxlidCzBZAb54
 sKTw==
X-Forwarded-Encrypted: i=1;
 AL+hErHm8y1xR43F0OC3wiwhP7HJQf5gHyydu5T8r/ij10oAhqDbyLKItCqFVdbm5kfCGou6vgy98MXn@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGOTkM7GABAwVPdt9IG+L0gjSJgThJYdahkwWlZ8QS9TfRySZBe
 PaS3PaJkbObSk3WXAy9nawzWz0fy429xuRlRy/keQqlTU7lR7IoD2SuRGp6nLOTb7Dc=
X-Gm-Gg: AZFdTZf+auS8LfHZrsloPH4njpBuHpGV9eLNbggRIBATPAwz6uZB5FHQGS+ZotOtlLK
 OwMj+Y6kuQLin5IiiBb6m9qCcJrJFcp3uWjdhn5goUJaFlEBAVj5d1QSzJPSEAs2i4bsh34Zeh2
 fd8V0u5rFqcm44HfPW2TKwn/tFG5k7cLORKlpznXoB/op/1WWQNbUjTwaMo6XG02rSQDXcma5fT
 C40u2MEo+HUV26Tdiw96ycHjkZ5FuLLAef//+uRHnSE0A7FJfnTKQ/n2tsAXsaEYBdDpTqrF1Yi
 zaCVTSKViPFYE0+P8tzzWO5zH3Ww5/MhRLcwdDWnJWjamVgkl7fainRo9Eu/eWL4J5RFnt6n7Mf
 XkbAL6E7c3B+XIU/gdoRWcDbs0QIbYHm/KOq0gu9d95pRC01ft28p+QlgAOWhvn3L6pqWXguYwl
 k73oabtfh01tkQsNGgsuO+7P3dkm6PGTIM71Gk5uueqSUbOzVLlUc9ZbxcdYrL/ckBZmb6COqSG
 xKZ8NFqD1LeFCkSkuHyMTWkf5KasosqUxbicAQBY+FU7i0wMv8MYVWJMCQJwdwkJUL0Az8jL3ha
 6X0jLtq0qL0HPAO3LKgAGEX6SfKwy3462CrmSyMZb1BTqXwa2jqbplmCDFVV5w==
X-Received: by 2002:a5d:59c9:0:b0:4f1:5c5e:4887 with SMTP id
 ffacd0b85a97d-4f15c5e4bdfmr22943542f8f.12.1798634827866; 
 Wed, 30 Dec 2026 04:47:07 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eff8a077ccsm57390787f8f.26.2026.12.30.04.47.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 04:47:07 -0800 (PST)
Date: Wed, 30 Dec 2026 15:47:04 +0300
From: Dan Carpenter <dan@pereq.eu>
To: Fangzhi Zuo <jerry.zuo@amd.com>
Cc: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Rodrigo Siqueira <siqueira@igalia.com>,
 Alex Deucher <alexander.deucher@amd.com>,
 Christian =?iso-8859-1?Q?K=F6nig?= <christian.koenig@amd.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Alex Hung <alex.hung@amd.com>,
 Bhawanpreet Lakha <bhawanpreet.lakha@amd.com>,
 Ivan Lipski <ivan.lipski@amd.com>, Chenyu Chen <chen-yu.chen@amd.com>,
 Tom Chung <chiahsuan.chung@amd.com>,
 Albert Esteve <aesteve@redhat.com>, amd-gfx@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org
Subject: [PATCH] drm/amd/display: fix indenting in
 compute_mst_dsc_configs_for_link()
Message-ID: <azT9SKQMzls3xWbw@stanley.mountain>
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

The min_target_bpp_x16 and max_target_bpp_x16 declarations are
indented one tab too far.  Fix the indenting.

Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
 drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_mst_types.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_mst_types.c b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_mst_types.c
index 433106d522d3c..e22f3facacc1f 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_mst_types.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_mst_types.c
@@ -1360,8 +1360,8 @@ static int compute_mst_dsc_configs_for_link(struct drm_atomic_commit *state,
 	DRM_DEBUG_DRIVER("%s: MST_DSC Try to set up params from %d streams\n", __func__, dc_state->stream_count);
 	for (i = 0; i < dc_state->stream_count; i++) {
 		struct dc_dsc_policy dsc_policy = {0};
-			u32 min_target_bpp_x16;
-			u32 max_target_bpp_x16;
+		u32 min_target_bpp_x16;
+		u32 max_target_bpp_x16;
 
 		stream = dc_state->streams[i];
 
-- 
2.55.0

