Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A854606A327
	for <amd-gfx@archiver.kernel.org>; Mon, 14 Dec 2026 13:55:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aurorasilicon.org header.i=@aurorasilicon.org header.a=rsa-sha256 header.s=sig1 header.b=f0betNHB
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7210E10F68D;
	Mon, 14 Dec 2026 13:55:36 +0000 (UTC)
Received: from outbound.mr.icloud.com (mr-2002i-snip4-11.eps.apple.com
 [57.103.68.173])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5785610EF8E
 for <amd-gfx@lists.freedesktop.org>; Sat, 12 Dec 2026 11:10:40 +0000 (UTC)
Received: from outbound.mr.icloud.com (unknown [127.0.0.2])
 by p00-icloudmta-asmtp-us-west-2a-20-percent-1 (Postfix) with ESMTPS id
 B3CB5180023A; Sat, 12 Dec 2026 10:34:39 +0000 (UTC)
X-ICL-RepId: 01a269d1-b0af-7959-abbf-72324f57befc
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=aurorasilicon.org;
 s=sig1; t=1797071681; x=1828607681;
 bh=jeKBkv8JyP5bdr8XObixiO28ibDz8BTAa9zKa4BNIXg=;
 h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:To:x-icloud-hme;
 b=f0betNHBAYxonzRoTXosKvQJIhjR5US9RuSiMdKbOlzhgIb5epi52Lpyralk9YnNKr8vorEGoGEw1Lv49OqWFBFdVSJT2S8GoqvuCXVb9l/ZIpJvwNZSevK4Gb023ry6ujlP8/TQBfUZ7qlSJoR7H6iNeJgHbwM/L4RMzBvVmYpgvNDJFI6DUdbv/gcr8SmRCiOLYr211QoK03dXCFSoLrPn1hB4j9c/x9STZh/gFMdWNMNK05mWPGuXka4zASoBz4PnIxib4gCcC/8OVOGbaDm8DYg1OeqMFt9CetqlsQ4GsLvLkDagVad3++7W++qxFxQMowhIqSRXarbIaRmjrg==
mail-alias-created-date: 1786334582283
Received: from [100.86.161.70] (unknown [17.156.200.36])
 by p00-icloudmta-asmtp-us-west-2a-20-percent-1 (Postfix) with ESMTPSA id
 A922218000A8; Sat, 12 Dec 2026 10:34:37 +0000 (UTC)
From: Ryan Murray <ryan@aurorasilicon.org>
Date: Sat, 12 Dec 2026 21:34:30 +1100
Subject: [PATCH 3/4] drm/amdgpu: use I/O accessors for UVD messages in VRAM
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261212-patchdrop-drm-radeon-use-i-o-accessors-for-the-vce-gl54y-v1-3-141d39615d7d@aurorasilicon.org>
References: <20261212-patchdrop-drm-radeon-use-i-o-accessors-for-the-vce-gl54y-v1-0-141d39615d7d@aurorasilicon.org>
In-Reply-To: <20261212-patchdrop-drm-radeon-use-i-o-accessors-for-the-vce-gl54y-v1-0-141d39615d7d@aurorasilicon.org>
To: Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, 
 =?utf-8?q?Marek_Ol=C5=A1=C3=A1k?= <maraeo@gmail.com>, 
 Ryan Murray <ryan@aurorasilicon.org>
X-Mailer: b4 0.16.0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA0MiBTYWx0ZWRfX13oIQuQZAYaI
 Wf8zp73vnsuvEKvQTh8Kggf0HffWDSNld7Ng9fQFJImzZwlQxNysnyhfg20VuDlUB+DXG/K5Oys
 LgY7TKhMNdN4KzQyHRdJJPrZDpoUvimUArF7/4hQBQ8HPQqnZfaGYvE0UCPnM5TvGCfVQJhI0Rd
 mj3y6MFNUPPEJ8GUaeP+6C/QMz+e41nq27lTXy0ccIwWi4idb/bJMrGEXNDq65Ur9gNqNL77QA1
 3GciuDw/mSo4mFJZlDfHaSBR5vD03cyc3ZILN0SmRuHND9fk7Dl64otQcRKIM/aEe5yav1CCWHS
 7Q0AxJzn7CPxmTIkJALfOOpFb6qrMYB8YagFuYw3jRt4bkrJLig/y/8y/LZtuE=
