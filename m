Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 465C0606A321
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 20:29:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fSWkDXaZ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C6E6810E21A;
	Tue, 15 Dec 2026 20:29:47 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 04D8910E1C1;
 Tue, 15 Dec 2026 20:29:42 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id C079B43048;
 Tue, 15 Dec 2026 20:29:41 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797366581;
 b=EB0RirlCeaFASv+FfQu0EaavxYRVVytQiWcltqR+iZpzxBS1V4X+pBS2GDz0y8s0ITrf
 L+5+b7RXDWkQ6RWX1rTe9gYUrTdtzuDSI/u0D4Fpch/y5pRBSkfOExRIpeOxpAef5woN/
 EBo98CZ2r42j5bvH00gq9qXH1IaEj9eCOuPFa1mtR4cklwfnrGkEacl/LUznsaIdI8aVW
 HHowDN6bpvJ0XpApy4wjGH9ZUco3AS/1r0qlUKswiRFYgGRBPU9yIgoaT8DTwdziGBdtI
 TqhMPezdk/Z4EJ+uT5rJlaWtp3KluEfKgZE40N/LTktNSLVrzZsf3MPYYLB9Hfqw5WQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797366581;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=cl8ywFWVqRvjVFhMkmcVZRfnCXQypPPUHkSjQTQ4xpk=;
 b=ERyloCnWtUzscEQUHIN83N4OtTFbb0gEqCNvnQybORCPKES+USDyEVPhg+BZeMCCilbr
 DQzJi3S3lCxipHY/yIrl8vvP4+GHEfYW8/iPmht0EbIUl+hEbv8y+SW9UEFepn5+iV19k
 0cZjiOBg0o+QUOQtxOfnjJ1cIbfCiprfv42QBHbij2maEcYuZPaQsRHNL47BkZFH1tYfQ
 oGMQPLVh1FTX4FwmcPpCQd93UoA7dJWMbnS1eh+Nd4oYXZJfE0CHR1qlmM6aFuRIF/VbB
 Y8KnDppUYCPXHnX/v7tn/HmeKpkPJqpC3mdcJ2eWZYpyoOg9R+Vh9SE9SQIlg1zG8og==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 224771F01565;
 Tue, 15 Dec 2026 20:29:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797366581;
 bh=cl8ywFWVqRvjVFhMkmcVZRfnCXQypPPUHkSjQTQ4xpk=;
 h=From:Date:Subject:To:Cc:Reply-To;
 b=fSWkDXaZamoxv7JYQ24UEY3kUrV6f9xDyj/gFB6I/i38Ahj5oV3IEZVh7M0R74d/4
 eFSo2IzYO2k78shdGlPslH7ZPtT3AmbdmD4iv6fsmhky3uw0ARg8n6dnmCmoGUb+Qc
 85Ls/O5Nc7azik8PbPboGdzUlp2U+lOX7UA4y7f218LdypyGS1vKIgQg/n1CXDoicF
 iBgGqsM5Slg5eN2xQJHjFWS+IGSS5WYq/QtqcD+hRCp5pRDu+F+08+pv5Oyyplp/oq
 SbIgjqFNwIjdZ+qYs1P2NN16WuU0UFJBD+VjxL54oR+dvAE+K1nA3lfNpTWq8hZAli
 dwCQX2JVvZsXg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 9012554335;
 Tue, 15 Dec 2026 20:29:40 +0000 (UTC)
From: Zijie Zhao via B4 Relay <devnull+zzjas98.gmail.com@kernel.org>
Date: Tue, 15 Dec 2026 14:29:41 -0600
Subject: [PATCH] drm/radeon: Bound the IB size of non-VM command
 submissions
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261215-kbug-l2846-2-v1-1-c5fb026c7e34@gmail.com>
X-B4-Tracking: v=1; b=H4sIADSjIWsC/yXMQQqDMBBA0avIrB1oBo1Dr1JcNHHUqWJLokUQ7
 27U5Vv8v0GUoBLhmW0Q5K9Rv1OCyTPw/XvqBLVJBnqQNWRKHNzS4UhcWCQUJ9xaZuLKQ0p+QVp
 dr92rvh0X9xE/nw/Y9wNzmIszcAAAAA==
