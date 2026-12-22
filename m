Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2A37606A333
	for <amd-gfx@archiver.kernel.org>; Tue, 22 Dec 2026 19:29:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MV8b2ldd
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1AD5310FC55;
	Tue, 22 Dec 2026 19:29:00 +0000 (UTC)
Received: from mail-dy2-f2.google.com (mail-dy2-f2.google.com [74.125.229.2])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 087D610EF44
 for <amd-gfx@lists.freedesktop.org>; Tue, 22 Dec 2026 17:51:55 +0000 (UTC)
Received: by mail-dy2-f2.google.com with SMTP id
 5a478bee46e88-327b1d5824fso571830eec.1
 for <amd-gfx@lists.freedesktop.org>; Tue, 22 Dec 2026 09:51:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797961914; x=1798566714; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=T5elsGqxQrnNXbT6NU2ftrggyF+elXezWXBqgPBSMZY=;
 b=MV8b2ldd+EGXNsjG05GRxsGeXpzvY2NtjTJ7nrvcI6fZ2OyRga6FyugREhMC+pGI34
 uf6JgDvLYs9CP/97uaxOAqRTA2etgbpIYVUIeEHZPbdMHZV2zfa2Bxflg2RVDloZ5Yk0
 SBbEREo1vjHpueVn42mWpYMcUedGrrAfbjd5oRtcl3nhTYWyP0FNiCP6LwefF8ykOzJn
 nVJhAGj/zsnd7kE+p4igwsMWLTKXXbGpk0Ve4dpXBcAqcfn7lLXdH+woFhaGGqpFTNkd
 vu5diKRo2S6lON1AvGdK2c+ndDf0E8VMGphLhSjvSUZWZax157odCxLkMQ+CFBE290yK
 DgeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797961914; x=1798566714;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=T5elsGqxQrnNXbT6NU2ftrggyF+elXezWXBqgPBSMZY=;
 b=pX7FJ04erx9eqtA2bfaiEZMlFVsRH1cmW77e9txVcOqxD9ITWXZi+tAyTSjRo+Zcov
 x90vUoCOzYuqT/3Ub8QxNeEsxfoJETRq50maHh9fvDbnPB40v8dP3CMJmWiUKL4YNMt4
 0rnbww6qyGBYOE8bXFWk3GcFAEHzlnLbTnAwQHVjT3RzY9iw0DuH12w+gEigizSPu7gL
 pbrR+/ttXPPXA1EPlAcySZGjSCBPC6fkNT/7DghezMtJfrcMCAR5Pw21ty4QW6yuu23/
 cnEYXARirU8LF9hAnIRSSYkqJiEGp+c6jVQcU7/ssnJnaDpItsHTRiMaoJGLqdscuWH2
 Za5Q==
X-Forwarded-Encrypted: i=1;
 AL+hErHT1YjO+q4IuotGbmzvwBG0vIxhPsRxi8jz6v6MQFjVuniWk4lxslpH1ByU1FKXLz2vMHvMX1/i@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGRBVRPJ5Pr1klqM5hNFE39sLosM7Gb7kWZOIA5bdQm7yOPHWQM
 cOaD0aYAFMDld8WhDQXnEjkaQPAEDaQWFRgQmwabTZhMR+P6T7/1D1Y=