X-Authority-Info-Out: v=2.4 cv=c+0+0h9l c=1 sm=1 tr=0 ts=6b1d2340
 cx=c_apl:c_pps:t_out a=9mRn2PO/+PIrVdEbaIuMPg==:117
 a=9mRn2PO/+PIrVdEbaIuMPg==:17 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=wbbCu9YnSpm8ZdSLOl1R:22 a=AAKO-It69yxVJjVG_j8g:22
 a=CKCxWeCRAAAA:8 a=VguhUmhD1Lg5kz5KbHsA:9 a=QEXdDO2ut3YA:10
 a=98DSvwJP-PC3Li7B9DIO:22
X-Proofpoint-GUID: 0tjkHVorvaaSWt24HougAfJqRCevkLp9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA0MiBTYWx0ZWRfX78S28WxtUtL9
 /klG6t91ljfZq6GQfnb3PN28uEqBDOr7Rsi/HApERKu/cBouAu94VVIWpNO9Yu2W9bXy/gZhDLX
 F1S+3Q/b8MwggaF8tX6zRz+HuGOzYHg=
X-Proofpoint-ORIG-GUID: 0tjkHVorvaaSWt24HougAfJqRCevkLp9
X-JNJ: AAAAAAABGbwNDuMWFu+pgdpLhLGBdN4B4EJrRVgBS/eNbIbViI8qDDdcOgOnUltATscOVp
 t2z8eRdVuQjw5ZUI7m7Zc3jayTOdwOAof5teJ6R/yvniaLDdNot/hgXu8I4I66hV0W1G+S
 TW/REwtOjxtNVXtH+BSiHaDcUN0o2/BxPgmnFd5ci9J7WHqZ9wJEXoEBaraTxmBqJmBfbi
 qXhTIYUpkm8HIC751b9Lw5ZIJ4GHF9b8La/ELBCR/aRuu7vkQrotmhUbenqZjEoEESDZxU
 qOXSvPj3Tm77StIOSBF3aFLgwyjZ5XvNrUO6KLaCMO7+nQMb1/Oru1YherRYK92yfmc4r9
 J4do8oWPS6ebvM6IDMqkC/X79/ZbBU64WXXqFZa1pTqZalXv/XgY3OtVXMpY1ttZcN5dOC
 moF6zdgfhPsGEGJll2kXwEAylPHI6mqXRxFg1IHyJwV3iivGI5Vd5CGqySikwCx1QAyvhf
 SBq6GUvYM9PrT08KrHIjmkRjr76jTu576tAhzAPqjvRfyGDWfTG3T6cJTfbo88/NzVq0Jq
 gXW+VEkMtS8ms8J+IVsTW2OjyGjdyxT1vD07jIorrBc1g/pOHd524tVJNJa2wVTWe1VZWq
 i47r1n6MS5AjAjp03OH63OriTSpXRVSx/j/6854weS9FGQUOqZwrZ5dp9FOd3S3zbCpEBz
 ChUiLGqrG6zFjlKqy0RnpKoLcwNngjEHtWq72/KPiBDp2Y5dLX30WXpIF9jWm9lnMC4l0a
 rHp3abgQFMZ6RbDjDgidTqurq1gIcaCOq6H7lG9pl863ySY/GqYJUUQBj75JxBSFKc6Kj1
 Gp47o6tdXTKF+hOr7ZJ8fZoxVwu4NoXcBdzm5gwHtq6QTCD6cap/tx2+a7ZiVkRrh/pBKN
 /8
X-Mailman-Approved-At: Mon, 14 Dec 2026 13:55:20 +0000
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Ordinary stores to the UVD message buffer can be combined into
unaligned accesses to a PCI BAR. On a K114s MacBook Pro (M5 Pro)
with a Hawaii R9 390X over Thunderbolt 5, the UVD IB test failed
during amdgpu initialization after fixing the GFX7 HPD EOP clear:

  ESR = 0x96000061 (write, alignment fault)
  pc : amdgpu_uvd_ring_test_ib+0x48/0x244 [amdgpu]
  Code: aa1503e0 97fa2e82 5281bc88 52800029 (f800c01f)