X-Change-ID: 20261215-kbug-l2846-2-ebe8f688287c
To: Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
Cc: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
 Zijie Zhao <zzjas98@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797366580; l=1756;
 i=zzjas98@gmail.com; s=20261209; h=from:subject:message-id;
 bh=2GATG+EQfcVNh9uUwYVn6a+Q1XLL5Yz/5rbnBlvNJOU=;
 b=w6rqnSMI25uZpSM4+SDZnhcEhZf8oRP1Y+GcqWnF1iV2ca8Ghewiz3dcsxqXy5/4fNt8YbBAO
 8C0yFOsST8dA5M7LrjV4sVth+FTYxTuRN+uD01j/TkN1qgRXwku2Cdd
X-Developer-Key: i=zzjas98@gmail.com; a=ed25519;
 pk=HjBxYGLAafapgD/ZkFAPuZPQft4Em3KsG+24pbfhdm4=
X-Endpoint-Received: by B4 Relay for zzjas98@gmail.com/20261209 with
 auth_id=1816
X-Original-From: Zijie Zhao <zzjas98@gmail.com>
Content-Transfer-Encoding: 7bit
X-BeenThere: amd-gfx@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Discussion list for AMD gfx <amd-gfx.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/amd-gfx>
List-Post: <mailto:amd-gfx@lists.freedesktop.org>
List-Help: <mailto:amd-gfx-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/amd-gfx>,
 <mailto:amd-gfx-request@lists.freedesktop.org?subject=subscribe>
Reply-To: zzjas98@gmail.com
Sender: "amd-gfx" <amd-gfx-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-18.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,FREEMAIL_REPLYTO_END_DIGIT,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Zijie Zhao <zzjas98@gmail.com>

radeon_cs_ib_fill() only limits the IB length for VM submissions since
the non-VM check was dropped. Without it, length_dw * 4 can wrap and
radeon_ib_get() returns an IB smaller than length_dw, so the command
stream checker reads and patches memory past its end.

Reject IBs larger than the IB pool. They could never be allocated, so
no valid submission is affected.

Found by a static analysis tool.

Fixes: 28a326c592e3 ("drm/radeon: fixup locking inversion between, mmap_sem and reservations")
Cc: stable@vger.kernel.org
Signed-off-by: Zijie Zhao <zzjas98@gmail.com>
---
The fix and the changelog were drafted with AI assistance (Claude Code,
with a second review by OpenAI Codex), then reviewed by the submitter.

Testing:
- Compile-tested on x86_64 (allmodconfig, W=1):
  drivers/gpu/drm/radeon/radeon_cs.o; no new warnings.
- checkpatch.pl --strict: no errors or warnings.
---
 drivers/gpu/drm/radeon/radeon_cs.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/gpu/drm/radeon/radeon_cs.c b/drivers/gpu/drm/radeon/radeon_cs.c
index 2b3a2e3377ff..04f88bc7e291 100644
--- a/drivers/gpu/drm/radeon/radeon_cs.c
+++ b/drivers/gpu/drm/radeon/radeon_cs.c
@@ -655,6 +655,10 @@ static int radeon_cs_ib_fill(struct radeon_device *rdev, struct radeon_cs_parser
 		}
 	}
 	ib_chunk = parser->chunk_ib;
+	if (ib_chunk->length_dw > RADEON_IB_POOL_SIZE * 64 * 1024 / 4) {
+		DRM_ERROR("cs IB too big: %u\n", ib_chunk->length_dw);
+		return -EINVAL;
+	}
 
 	r =  radeon_ib_get(rdev, parser->ring, &parser->ib,
 			   vm, ib_chunk->length_dw * 4);

---
base-commit: 9d51c9ed1cd033a1aa7318dee554635ca4a6661e
change-id: 20261215-kbug-l2846-2-ebe8f688287c

Best regards,
--  
Zijie Zhao <zzjas98@gmail.com>