X-Gm-Gg: AZFdTZd57yrV7KAsYc8MsRpl0mskT3suByn90clB9EwQMkOPv5yvlXmaFIO2YZkzz7y
 6kBMlCM6wytD6TNzD4Af3G3Z+4rxxWV5UUgwiQ8KoixE0VMhkTTGbhpKutSWhieifT0XsRpdBkb
 mnr4G5GA6zwOP/GW6Mb8qHBEF3F8/vh6QVTU2W54e9WPAj0tHxARy3XwOTR+9sDB46sZa8ctE9l
 Ea+pWoksfFkgV7qiY/9IfKzoBXej8snaavw/jH34t7YUQxe0Znpfu8V0VH9nXJCIRujJZIeGvPJ
 3y2VOXf6KDsyFcRq1Ap3gZVMCwh6kA3mh8CSNK/G3aZd/v5/0FOUj8moZvdn1Ko8vpLn2CT6Zom
 cwgSYIo8pdoe0VvAuMWKqdN8tlhSKlNYzRPzczUc+KiPqA3sb/YF+dX/913pg5q2WNVcnTePI61
 JEt18ofIKskXZMJjDLNCMrdzl4rL/V9mRf9XP5kiTgmhrR9mRZeyEeipVbDuxmhEBoevNnyxJJD
 rhskxV+Zip4jiUsoCWaXB8tfHsA+4JcIdK0D8Hco+9+9n10jed3XHSUPGVFp5Nu9V1v8M8RO8bG
 8GseKDW2MX5qoHs/0+Yvh4i3HMyNrMGF+f17OkGu9A==
X-Received: by 2002:a05:7300:2d06:b0:35d:4185:5395 with SMTP id
 5a478bee46e88-38b182a1962mr4018131eec.16.1797961914184; 
 Tue, 22 Dec 2026 09:51:54 -0800 (PST)
Received: from localhost ([2a09:bac1:36a0:40::2a5:84])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38adaa0ad4fsm9441980eec.15.2026.12.22.09.51.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 09:51:53 -0800 (PST)
From: Murali Krishna <muralikrishna2444b@gmail.com>
To: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>
Cc: Rodrigo Siqueira <siqueira@igalia.com>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Alex Hung <alex.hung@amd.com>,
 Takashi Iwai <tiwai@suse.de>, Fangzhi Zuo <Jerry.Zuo@amd.com>,
 Simon Ser <contact@emersion.fr>, Daniel Stone <daniels@collabora.com>,
 amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>,
 stable@vger.kernel.org
Subject: [PATCH 1/4] drm/amd/display: Fix EDID leak in
 dm_helpers_read_local_edid()
Date: Tue, 22 Dec 2026 23:19:24 +0530
Message-ID: <20261222175049.1212607-2-muralikrishna2444b@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261222175049.1212607-1-muralikrishna2444b@gmail.com>
References: <20261222175049.1212607-1-muralikrishna2444b@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Tue, 22 Dec 2026 19:28:51 +0000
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

dm_helpers_read_local_edid() returns EDID_BAD_INPUT when the EDID does
not fit in the sink's 2048 byte raw_edid buffer, or when the connector
has no EDID property blob. Neither case frees the drm_edid that was just
read, so it is leaked on every detection of such a sink.

Free it before returning.

Reproduced in KUnit with a 17 block EDID: kmemleak reports the leak
without this patch, and no longer does with it. Not tested on AMD
hardware.

Fixes: 648d3f4d2097 ("drm/amd/display: Add sanity checks for drm_edid_raw()")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-5db7be8c-2e59-46d2-b3bf-37e1b52f73e4
Cc: stable@vger.kernel.org
Signed-off-by: Murali Krishna <muralikrishna2444b@gmail.com>
---
 drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_helpers.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_helpers.c b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_helpers.c
index 2bab812dd0bc9..bf73d6ba51f54 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_helpers.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_helpers.c
@@ -1382,8 +1382,10 @@ enum dc_edid_status dm_helpers_read_local_edid(
 		 * count can hide (e.g. HDMI 8K sinks).
 		 */
 		if (!edid || !connector->edid_blob_ptr ||
-		    connector->edid_blob_ptr->length > sizeof(sink->dc_edid.raw_edid))
+		    connector->edid_blob_ptr->length > sizeof(sink->dc_edid.raw_edid)) {
+			drm_edid_free(drm_edid);
 			return EDID_BAD_INPUT;
+		}
 
 		/*
 		 * FIXME: amdgpu_dm today does not consider the HF-EEODB, which
-- 
2.43.0