The faulting arm64 instruction, stur xzr, [x0, #12], stores eight
bytes at offset 12. The downstream kernel mapped the buffer as
Device memory, which requires naturally aligned accesses.

Build each header in RAM and use amdgpu_bo_kmap_is_iomem() to
select the clear and copy operations. Keep the 4 KiB message size,
zero padding and little-endian words. With the downstream fixes, no
further IB test error was logged. The card rendered with radeonsi
and enumerated in RADV.

Fixes: d38ceaf99ed0 ("drm/amdgpu: add core driver (v4)")
Signed-off-by: Ryan Murray <ryan@aurorasilicon.org>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_uvd.c | 62 ++++++++++++++++-----------------
 1 file changed, 31 insertions(+), 31 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_uvd.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_uvd.c
index 1d9a18203..9db6d9396 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_uvd.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_uvd.c
@@ -1192,6 +1192,20 @@ static int amdgpu_uvd_send_msg(struct amdgpu_ring *ring, struct amdgpu_bo *bo,
 	return r;
 }
 
+static void amdgpu_uvd_write_msg(struct amdgpu_bo *bo, const __le32 *hdr,
+				 size_t hdr_size)
+{
+	void *msg = amdgpu_bo_kptr(bo);
+
+	if (amdgpu_bo_kmap_is_iomem(bo)) {
+		memset_io((void __iomem *)msg, 0, 4096);
+		memcpy_toio((void __iomem *)msg, hdr, hdr_size);
+	} else {
+		memset(msg, 0, 4096);
+		memcpy(msg, hdr, hdr_size);
+	}
+}
+
 /* multiple fence commands without any stream commands in between can
  * crash the vcpu so just try to emmit a dummy create/destroy msg to
  * avoid this
@@ -1201,27 +1215,15 @@ int amdgpu_uvd_get_create_msg(struct amdgpu_ring *ring, uint32_t handle,
 {
 	struct amdgpu_device *adev = ring->adev;
 	struct amdgpu_bo *bo = adev->uvd.ib_bo;
-	uint32_t *msg;
-	int i;
+	const __le32 hdr[] = {
+		cpu_to_le32(0x00000de4), 0, cpu_to_le32(handle), 0,
+		0, 0, 0, cpu_to_le32(0x00000780),
+		cpu_to_le32(0x00000440), 0, cpu_to_le32(0x01b37000),
+	};
 
-	msg = amdgpu_bo_kptr(bo);
-	/* stitch together an UVD create msg */
-	msg[0] = cpu_to_le32(0x00000de4);
-	msg[1] = cpu_to_le32(0x00000000);
-	msg[2] = cpu_to_le32(handle);
-	msg[3] = cpu_to_le32(0x00000000);
-	msg[4] = cpu_to_le32(0x00000000);
-	msg[5] = cpu_to_le32(0x00000000);
-	msg[6] = cpu_to_le32(0x00000000);
-	msg[7] = cpu_to_le32(0x00000780);
-	msg[8] = cpu_to_le32(0x00000440);
-	msg[9] = cpu_to_le32(0x00000000);
-	msg[10] = cpu_to_le32(0x01b37000);
-	for (i = 11; i < 1024; ++i)
-		msg[i] = cpu_to_le32(0x0);
+	amdgpu_uvd_write_msg(bo, hdr, sizeof(hdr));
 
 	return amdgpu_uvd_send_msg(ring, bo, true, fence);
-
 }
 
 int amdgpu_uvd_get_destroy_msg(struct amdgpu_ring *ring, uint32_t handle,
@@ -1229,8 +1231,11 @@ int amdgpu_uvd_get_destroy_msg(struct amdgpu_ring *ring, uint32_t handle,
 {
 	struct amdgpu_device *adev = ring->adev;
 	struct amdgpu_bo *bo = NULL;
-	uint32_t *msg;
-	int r, i;
+	const __le32 hdr[] = {
+		cpu_to_le32(0x00000de4), cpu_to_le32(0x00000002),
+		cpu_to_le32(handle), 0,
+	};
+	int r;
 
 	if (direct) {
 		bo = adev->uvd.ib_bo;
@@ -1240,19 +1245,14 @@ int amdgpu_uvd_get_destroy_msg(struct amdgpu_ring *ring, uint32_t handle,
 			return r;
 	}
 
-	msg = amdgpu_bo_kptr(bo);
-	/* stitch together an UVD destroy msg */
-	msg[0] = cpu_to_le32(0x00000de4);
-	msg[1] = cpu_to_le32(0x00000002);
-	msg[2] = cpu_to_le32(handle);
-	msg[3] = cpu_to_le32(0x00000000);
-	for (i = 4; i < 1024; ++i)
-		msg[i] = cpu_to_le32(0x0);
-
+	amdgpu_uvd_write_msg(bo, hdr, sizeof(hdr));
 	r = amdgpu_uvd_send_msg(ring, bo, direct, fence);
 
-	if (!direct)
-		amdgpu_bo_free_kernel(&bo, NULL, (void **)&msg);
+	if (!direct) {
+		void *addr = amdgpu_bo_kptr(bo);
+
+		amdgpu_bo_free_kernel(&bo, NULL, &addr);
+	}
 
 	return r;
 }

-- 
2.56.1

