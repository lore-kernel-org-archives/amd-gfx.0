Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B3CE606A31D
	for <amd-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 22:38:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lbiwtfDg
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3C1A310F6ED;
	Mon,  7 Dec 2026 22:38:39 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D529410E70C;
 Mon,  7 Dec 2026 22:38:32 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 29A4761F88;
 Mon,  7 Dec 2026 22:38:32 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1796683111;
 b=u6fSGHtF6Qmc54euojDJf1T1ZqlDnlD6/nSGflRZo0zNO82EoJ+cmaor18bdX3jQLJ47
 BXL667/KUY2fcHmPUxRrP7G/G6itFPwIszFpuPMyQuinfE3OUYvvW4kr8bW9Qi93EGyPC
 nwL00yF5BCTi1aBGY7BHzXwN+tXOggFU+mvD9S0dNWO0apmN9dXR6XoKvObCU44HA1fbO
 sVcMnryE5TZa0fTICiB61N19ztvQHl5VG3XPaRiTfJAYZx5RCqFbNoxdH9rc1BKqv73AE
 JeDyzkX1DMsc+ADBSxD/HgdIUnG5QjYbCK7mZ0GYAhBkLYIWL4OHJke8rpV0XWFh4NQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1796683111;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=bGp3fX2d6JPwN2TtZUgXrFGqjHdTzz9iupAetB0vs3k=;
 b=WHyncd6s9gB7NtGci1dR/ne6hJrgPELorUaeeAeWVMjfoM2HIX0JX1zO46nNSV73UY8+
 +heiZLdr6N7Cq8Y3W+magi9lRuLjN0ANKuK/noG2E09gf6kWQIeUT/hfXXLvE4Z+DnEyb
 rWO/uPx/x4dFD+s21x26AeZrVAEZ5K0/hk/MBKYzSLtpuGGZ4iStuJ75bxFKIQRNExH84
 A6irPgFEK29+Bu1u8ejCMjCUq3BYGpqm8wkY6zY/4M04g9eFk88DRp07l3IkjVfv5gG6y
 GOwlD6hq9iJgu9V5O5vjiKXr0cbYg7nCa4AQ83qU7eCpsOaab8IFL8Sh7dIecLiOV/g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id A25481F0093B;
 Mon,  7 Dec 2026 22:38:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796683111;
 bh=bGp3fX2d6JPwN2TtZUgXrFGqjHdTzz9iupAetB0vs3k=;
 h=From:Date:Subject:To:Cc:Reply-To;
 b=lbiwtfDglgzMCkODnN3r1wQLLj0FYYsFboMfptr/fWAFqldDu57QyBR0A1q6b2LQF
 q9I1xwLahjREt9HzSf/1WIhOCpFUgHQ50XoAg8AW5P77Ryse1+N8CCuV5PJ7BgfVBH
 20z2225EaQLEmr/2rNImCbuh07iuCMjVIDTSLRMYXRZn+FYo76wxz9iz9m+ss+ThIl
 FMULQiXPGXazGq6H9yWqjxDKJnNRWQZxzcgEXIFLPQFQrfE4/aG8xgxJo/IqBreLhw
 mbwNZMu0QqdyCcMW354jdsfB30Kuj5heHofe+BNmFMbd4N6hF8xNx2rM1Drk56zNm+
 lch1pja58G2cg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 2016450F43;
 Mon,  7 Dec 2026 22:38:30 +0000 (UTC)
From: Zijie Zhao via B4 Relay <devnull+zzjas98.gmail.com@kernel.org>
Date: Mon, 07 Dec 2026 16:38:30 -0600
Subject: [PATCH] drm/radeon/r600_cs: Fix u32 overflow in color buffer size
 check
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261207-kbug-l2243-v1-1-dbf41afc94b0@gmail.com>
X-B4-Tracking: v=1; b=H4sIAGU1F2sC/yXMQQ5AMBBA0avIrDXRIairiEXLYBCkRSTi7orlW
 /x/gSPL5KAILrB0sONl9pBhAHWv544EN96AEaYSo0yMZu/EhJjEwiitUEmZp0kDPlgttXx+s7L
 67XYzUL29B7jvBz/+895uAAAA
X-Change-ID: 20261207-kbug-l2243-b9a92911864d
To: Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
Cc: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Jerome Glisse <jglisse@redhat.com>, 
 =?utf-8?q?Marek_Ol=C5=A1=C3=A1k?= <maraeo@gmail.com>, 
 amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Zijie Zhao <zzjas98@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796683109; l=3718;
 i=zzjas98@gmail.com; s=20261126; h=from:subject:message-id;
 bh=HtUDgpEi4oHnusytrYMpBPqWZIbVzkytTHKKVo22q/8=;
 b=GUPXiM+Cl4QeMpBMbCntPGxeP3rUVySRNeov/B7Pns4Bp4rsKJMexXCmIJEimrc+CHkcOarmq
 IJdjEXDMZjuA/jjIJ8SuTH4MSurBBmqSt4Jatjfl7SHNnF3tLPx/PDq
