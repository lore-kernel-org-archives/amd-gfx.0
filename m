Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8B9D606A31A
	for <amd-gfx@archiver.kernel.org>; Tue, 22 Dec 2026 19:29:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DttR8g73
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0B0AE10F02F;
	Tue, 22 Dec 2026 19:29:00 +0000 (UTC)
Received: from mail-dy2-f9.google.com (mail-dy2-f9.google.com [74.125.229.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 76F9810EA9F
 for <amd-gfx@lists.freedesktop.org>; Tue, 22 Dec 2026 17:52:11 +0000 (UTC)
Received: by mail-dy2-f9.google.com with SMTP id
 5a478bee46e88-3117f9b9e64so75461eec.0
 for <amd-gfx@lists.freedesktop.org>; Tue, 22 Dec 2026 09:52:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797961931; x=1798566731; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=l6FmKMUtgUawNSLO+lhHhgEQ9rN/tcUX8TkqUhBdlvc=;
 b=DttR8g73KX9mrlGNOes+Uq07CwTZ9sffl3/xowkxMpgiShNHO6fLHugs9vUeIKEcrN
 tCmnm725dF7npN0Nzw6LD969gdwMMZuLCNJOpsQ/1n5ZEY68pOB5igbuJJwuFX1XxxOB
 Pa1adkBwW2jeC+HsrbijyPZv8WN+KXg9d/HKt4l9HLSgVPGfLfzjCGWYy3NkivQMxTvX
 HKdPCPtZXfe8rbGExHeslvq/Ai+z2bXKo+1tC9oc4x2usQTke4PoDGFksbjXW0gQKnP8
 tbosMYWXM3iZ4KKmKgUZDXyzco1bRfe2p+7rhTBtxpmpaSDOIWT+jmd5Ycc0aaA/8hMn
 7i4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797961931; x=1798566731;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=l6FmKMUtgUawNSLO+lhHhgEQ9rN/tcUX8TkqUhBdlvc=;
 b=K6qyifmKcBmwkO+qpHm0hflNP0jSdNriqSPXq8KHSk82YjrDLKkX4UZSvvCq39Jj4B
 8ojbnJlzyqBwpEZ5ViiDNVyfRK5/GioLpxoDLmc/8CtSmqbwMY+0UqmPiRl8JqssZQXN
 ellh7VXtIMysBI7JXVebq8HRNm5tPNFg8dsbfNY+45Mz6Ir9/ijigGUO7m56ALKFxb6b
 hekXS+uqqRO2gigiF2IhPG1Kt4rdCBcHAWhMji0146Tk48NAmeobYU/PqWLTF073T6zm
 v0Wlgd4RsbMPFwUb89RDtBNcnfnFeoHMk2XTbcL3adZ9lQcjkIywy7+nYfMfVTbmgv8r
 xZmQ==
X-Forwarded-Encrypted: i=1;
 AL+hErE/y1GIiZFpO4g51CiG+rqpVbALCzImLacVFGDUQwbfkNaTzL3Pd1PJRenFNTWsDll6EDG5tou3@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEu6X458TJpwnrfvgIfGO48P/yoiC9TGt7Q8NOniLxiSPRt4K79
 5qqIZLJ+qy+WVhYXzm2Lz9jMuT95PtbgayyuVoOu01g/RLVZU+tdTA0=
X-Gm-Gg: AZFdTZd9+B58oJundFY14GNf95oyCW+YvXNCJL3Is7xBzERwvn5yACZMLM26JEf9UG+
 y10p28kwc2ebC9CwnMa4C55EK3G6gJnfbfsInk+AfdpBlF8OxXrz7MN8SmXkGeTCwbdzPapUO9R
 Jaigu1hPpQDJWjVHVMK0xThhWDUBFixb8Fts1UsBxRfV292DJmmX33BqpE1Ilk2uQlpS6RWGwek
 SeFf06Cro+hPzc1Z0wACL8ASnOczfMrBsB776LeqDSwHt067XLQkx1wH59bB29GpSHK+3e4H7ok
 UYjjHrURxhnMc7hyRLorPSRfscAsqf9nFN2sLwOPmMxyWgfn6VvhQ2ICjI7Vhvx6OGWLwGBiURf
 xP2tw02G8ze8ISS+bLtDL6UUFTM0S2UAANb/U5evCmOcqhYBGDysP/oN6uT6Z29kpCRRd8/A69F
 pFBFV4dvraPqIvwZ1vKtWQdD12J4E2eSyYbuPKjMu3XWYt/sGgdAgZjPSnd45OblUSRwLcYq6a/
 N8usg5mNYSkNVWOlFc3ri35M10n3Trb1V0dBs3MYIX9X/AkFX9erQXbAcRtlynHTFw3Rt1Nn8/1
 AFBJFYRA4YKLqkFHH1+/BRTIjjHnWW71dNlqNqxqxw==
X-Received: by 2002:a05:7300:6d22:b0:38a:cb9a:8a8a with SMTP id
 5a478bee46e88-38b278ae65fmr4108521eec.3.1797961930730; 
 Tue, 22 Dec 2026 09:52:10 -0800 (PST)
Received: from localhost ([2a09:bac1:36a0:40::2a5:84])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38adaa0ad4fsm9441980eec.15.2026.12.22.09.52.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 09:52:10 -0800 (PST)
From: Murali Krishna <muralikrishna2444b@gmail.com>
To: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>
Cc: Rodrigo Siqueira <siqueira@igalia.com>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Alex Hung <alex.hung@amd.com>,
 Takashi Iwai <tiwai@suse.de>, Fangzhi Zuo <Jerry.Zuo@amd.com>,
 Simon Ser <contact@emersion.fr>, Daniel Stone <daniels@collabora.com>,
 amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>
Subject: [PATCH 3/4] drm/amd/display: Fix uninitialized read in
 get_conv_frl_bw()
Date: Tue, 22 Dec 2026 23:19:26 +0530
Message-ID: <20261222175049.1212607-4-muralikrishna2444b@gmail.com>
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

get_conv_frl_bw() only writes its two outputs when it finds an FRL sink
behind a converter, but always reads one of them back for its return
value. compute_mst_dsc_configs_for_link() passes in uninitialized
variables, so for any other sink the return value depends on stack
contents.

This has no visible effect today, because the caller also checks
dsc_dec_caps.is_frl, which is not set for MST sinks. But the variables
are also reused for each stream, so an FRL sink's values could later be
applied to the next stream.

Set both outputs to 0 first.

Tested with KUnit. Not tested on AMD hardware.

Fixes: 5c9b8b27a883 ("drm/amd/display: Tie FRL support into amdgpu_dm")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-04300f5e-3be1-4eaf-ab02-d1aa2df32bb9
Signed-off-by: Murali Krishna <muralikrishna2444b@gmail.com>
---
 drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_mst_types.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_mst_types.c b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_mst_types.c
index 84d913b292111..6b5875ae37c23 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_mst_types.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_mst_types.c
@@ -1243,6 +1243,9 @@ STATIC_IFN_KUNIT bool get_conv_frl_bw(struct amdgpu_dm_connector *aconnector,
 	unsigned int max_sink_bw_in_kbps = 0;
 	unsigned int dsc_max_sink_bw_in_kbps = 0;
 
+	*bw_in_kbps = 0;
+	*dsc_bw_in_kbps = 0;
+
 	if (aconnector->dc_sink &&
 	    aconnector->dc_link->dc->caps.dp_hdmi21_pcon_support &&
 	    aconnector->mst_downstream_port_caps.bytes.byte0.bits.DWN_STRM_PORTX_TYPE == DOWN_STREAM_DETAILED_HDMI) {
-- 
2.43.0

