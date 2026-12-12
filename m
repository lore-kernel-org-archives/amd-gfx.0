Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0755F606A31D
	for <amd-gfx@archiver.kernel.org>; Mon, 14 Dec 2026 13:55:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aurorasilicon.org header.i=@aurorasilicon.org header.a=rsa-sha256 header.s=sig1 header.b=deGnO30l
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9572310F696;
	Mon, 14 Dec 2026 13:55:44 +0000 (UTC)
Received: from outbound.mr.icloud.com (mr-2002d-snip4-3.eps.apple.com
 [57.103.68.156])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6320710EFA1
 for <amd-gfx@lists.freedesktop.org>; Sat, 12 Dec 2026 11:10:40 +0000 (UTC)
Received: from outbound.mr.icloud.com (unknown [127.0.0.2])
 by p00-icloudmta-asmtp-us-west-2a-20-percent-1 (Postfix) with ESMTPS id
 0E5F21800220; Sat, 12 Dec 2026 10:34:35 +0000 (UTC)
X-ICL-RepId: 01a269d1-a24e-7bad-bb28-afcd72268d6c
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=aurorasilicon.org;
 s=sig1; t=1797071677; x=1828607677;
 bh=sseBtLzEejtPijj8Yky9dxMyjcSgDsLAZSCd/atBWbk=;
 h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:To:x-icloud-hme;
 b=deGnO30l+0uNzj9n9px2GVggwVFeyGyIxbqFsIYbSglNWofjm6IZN/KB4y4NmZa1+Ye77xYTrv3YzLRN5z9ufFlRsJW/DSDKqmUk8xdxK+a/2tiacciChMF/gsov9CNw8oSgzK7Oay+jSK0pdi0ScwbIUQdoqkvdCTLqs0ZbFuexVQ+oW6QXloi58a3lrf63IfkSHejHXUi0aXzBgX2Bag13GdPFOCNVsHeJ1m1IFflHQPQZMhN9GQDoOFkicqPQC7/VxMze/LC6Dcx9SumJC99gdVguJm7by5jdLbNsoLWoLcwSy7yKrWhf4l/GdSgwrSZhYav6J+3zcf4JIL+e1Q==
mail-alias-created-date: 1786334582283
Received: from [100.86.161.70] (unknown [17.156.200.36])
 by p00-icloudmta-asmtp-us-west-2a-20-percent-1 (Postfix) with ESMTPSA id
 F3B62180009A; Sat, 12 Dec 2026 10:34:33 +0000 (UTC)
From: Ryan Murray <ryan@aurorasilicon.org>
Date: Sat, 12 Dec 2026 21:34:28 +1100
Subject: [PATCH 1/4] drm/radeon: use I/O accessors for the VCE firmware upload
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261212-patchdrop-drm-radeon-use-i-o-accessors-for-the-vce-gl54y-v1-1-141d39615d7d@aurorasilicon.org>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA0MiBTYWx0ZWRfX9xjjhIiz1v33
 HUQQlNVnH/g7Wo3hNch7qevzyPNA3EdcyoTutqE6x6SBtPMXxFq912M4gUmhz8y6Hct+K+f8y7J
 7EJXLHxMCgeACTphIuPpMpfth16VG/rfU9cqfGNOYk9JnTbXy+dNY2BvB8gMLCzTPEUI0hG8ui+
 ylsVkh50Dl8C2XAdKbYH/lj6GTOwsjeWMdUAWkvYjKhhvMpbITK0YCgw2miJUTwhIeicFeFeAKE
 5YWj5W0x6kGSKa1s6SBbNltFjTkpVu4RlJpr3kLh/w620/nHSMdXCdvlEVJKZNdz4RtyQaSu0aN
 w9BadMWpBgsQZlcbLCNhEMoUwGY3Qi5qrerMOQ1hNqsGjDwu6VQnApYVEFvPU4=
X-Authority-Info-Out: v=2.4 cv=c+0+0h9l c=1 sm=1 tr=0 ts=6b1d233c
 cx=c_apl:c_pps:t_out a=9mRn2PO/+PIrVdEbaIuMPg==:117
 a=9mRn2PO/+PIrVdEbaIuMPg==:17 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=wbbCu9YnSpm8ZdSLOl1R:22 a=AAKO-It69yxVJjVG_j8g:22
 a=CKCxWeCRAAAA:8 a=5t1yb-0OdP1-Edu-w30A:9 a=QEXdDO2ut3YA:10
 a=98DSvwJP-PC3Li7B9DIO:22
X-Proofpoint-GUID: xyn7WRZu-dZfbsTNFKYziRm3vKxe_AZS
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA0MiBTYWx0ZWRfX+stkZaa6CImv
 wUQ8Pmeq301aX7GMxZU66hibnJfT+a52Z/ICMWjFQiUlZEBhnyAn1QaVmJlvuCE5LY1E3BOsdEC
 DWhxJDDzuh7n2kNhN7bTBNDYfXN3ER4=
