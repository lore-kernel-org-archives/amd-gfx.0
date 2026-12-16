Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCBD7606A31F
	for <amd-gfx@archiver.kernel.org>; Wed, 16 Dec 2026 08:41:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RW97ZrVS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4CEEC112589;
	Wed, 16 Dec 2026 08:41:24 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C8F1E112583;
 Wed, 16 Dec 2026 08:41:17 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 1B96B61F45;
 Wed, 16 Dec 2026 08:41:17 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797410476;
 b=zznQ7EmqLwRmCX46DHPZP9SG6YEzOx5cft/0ZfKOrqQ3RoGZ7jlxz7XyqVGCUubtIvHG
 Sr5ybfFQjhs8FpVmniToyQKHcLB7ZcjhQS2ujnGKRY+qDCwqlLnFZ7JHkfC8zwf4cAYEG
 Pr6RKn+RQEs308f2EdZwj2PV3xYzrhHXuBdQdfOpsml//sXIHMH6LsBunbgEzqq672kM4
 bifzgq6sn5u63LfoEqDzwxlpglUkpjXKHGLjeQ5TWP1czsEP7KPdPronsj61W4SGnMhsW
 w0Dqb7xtEy/rjFN0nle7Rhh1ZUrQduykefdHGA/2WAkXI6BE7fFJ8GAZL9rn40539Fw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797410476;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=IZw+Hi4wSPchr/2HYm+GbuOiiptvZlaXwNxf/vcB50g=;
 b=twFw7uDEw6mdtd+jYNBeFrjvljZFsRKiXZpRV5xglYeoGO6OhniLE4/Fdr0PcvhlN3/c
 k1UqItNK4sc7K/3Rh7GgP3+5hClul09HL/jWW/VWibl92ELLbI1v6sl2iFsoNNKOf1M9i
 YF6wl1YhmH1iOEJv8V0FlRqF98+oz5nF5yOyWGnXMcjjhlbNm4bwHdsTnaZCudiACdbYG
 1fSeFP5w4M+OKVxhk0xCDkCXzd1z+VDyvQR/5JJ49V5rcTqrTbiOb3cte+02Iorc1ro86
 T1rk3sCvPdzL0RfT6u97KM09Mz11Gn39fIGHYhtcT32rgmO/sgpFR+hNpyu45F3HLkg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 42ED51F00936;
 Wed, 16 Dec 2026 08:41:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797410476;
 bh=IZw+Hi4wSPchr/2HYm+GbuOiiptvZlaXwNxf/vcB50g=;
 h=From:Date:Subject:To:Cc:Reply-To;
 b=RW97ZrVSx10fH3nboVr8k4QxiZYnLAO6vr4BsQScsbPHg52KF6s+fTZbBvObFxwef
 D6X+ldZW/LGl85UrdsVBdTpOuAPZBLOE17XUEzhn7WAtU67pMq/N6iPY7FpTTLCjvQ
 S4rs1R8D4GbDLe+/8Y7q6WA4AZ12A2KRlBCsVOW777BuUEbxeRMd2TWrAPTBGRc2Ir
 4fy0sHnQKXKppaVYgP6WR89/0RJcXhSQ7E7H0HqlPss2v/XdkwE/Ut5Xlb6e9QJxPh
 9gd35gmF31PpF6kEpE21CzWY825SqTZJ5oWVP0HLT+779BfeVYJBXFTzEqPbt/AReS
 PsLmMep3BxZpQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id C44165458D;
 Wed, 16 Dec 2026 08:41:15 +0000 (UTC)
From: =?utf-8?q?Eren_=C3=96zen_via_B4_Relay?=
 <devnull+erenozen.protonmail.com@kernel.org>
Date: Wed, 16 Dec 2026 11:41:13 +0300
Subject: [PATCH] drm/amd/display: Initialize DM IRQ lists before allocating
 workqueues
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261216-dm-irq-init-lists-v1-1-1e12b2289278@protonmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/x3M0QqCQBAF0F8Z7rMD7kKr7q9ED6ZTXbCtdiQE8
 d+DzgecHW6V5siyo9qXzldBltAIpsdY7qackQWxjSnEkHR+KutHWbjqQl9dU3ca7RqHoe8mNIJ
 3tRu3/3m+HMcPOaXn2WMAAAA=
X-Change-ID: 20261216-dm-irq-init-lists-675aeb29987c
To: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>, 
 Rodrigo Siqueira <siqueira@igalia.com>, 
 Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Geoffrey McRae <geoffrey.mcrae@amd.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
 =?utf-8?q?Eren_=C3=96zen?= <erenozen@protonmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797410475; l=3584;
 i=erenozen@protonmail.com; s=20261110; h=from:subject:message-id;
 bh=o20ckw2+rQnvxtuD+WuHzz+nAVwINJANfvPGlXmDXbU=;
 b=OLonKpNYiJIgrHvfO+y0uSfOqhxqG2opFuHqSYMNNSBKi/p81YerqexV9TxJnSoTmOHzYUv9d
 YhzPiJgX8htBSjpciWEHR17eYuQbb9Dyvo8CVlBoWYKIlCB4YpnFazx
