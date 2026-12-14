Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 407AE606A31D
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 08:05:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=pZIn1uwv
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 406A510FC13;
	Tue, 15 Dec 2026 08:05:22 +0000 (UTC)
Received: from mail-oi1-f198.google.com (mail-oi1-f198.google.com
 [209.85.167.198])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 639C410E7AA
 for <amd-gfx@lists.freedesktop.org>; Mon, 14 Dec 2026 18:12:32 +0000 (UTC)
Received: by mail-oi1-f198.google.com with SMTP id
 5614622812f47-57ce46ad0c1so4668286b6e.2
 for <amd-gfx@lists.freedesktop.org>; Mon, 14 Dec 2026 10:12:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797271951; x=1797876751;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:mime-version:date:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Ysi6RrfKaE953CgkTAG8g5xpsaMEmN+E4/u6v4eboQ0=;
 b=pZIn1uwvqhlvcqpmCWS9WqkgybMOup9RBdw+kiXx/2THlgDy3XJ22eSZZmmw//gdsH
 BDlKdO1oMdrb35j9GoZnyfnxrm+59DfVcTOgPReURmS/yxA2GobUZbXWFUIWOJBWvOB7
 qHN7XXYuN2/W5hQoQKgDU7pTwsaF5XuvBMn0bdzuZHOksUKaq7pBwo+MaDAioJZLVmdW
 ELFW/S3PqlpSwnNdR1/J3xuPTt7pCVuw6Ec2xPlrZT/3sAL9a5VqdlXUujEML5PToGd/
 2+oBcYDoB9gF3IQOf9YgEcV6e0nS1HqJfNg3UQYDZbr7WinjWesT6k5lNeWwOdLfkG7Q
 pEeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797271951; x=1797876751;
 h=content-type:cc:to:from:subject:message-id:mime-version:date
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Ysi6RrfKaE953CgkTAG8g5xpsaMEmN+E4/u6v4eboQ0=;
 b=na+m17WgADSQxdbVnUPZ9COqHgLszNXAhBnjnv9UginXq7T/6nmxEGgAY9jZJtpy9b
 VoTcazhUXqD7jPqLegazGa9UCj9ju0U2JVgA2ILBrWqz1q9SWH6cyu2bHKB9AjzmyJ1f
 KbonRKKZcgguxeeJ/dsK8Ti0jdtB5udgB2T4hbq0Kfsp7ybPX8EJuqB1i+8BY5otvkYn
 fWMiZqWWfci8hpH+cqnAf07ycE9Wcwu7dpr5N91nxwkjEIaYHDfyuWnGk9jzytZpxBYB
 OlR7Xc6k1Ws/fDOg7lUAK51ORwt3vCIZE9h4pChTufSYqiKnSSkdpm56p404QT9gc3mS
 +zCQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFSlpqsflFj88WLEK2cCx2tpPAgw8G40anK6Kenrb97AQaGmRh+kHjAziMamV7HEzKgeJ1ZQEvw@lists.freedesktop.org
X-Gm-Message-State: APuU4Z9KUal/eLVNrgADbK2vM4p/6M63l2jpA/InWn6R2PBdmhOMGdAP
 wLyHdlojb8r9FJhWP1sJ0o7RGze7FWY2wSL3CgVU39xdc+Bo2qqsnnbBoB1795QpnkZrH7SCpcd
 OmbR7sFDnqw==
X-Received: from oodz11.prod.google.com ([2002:a05:6820:c20b:b0:71b:7a0d:a879])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:3084:b0:71b:89ce:bb4b
 with SMTP id 006d021491bc7-71c5fc76808mr6232866eaf.88.1797271951216; Mon, 14
 Dec 2026 10:12:31 -0800 (PST)
Date: Mon, 14 Dec 2026 10:12:26 -0800
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214181226.525799-1-irogers@google.com>
Subject: [PATCH] drm/amd/display: Restore payload->reply on success in
 dce_aux_transfer_with_retries()
From: Ian Rogers <irogers@google.com>
To: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>, 
 Alex Deucher <alexander.deucher@amd.com>, 
 "=?UTF-8?q?Christian=20K=C3=B6nig?=" <christian.koenig@amd.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: Rodrigo Siqueira <siqueira@igalia.com>, amd-gfx@lists.freedesktop.org, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 Ian Rogers <irogers@google.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Mailman-Approved-At: Tue, 15 Dec 2026 08:05:18 +0000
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
X-Spam-Status: No, score=-26.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When a caller passes `payload->reply == NULL` to
dce_aux_transfer_with_retries(), the function temporarily redirects
`payload->reply` to its local stack variable `reply` and sets
`payload_reply = false`. While the `fail:` path restores
`payload->reply = NULL`, the `return true` success path leaves
`payload->reply` pointing to the dead stack variable `reply` in the
caller-owned `struct aux_payload`.

Restore `payload->reply = NULL` when `!payload_reply` on the success
return path as well.

Fixes: 8ae5b1d78d4a ("drm/amd/display: Respect aux return values")
Cc: stable@vger.kernel.org
Signed-off-by: Ian Rogers <irogers@google.com>
---
Found by GCC 15.2 (-Wdangling-pointer=2) on an x86_64 allyesconfig
build; Gemini helped audit the warning and draft the patch.

Verified in QEMU (x86_64 + KASAN/UBSAN) via a temporary KUnit harness
with a mocked dce_aux_transfer_raw() returning AUX_ACK: before the
patch, dce_aux_transfer_with_retries() returned true with payload->reply
still pointing to its dead stack variable (object_is_on_stack() ==
true); after the patch, payload->reply is restored to NULL.

 drivers/gpu/drm/amd/display/dc/dce/dce_aux.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/display/dc/dce/dce_aux.c b/drivers/gpu/drm/amd/display/dc/dce/dce_aux.c
index 4abf51c8ab52..ae959247b295 100644
--- a/drivers/gpu/drm/amd/display/dc/dce/dce_aux.c
+++ b/drivers/gpu/drm/amd/display/dc/dce/dce_aux.c
@@ -993,8 +993,11 @@ bool dce_aux_transfer_with_retries(struct ddc_service *ddc,
 					payload->write_status_update = true;
 					payload->length = 0;
 					udelay(300);
-				} else
+				} else {
+					if (!payload_reply)
+						payload->reply = NULL;
 					return true;
+				}
 			break;
 
 			case AUX_TRANSACTION_REPLY_AUX_DEFER:
-- 
2.56.1.987.g2ec0ab4260-goog