X-Proofpoint-ORIG-GUID: xyn7WRZu-dZfbsTNFKYziRm3vKxe_AZS
X-JNJ: AAAAAAABPlGt5HyPpZHjp3lyYcbY18BaeaU5CNGDvhcCy1iRmXi17A2clvJiMTxmKsGsq+
 0IxxD/3w3/FCFyPIneIEC2Nai4802vvhlmnbmPQANAR+1cShJ/HP6ZrLT7Xil7UaYHmcpv
 sIb4F8FUFa617di+hTs/c37VvR2UUgRU/o4/e/XfDeh9ZUNaM4ZB/Ofm2zRLxGUvKQ1pF+
 6t7LAmV66iJ+FQv0Y1VdMuEQzTvJy5WJG8eJDryG5VzAR5V/ovwXIhi0otBh/XoKBIkBeH
 SmOvs/wLQwyIkEcCts8fuhGyDEvpeOPH2Gd2Nh/7qVmZdEu6TRSmZ4qk+PzGTGwYBWGcwD
 fA8Vnll5/200TwM5peeGzJmsSxD40F8E/n2ElTLK5VsNk6VkrX0kvy3Lwl+k8Dd6qcOwln
 ZM5O+uShAwsX8YQd4krCnbg+M+55biSJONrjJgCMTH30JCbgOfzDQXnl1XQxTXuLnn8IK4
 wP+1bJcJH7yGQ6e6vAfJZ9jInqGTDadqKj/V0Q23PKCeZJfbHyi+9Wtj+S8+Qfc1F7TgbT
 N+bpaRa8fBI/AuaPo59qGcAzS7aoc58oo5iICsJN8pwfdkzevCrKX9jSFIqSY/YwWuNK4E
 SmduFLex5NnN1LsAZ6EoxPMeLgWdoEUAlcL7nn8QDhJ9L+bnGoPxiuse+W/T7xzSxRdguJ
 zi4WTYMP/TGxFWfL6WHHSu1kp1bI2gMIxrrqIrXCEoCzUcl6VpB/SOcsfYkcBt2TlCV7vb
 jS43RA0ZX1rAicaIA6Jlfq5FHuUr+06fcDFQMf8oSuHvVXwiI2LfgtjQFMrqFq8fcSYfqB
 S/oGc7xsbtS0Rfu5mZsEPtLJLqynI1I5LWuWsPTqAmsqSvSLhAsFPDHnCwHmmPHQ3h4j6E
 HVxewULjgGNdtU4g6kjNs=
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

The VCE VCPU buffer is pinned in VRAM and mapped through the PCI BAR.
Clearing it with memset() can issue DC ZVA on arm64. On a K114s
MacBook Pro (M5 Pro) with a Hawaii R9 390X in a Thunderbolt 5
enclosure, loading radeon on the downstream kernel panicked during
this clear:

  pc : __pi_memset_generic+0x170/0x188
  lr : radeon_vce_resume+0x70/0x1b4 [radeon]
  Kernel panic - not syncing: Asynchronous SError Interrupt

The SError was asynchronous. A separate BAR test reproduced the
failure with DC ZVA and a zero fill on the write-combined mapping.
A nonzero fill and ordinary stores completed.

Use memset_io() and memcpy_toio() for the upload and writel() for
the little-endian VCE 1.0 words. Preserve the dword rounding of the
signature offset. After the downstream fix, the card passed all
eight ring and eight IB tests and rendered with radeonsi. Hawaii
does not exercise the SI VCE 1.0 loader.

Fixes: d93f79376f21 ("drm/radeon: initial VCE support v4")
Fixes: a918efab631a ("drm/radeon: add VCE 1.0 support v4")
Signed-off-by: Ryan Murray <ryan@aurorasilicon.org>
---
 drivers/gpu/drm/radeon/radeon_asic.h |  2 +-
 drivers/gpu/drm/radeon/radeon_vce.c  |  8 +++---
 drivers/gpu/drm/radeon/vce_v1_0.c    | 50 +++++++++++++++++++-----------------
 3 files changed, 32 insertions(+), 28 deletions(-)

diff --git a/drivers/gpu/drm/radeon/radeon_asic.h b/drivers/gpu/drm/radeon/radeon_asic.h
index 9e697f10f..31cc2fb11 100644
--- a/drivers/gpu/drm/radeon/radeon_asic.h
+++ b/drivers/gpu/drm/radeon/radeon_asic.h
@@ -972,7 +972,7 @@ uint32_t vce_v1_0_get_wptr(struct radeon_device *rdev,
 			   struct radeon_ring *ring);
 void vce_v1_0_set_wptr(struct radeon_device *rdev,
 		       struct radeon_ring *ring);
-int vce_v1_0_load_fw(struct radeon_device *rdev, uint32_t *data);
+int vce_v1_0_load_fw(struct radeon_device *rdev, void __iomem *data);
 unsigned vce_v1_0_bo_size(struct radeon_device *rdev);
 int vce_v1_0_resume(struct radeon_device *rdev);
 int vce_v1_0_init(struct radeon_device *rdev);