X-Developer-Key: i=zzjas98@gmail.com; a=ed25519;
 pk=JH1SXIjc6vLfCjl6NzH9q8FTNJnOj4FyHWYhz1uELOE=
X-Endpoint-Received: by B4 Relay for zzjas98@gmail.com/20261126 with
 auth_id=1645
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
X-Spam-Status: No, score=-17.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,FREEMAIL_REPLYTO_END_DIGIT,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Zijie Zhao <zzjas98@gmail.com>

r600_cs_track_validate_cb() computes the color buffer size from
userspace-controlled pitch, height, format, sample count and slice
count in a u32. With a large surface and 4 or 8 samples, or with many
slices, the product wraps, so an undersized BO passes the check and
the GPU can render past its end. Compute the size in a u64.

Found by a static analysis tool.

Fixes: 285484e2d55e ("drm/radeon: add support for evergreen/ni tiling informations v11")
Fixes: fcdeefe4df5c ("drm/radeon: fix checking of MSAA renderbuffers on r600-r700")
Signed-off-by: Zijie Zhao <zzjas98@gmail.com>
---
The fix and the changelog were drafted with AI assistance (Claude Code,
with a second review by OpenAI Codex), then reviewed by the submitter.

Testing:
- Compile-tested on x86_64 (allmodconfig, W=1):
  drivers/gpu/drm/radeon/r600_cs.o; no new warnings.
- checkpatch.pl --strict: no errors; the only warning is the spelling of
  'informations' in the subject that a Fixes: tag quotes, which has to
  stay as committed.
---
 drivers/gpu/drm/radeon/r600_cs.c | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/drivers/gpu/drm/radeon/r600_cs.c b/drivers/gpu/drm/radeon/r600_cs.c
index 17b2ff2387aa..9d5bfc59ad76 100644
--- a/drivers/gpu/drm/radeon/r600_cs.c
+++ b/drivers/gpu/drm/radeon/r600_cs.c
@@ -351,7 +351,7 @@ static int r600_cs_track_validate_cb(struct radeon_cs_parser *p, int i)
 	struct r600_cs_track *track = p->track;
 	u32 slice_tile_max, tmp;
 	u32 height, height_align, pitch, pitch_align, depth_align;
-	u64 base_offset, base_align;
+	u64 base_offset, base_align, size;
 	struct array_mode_checker array_check;
 	volatile u32 *ib = p->ib.ptr;
 	unsigned array_mode;
@@ -426,20 +426,20 @@ static int r600_cs_track_validate_cb(struct radeon_cs_parser *p, int i)
 	}
 
 	/* check offset */
-	tmp = r600_fmt_get_nblocksy(format, height) * r600_fmt_get_nblocksx(format, pitch) *
-	      r600_fmt_get_blocksize(format) * nsamples;
+	size = (u64)r600_fmt_get_nblocksy(format, height) * r600_fmt_get_nblocksx(format, pitch) *
+	       r600_fmt_get_blocksize(format) * nsamples;
 	switch (array_mode) {
 	default:
 	case V_0280A0_ARRAY_LINEAR_GENERAL:
 	case V_0280A0_ARRAY_LINEAR_ALIGNED:
-		tmp += track->cb_color_view[i] & 0xFF;
+		size += track->cb_color_view[i] & 0xFF;
 		break;
 	case V_0280A0_ARRAY_1D_TILED_THIN1:
 	case V_0280A0_ARRAY_2D_TILED_THIN1:
-		tmp += G_028080_SLICE_MAX(track->cb_color_view[i]) * tmp;
+		size += G_028080_SLICE_MAX(track->cb_color_view[i]) * size;
 		break;
 	}
-	if ((tmp + track->cb_color_bo_offset[i]) > radeon_bo_size(track->cb_color_bo[i])) {
+	if ((size + track->cb_color_bo_offset[i]) > radeon_bo_size(track->cb_color_bo[i])) {
 		if (array_mode == V_0280A0_ARRAY_LINEAR_GENERAL) {
 			/* the initial DDX does bad things with the CB size occasionally */
 			/* it rounds up height too far for slice tile max but the BO is smaller */
@@ -449,9 +449,9 @@ static int r600_cs_track_validate_cb(struct radeon_cs_parser *p, int i)
 			 */
 		} else {
 			dev_warn_once(p->dev,
-				      "%s offset[%d] %d %llu %d %lu too big (%d %d) (%d %d %d)\n",
+				      "%s offset[%d] %d %llu %llu %lu too big (%d %d) (%d %d %d)\n",
 				      __func__, i, array_mode,
-				      track->cb_color_bo_offset[i], tmp,
+				      track->cb_color_bo_offset[i], size,
 				      radeon_bo_size(track->cb_color_bo[i]),
 				      pitch, height, r600_fmt_get_nblocksx(format, pitch),
 				      r600_fmt_get_nblocksy(format, height),

---
base-commit: 43ddf7887581fc59f762454741f2c69177f763a3
change-id: 20261207-kbug-l2243-b9a92911864d

Best regards,
--  
Zijie Zhao <zzjas98@gmail.com>


