Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82F8C60A3802
	for <amd-gfx@archiver.kernel.org>; Wed, 16 Dec 2026 20:17:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EgChNXn0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EA291112BF5;
	Wed, 16 Dec 2026 20:17:34 +0000 (UTC)
Received: from mail-yw1-f181.google.com (mail-yw1-f181.google.com
 [209.85.128.181])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 84347112BFD
 for <amd-gfx@lists.freedesktop.org>; Wed, 16 Dec 2026 20:17:28 +0000 (UTC)
Received: by mail-yw1-f181.google.com with SMTP id
 00721157ae682-8b4d6981c67so22910997b3.1
 for <amd-gfx@lists.freedesktop.org>; Wed, 16 Dec 2026 12:17:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797452247; x=1798057047; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=xCSmYC3j9xMnM0caw85/vs4f0E1s7aH69AWrctVMsR4=;
 b=EgChNXn0YNa06fzakQAGsb7N9B+wFdwjhiXD4hP9C6gRdr2Py3VYUEUcs1h6E7WZ8m
 cxa7yFPcllVYlnvz1+1xhW1Gb3aGMs18bl38M+mtitO3DvIegiRwrEae429G0IAHt/zt
 Q9xvkDGvHfswoLdzDxfusvyaE00rCZoCsWxnwSG4di1Z4FExbCfBje47kbX4gSHdNJWt
 An8JDARnaa4bJWyjNeWMgKRfGzKV7N1r1Na/rfqvdGt4QOfx7AuRLFFQ9OKqqmh2Fjoc
 YVqnwKlPUz7wXM8nBOlZZo45Uzc2F7QrONkAh1afJWjawUCsQfQcAi85A4rlilC9nxQT
 3JZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797452247; x=1798057047;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=xCSmYC3j9xMnM0caw85/vs4f0E1s7aH69AWrctVMsR4=;
 b=d84U27ZUYUmUkXEX27UXU0FTnCSD9yn7fjufx1T7qvdnWz5JrVRtmkMyIo4W0IE7qS
 corH2ax/qoKWIFWqlq4KL7Pn4rGR7/6Zj4NZkYkd5cQBvA6s9CSe+z8KQCX8roQffQng
 1Cjtn8ATPo2fHWYy57cOFPEEqLOlLla2eBfegdsQLqinOUYIWjiTWsEmTqQRsm+4wk8T
 XvgmSxmPcJper4klqP4e82jDrnzBYuvYecHkxVlIPp3xq1ID800ubEs0FkFJ1C3dWORe
 +GZt8cpPBbG1AHSSHXip0wtPdskOezC9kQWZbCkyNa6aKhp3tw1+e0ACPivJIFqtAwJ4
 Cl0w==
X-Gm-Message-State: AB4q+uE45C4sMM91cHADYt7bhMUmy5GCWoxdxsjfBbKjeSZU8vH4JlSn
 6TiT2TCfgbOR6QDRnQybe460SKUCMmuvALLZq1ccfW0vzo/x2DsmCPa3
X-Gm-Gg: AZFdTZfs/jZCj9MVpoQnUqbe7WRdd5zBdZ8wFGwcxEq4JR//DJgXNNKw2oD33qSniwF
 xcpmJ1keVz009ZvktJ/JWiffJtEY3vI86biuDROFy7W3RzRsDlpYwtzBMStlz4+bsFywTHWMA23
 VjZbTTY7ylvX8wLXMKaHF5+WYJDwA8oLmJ0aWmWe8B2f/icyV1DcFUXE3bLWCQqGXtNHNhm4lD+
 9Y7Mev80f+12piKlyubvp+qk8LTR0nW4zr6j3u8+UEB5sSQ+Yj2rT9TdqmF635CHNuief8sKB0P
 S3DW/8mtX6zET3UaAW9NhoOtG7NiarON/s+j99LFQaA1Z9OQOlMEfaXaOwXQjk373rkVJv1Ku2K
 k87uZThKZJxtWwGkz79Rhk5fUBKeOq4jZreJvGdUrsr3dauFpUo69gQIxPWoGRJAi3j8vkNN8vT
 eVTWADTTWdPQ3Rh/XHyFz3IKvZEoedTI6YJT5Rj4VJekbGOOO8ljXWuhZz9J7Zlou1b4pbpnYyN
 cvOuVFUkw4qLdOm0vNfNUe5n40IVhgy9MQCGp7Gh70FmKY5xDitystzwsmUWxhFpUZcKLNZsk/n
 din7dTmm1ocjZXfyiKW0rJcRzAfVCnhZ8fQUBsvx5Bh/NOkybmP+L8qVhO4ZF23/ZQvVpJ4q76p
 BTjDOtVcnAHLO/IHidCoKlcwelZJGMcIjsvdXN6/A158fxhRfwz6clI7G5CtaNidx9lkG1TicLf
 4Xsadxz0pA
X-Received: by 2002:a05:690c:74c5:b0:8ae:a9c6:2740 with SMTP id
 00721157ae682-8b7bb31d285mr16058887b3.48.1797452246984; 
 Wed, 16 Dec 2026 12:17:26 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:66f3:d5d6:2d12:d460])
 by smtp.gmail.com with ESMTPSA id
 00721157ae682-8b7a8482551sm29330987b3.38.2026.12.16.12.17.26
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 12:17:26 -0800 (PST)
Received: from [10.0.0.45] (wg-ocga2026 [203.0.113.45])
 by framework [203.0.113.13] (msmtpd) with ESMTP;
 Wed, 16 Dec 2026 15:17:25 -0500