diff --git a/drivers/gpu/drm/radeon/radeon_vce.c b/drivers/gpu/drm/radeon/radeon_vce.c
index ed631c0e5..7fc0a7e21 100644
--- a/drivers/gpu/drm/radeon/radeon_vce.c
+++ b/drivers/gpu/drm/radeon/radeon_vce.c
@@ -239,11 +239,13 @@ int radeon_vce_resume(struct radeon_device *rdev)
 		return r;
 	}
 
-	memset(cpu_addr, 0, radeon_bo_size(rdev->vce.vcpu_bo));
+	/* The VCPU BO lives in VRAM: only access it through the I/O helpers. */
+	memset_io((void __iomem *)cpu_addr, 0, radeon_bo_size(rdev->vce.vcpu_bo));
 	if (rdev->family < CHIP_BONAIRE)
-		r = vce_v1_0_load_fw(rdev, cpu_addr);
+		r = vce_v1_0_load_fw(rdev, (void __iomem *)cpu_addr);
 	else
-		memcpy(cpu_addr, rdev->vce_fw->data, rdev->vce_fw->size);
+		memcpy_toio((void __iomem *)cpu_addr, rdev->vce_fw->data,
+			    rdev->vce_fw->size);
 
 	radeon_bo_kunmap(rdev->vce.vcpu_bo);
 
diff --git a/drivers/gpu/drm/radeon/vce_v1_0.c b/drivers/gpu/drm/radeon/vce_v1_0.c
index 09fc1572a..58b72cfdb 100644
--- a/drivers/gpu/drm/radeon/vce_v1_0.c
+++ b/drivers/gpu/drm/radeon/vce_v1_0.c
@@ -38,14 +38,14 @@
 
 struct vce_v1_0_fw_signature
 {
-	int32_t off;
-	uint32_t len;
-	int32_t num;
+	__le32 off;
+	__le32 len;
+	__le32 num;
 	struct {
-		uint32_t chip_id;
-		uint32_t keyselect;
-		uint32_t nonce[4];
-		uint32_t sigval[4];
+		__le32 chip_id;
+		__le32 keyselect;
+		__le32 nonce[4];
+		__le32 sigval[4];
 	} val[8];
 };
 
@@ -155,9 +155,9 @@ static void vce_v1_0_init_cg(struct radeon_device *rdev)
 	WREG32(VCE_UENC_REG_CLOCK_GATING, tmp);
 }
 
-int vce_v1_0_load_fw(struct radeon_device *rdev, uint32_t *data)
+int vce_v1_0_load_fw(struct radeon_device *rdev, void __iomem *data)
 {
-	struct vce_v1_0_fw_signature *sign = (void*)rdev->vce_fw->data;
+	const struct vce_v1_0_fw_signature *sign = (const void *)rdev->vce_fw->data;
 	uint32_t chip_id;
 	int i;
 
@@ -186,21 +186,23 @@ int vce_v1_0_load_fw(struct radeon_device *rdev, uint32_t *data)
 	if (i == le32_to_cpu(sign->num))
 		return -EINVAL;
 
-	data += (256 - 64) / 4;
-	data[0] = sign->val[i].nonce[0];
-	data[1] = sign->val[i].nonce[1];
-	data[2] = sign->val[i].nonce[2];
-	data[3] = sign->val[i].nonce[3];
-	data[4] = cpu_to_le32(le32_to_cpu(sign->len) + 64);
-
-	memset(&data[5], 0, 44);
-	memcpy(&data[16], &sign[1], rdev->vce_fw->size - sizeof(*sign));
-
-	data += (le32_to_cpu(sign->len) + 64) / 4;
-	data[0] = sign->val[i].sigval[0];
-	data[1] = sign->val[i].sigval[1];
-	data[2] = sign->val[i].sigval[2];
-	data[3] = sign->val[i].sigval[3];
+	/* data points into the VRAM BO: only access it through the I/O helpers. */
+	data += 256 - 64;
+	writel(le32_to_cpu(sign->val[i].nonce[0]), data);
+	writel(le32_to_cpu(sign->val[i].nonce[1]), data + 4);
+	writel(le32_to_cpu(sign->val[i].nonce[2]), data + 8);
+	writel(le32_to_cpu(sign->val[i].nonce[3]), data + 12);
+	writel(le32_to_cpu(sign->len) + 64, data + 16);
+
+	memset_io(data + 20, 0, 44);
+	memcpy_toio(data + 64, &sign[1], rdev->vce_fw->size - sizeof(*sign));
+
+	/* Keep the original word offset: (len + 64) / 4 dwords. */
+	data += round_down(le32_to_cpu(sign->len) + 64, 4);
+	writel(le32_to_cpu(sign->val[i].sigval[0]), data);
+	writel(le32_to_cpu(sign->val[i].sigval[1]), data + 4);
+	writel(le32_to_cpu(sign->val[i].sigval[2]), data + 8);
+	writel(le32_to_cpu(sign->val[i].sigval[3]), data + 12);
 
 	rdev->vce.keyselect = le32_to_cpu(sign->val[i].keyselect);
 

-- 
2.56.1