X-Developer-Key: i=erenozen@protonmail.com; a=ed25519;
 pk=tPAwfVmIbYF3QziJ3LcoTIZDU12BsjVK+EkAB9nN1gA=
X-Endpoint-Received: by B4 Relay for erenozen@protonmail.com/20261110 with
 auth_id=1479
X-Original-From: =?utf-8?q?Eren_=C3=96zen?= <erenozen@protonmail.com>
Content-Transfer-Encoding: 8bit
X-BeenThere: amd-gfx@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Discussion list for AMD gfx <amd-gfx.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/amd-gfx>
List-Post: <mailto:amd-gfx@lists.freedesktop.org>
List-Help: <mailto:amd-gfx-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/amd-gfx>,
 <mailto:amd-gfx-request@lists.freedesktop.org?subject=subscribe>
Reply-To: erenozen@protonmail.com
Sender: "amd-gfx" <amd-gfx-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Eren Özen <erenozen@protonmail.com>

amdgpu_dm_irq_init() allocates two workqueues and returns -ENOMEM if
either allocation fails. Both returns happen before the
irq_handler_list_low_tab[] and irq_handler_list_high_tab[] list heads
are initialized.

On that failure, amdgpu_dm_init() jumps to its error label, which calls
amdgpu_dm_fini() and so amdgpu_dm_irq_fini(). That runs
list_splice_init() on each list head. adev is zero-allocated, so the
heads are still {NULL, NULL}. list_empty() returns false, and
__list_splice() writes through the NULL list->next. The probe oopses in
amdgpu_dm_irq_fini() with the IRQ table spinlock held instead of
failing cleanly.

This affects every ASIC that uses DC, since amdgpu_dm_irq_init() is the
first thing in amdgpu_dm_init() that can fail. It needs a workqueue
allocation failure during probe, e.g. from fault injection.

Initialize the list heads before the first allocation so
amdgpu_dm_irq_fini() sees empty lists on this path.

Fixes: 4a209ac67491 ("drm/amd/display: Use unbound workqueues for deferred DM work")
Cc: stable@vger.kernel.org
Signed-off-by: Eren Özen <erenozen@protonmail.com>
---
I found this while going through the amdgpu_dm_init() error path with
an AI coding assistant (Claude). It also helped me test the fix and
draft the patch.

Tested on amd-staging-drm-next e7b61e848adb. The W=1 build of
amdgpu_dm_irq.o is clean, and the amdgpu_dm KUnit suite passes
(1968/1968 on UML, with CONFIG_DEBUG_OBJECTS_WORK=y).

To check the crash itself, I used a local hack (not part of this patch)
that makes one of the two alloc_workqueue() calls return NULL and then
calls amdgpu_dm_irq_fini(). Without the fix, both cases crash at
amdgpu_dm_irq_fini+0xae on UML. With it, both pass. I haven't tried
fault injection on real hardware.

There's no KUnit test in the patch, since forcing alloc_workqueue() to
fail needs a test-only hook in the driver. I can send one if you want
it.
---
 drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_irq.c | 17 +++++++++--------
 1 file changed, 9 insertions(+), 8 deletions(-)

diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_irq.c b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_irq.c
index 58470dd5a074..77067fd6ccf5 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_irq.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_irq.c
@@ -400,6 +400,15 @@ int amdgpu_dm_irq_init(struct amdgpu_device *adev)
 	spin_lock_init(&adev->dm.irq_handler_list_table_lock);
 	spin_lock_init(&adev->dm.irq_reg_lock);
 
+	/* amdgpu_dm_init() calls amdgpu_dm_irq_fini() even if this fails */
+	for (src = 0; src < DAL_IRQ_SOURCES_NUMBER; src++) {
+		/* low context handler list init */
+		lh = &adev->dm.irq_handler_list_low_tab[src];
+		INIT_LIST_HEAD(lh);
+		/* high context handler init */
+		INIT_LIST_HEAD(&adev->dm.irq_handler_list_high_tab[src]);
+	}
+
 	adev->dm.irq_wq = alloc_workqueue("amdgpu_dm_irq",
 		WQ_UNBOUND | WQ_HIGHPRI, 0);
 
@@ -415,14 +424,6 @@ int amdgpu_dm_irq_init(struct amdgpu_device *adev)
 		return -ENOMEM;
 	}
 
-	for (src = 0; src < DAL_IRQ_SOURCES_NUMBER; src++) {
-		/* low context handler list init */
-		lh = &adev->dm.irq_handler_list_low_tab[src];
-		INIT_LIST_HEAD(lh);
-		/* high context handler init */
-		INIT_LIST_HEAD(&adev->dm.irq_handler_list_high_tab[src]);
-	}
-
 	return 0;
 }
 EXPORT_IF_KUNIT(amdgpu_dm_irq_init);

---
base-commit: e7b61e848adbfe70a19a9505852d853cd9c8ffde
change-id: 20261216-dm-irq-init-lists-675aeb29987c

Best regards,
-- 
Eren Özen <erenozen@protonmail.com>