From: Matt Turner <mattst88@gmail.com>
Date: Wed, 16 Dec 2026 15:17:15 -0500
Subject: [PATCH v7 8/8] drm/amdgpu: don't unmap legacy queues through MES
 during reset
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-amdgpu-devcoredump-fixes-v7-8-e74b556769ce@gmail.com>
References: <20261216-amdgpu-devcoredump-fixes-v7-0-e74b556769ce@gmail.com>
In-Reply-To: <20261216-amdgpu-devcoredump-fixes-v7-0-e74b556769ce@gmail.com>
To: Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Pierre-Eric Pelloux-Prayer <pierre-eric.pelloux-prayer@amd.com>, 
 Le Ma <le.ma@amd.com>, Lijo Lazar <lijo.lazar@amd.com>, 
 Jesse Zhang <Jesse.Zhang@amd.com>, Jack Xiao <Jack.Xiao@amd.com>, 
 Hawking Zhang <Hawking.Zhang@amd.com>, 
 Sumit Semwal <sumit.semwal@linaro.org>, Philipp Stanner <phasta@kernel.org>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, linux-media@vger.kernel.org, 
 linaro-mm-sig@lists.linaro.org, Matt Turner <mattst88@gmail.com>, 
 Jatin Kataria <jkataria@netflix.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=3404; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=MmWVHgSE/w7tqVwFXxQbIcmnIMpj1dVcVg5HtEGXXjY=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLKVPh79a+C2iitgTuk3ueXLTtcfnymrva7+PIN12tPlx
 1VPKL6p65jIwiDGxWAppsgSt16RZVbbjqU+p6V/wcxhZQIZIi3SwAAELAx8uYl5pUY6Rnqm2oZ6
 hkCGjhEDF6cATPXNekaGL+xHpSWLU844bP9+bpZu66apFWqhJVcS5HWCn/Sz803cxPCHK/HHue9
 pCmzrPfl+TZPkPWU6x53j+cYv0ma3mTfbp0xhAwA=
X-Developer-Key: i=mattst88@gmail.com; a=openpgp;
 fpr=3BB639E56F861FA2E86505690FDD682D974CA72A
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
X-Spam-Status: No, score=-14.7 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,RCVD_ILLEGAL_IP,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Commit f7fb9d677faf ("drm/amdgpu/mes12: fix suspend issue") added a
MES branch to amdgpu_gfx_disable_kcq() and amdgpu_gfx_disable_kgq()
that unmaps the legacy queues through MES and returns before the KIQ
path, bypassing its check that skips the unmap after a job hang. That
check later became amdgpu_in_reset(), in commit 7b1ebbe856fc
("drm/amdgpu: Avoid kcq disable during reset") for
amdgpu_gfx_disable_kcq() and in commit 11815bb0e309 ("drm/amdgpu:
partially revert "reduce reset time"") for amdgpu_gfx_disable_kgq(),
since the reset tears down and rebuilds the queues anyway. The MES
branch never got one.

When MES is hung, each of those unmap requests waits out the MES
submission timeout of about 2.1 seconds before failing, and the
failure is ignored, stalling recovery by that much per queue.

Skip the MES unmap during reset as well, matching the KIQ path.

With amdgpu_user_queue=2, gfx_v11_0_cp_resume() maps the gfx rings for
a moment to set up the clear state, then unmaps them again so that their
HQDs are free for user queues. This also runs after a reset, when MES
is back up, so unmap them through MES directly; gfx11 always uses MES.

Fixes: f7fb9d677faf ("drm/amdgpu/mes12: fix suspend issue")
Suggested-by: Jatin Kataria <jkataria@netflix.com>
Signed-off-by: Matt Turner <mattst88@gmail.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c |  8 ++++++++
 drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c  | 10 +++++++++-
 2 files changed, 17 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c
index 225815e98098..975ae534c4c3 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c
@@ -586,6 +586,10 @@ int amdgpu_gfx_disable_kcq(struct amdgpu_device *adev, int xcc_id)
 	int j;
 
 	if (adev->enable_mes) {
+		/* As below for KIQ: the reset tears down and rebuilds the queues. */
+		if (amdgpu_in_reset(adev))
+			return 0;
+
 		for (i = 0; i < adev->gfx.num_compute_rings; i++) {
 			j = i + xcc_id * adev->gfx.num_compute_rings;
 			amdgpu_mes_unmap_legacy_queue(adev,
@@ -636,6 +640,10 @@ int amdgpu_gfx_disable_kgq(struct amdgpu_device *adev, int xcc_id)
 	int j;
 
 	if (adev->enable_mes) {
+		/* As below for KIQ: the reset tears down and rebuilds the queues. */
+		if (amdgpu_in_reset(adev))
+			return 0;
+
 		if (amdgpu_gfx_is_master_xcc(adev, xcc_id)) {
 			for (i = 0; i < adev->gfx.num_gfx_rings; i++) {
 				j = i + xcc_id * adev->gfx.num_gfx_rings;
diff --git a/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c b/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c
index 8a63c68e445a..fd4815df417c 100644
--- a/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c
@@ -4666,7 +4666,15 @@ static int gfx_v11_0_cp_resume(struct amdgpu_device *adev)
 			if (r)
 				return r;
 		}
-		amdgpu_gfx_disable_kgq(adev, 0);
+		/*
+		 * amdgpu_gfx_disable_kgq() skips the MES unmap during a reset,
+		 * but this also runs after the reset, when MES is back up, and
+		 * the HQDs belong to the user queues.
+		 */
+		for (i = 0; i < adev->gfx.num_gfx_rings; i++)
+			amdgpu_mes_unmap_legacy_queue(adev,
+						      &adev->gfx.gfx_ring[i],
+						      PREEMPT_QUEUES, 0, 0, 0);
 	} else {
 		for (i = 0; i < adev->gfx.num_gfx_rings; i++) {
 			ring = &adev->gfx.gfx_ring[i];

-- 
2.56.1

