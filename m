Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D401D606A329
	for <amd-gfx@archiver.kernel.org>; Mon, 14 Dec 2026 13:55:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aurorasilicon.org header.i=@aurorasilicon.org header.a=rsa-sha256 header.s=sig1 header.b=AKaI32Zg
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4A61B10F665;
	Mon, 14 Dec 2026 13:55:28 +0000 (UTC)
Received: from outbound.mr.icloud.com (mr-2002e-snip4-7.eps.apple.com
 [57.103.68.230])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4F33C10EED5
 for <amd-gfx@lists.freedesktop.org>; Sat, 12 Dec 2026 11:10:40 +0000 (UTC)
Received: from outbound.mr.icloud.com (unknown [127.0.0.2])
 by p00-icloudmta-asmtp-us-west-2a-20-percent-1 (Postfix) with ESMTPS id
 AF3BC1800170; Sat, 12 Dec 2026 10:34:41 +0000 (UTC)
X-ICL-RepId: 01a269d1-b856-725f-a373-e5c4a1064a0a
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=aurorasilicon.org;
 s=sig1; t=1797071684; x=1828607684;
 bh=FAKUFO3DfLaF0Xekt6cU2c64t8FpP2PdEqZx8n0PSoU=;
 h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:To:x-icloud-hme;
 b=AKaI32ZgqeSU5F3VbMTr4vECa1f94OLlKMzWoLdts8VILNLjn8Gm+WBSPM6GzBSTCsiwjrs2b0UGIeF1MkQRpy2PWgKWApLfZcnRZiApJDqxVlQxcLZRKuT6QAoxnOwuyhvddKTge9htjHRBYeqerbneDu7/FtkbD6vx0nnhnviGGZ5F8K6rlqgfdlWiK1f9FRCnQe6MWGYWXYK8o9aEl9PxuFtL5xbB3+0Wx756bWsvUKPpybEwXlO2AeDo6DV85JU32HQOQj1oA35L3xsUxQs+i5RPwekMtLGlE1MKM+al5S7cUEW9i/tOETAMJ/kHxrhJSfxWtaYu8m9H3HT+Zg==
mail-alias-created-date: 1786334582283
Received: from [100.86.161.70] (unknown [17.156.200.36])
 by p00-icloudmta-asmtp-us-west-2a-20-percent-1 (Postfix) with ESMTPSA id
 80CEE1800237; Sat, 12 Dec 2026 10:34:39 +0000 (UTC)
From: Ryan Murray <ryan@aurorasilicon.org>
Date: Sat, 12 Dec 2026 21:34:31 +1100
Subject: [PATCH 4/4] drm/amdgpu: use I/O reads for the GART reset marker in
 VRAM
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261212-patchdrop-drm-radeon-use-i-o-accessors-for-the-vce-gl54y-v1-4-141d39615d7d@aurorasilicon.org>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA0MiBTYWx0ZWRfXyTXPoTFku/XT
 +H5WlOO8robz6Vmbs2TNI8cM4ptOjo9BI7KGIE7e2WsZhojpXHvNeeR7bc/Jn2EqBjmb12Duzwj
 hvownve1DX7NWUO96T1+OB/HCSHGkW4=
X-Proofpoint-GUID: iMoHiHZY1tmX5Jalq2CAwD_ZgguspSRJ
X-Proofpoint-ORIG-GUID: iMoHiHZY1tmX5Jalq2CAwD_ZgguspSRJ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA0MiBTYWx0ZWRfX+jGc8w652izV
 KfiN0+n9J+2Z/pS/puyhBh/3/hOO1ToBNTSP82QE6jbM/XPm4kCvNW9Zqp5sDXQB0wkvKdCtOKS
 55mCX8WAOeJLTiB1f7UyIM395dhauqSnso0y9OzQZFcRrhyLsGfKneQfhByqmnrPsGvVu/roGlV
 cIZBSGxOFJx/F/x45WsBw4Erd/TnlpJJMnwR+pR2h+MggFlkzMu13cL12TXL7t/c2mzjiZQ8MKD
 6f2fHJhcisc1H28JdDGSLQsbb3/mbueRZ2+cCLU6YLIpQTACmufJEtPcY+N4q3DIe8/Xbz/A7uI
 iVyzG81shEtJz9yxCjWEf4AZtr0+jbYe824XqeCG9enHaSBVOietrXT/r7D8kQ=
X-Authority-Info-Out: v=2.4 cv=O7ysLx9W c=1 sm=1 tr=0 ts=6b1d2342
 cx=c_apl:c_pps:t_out a=9mRn2PO/+PIrVdEbaIuMPg==:117
 a=9mRn2PO/+PIrVdEbaIuMPg==:17 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=wbbCu9YnSpm8ZdSLOl1R:22 a=x5V6o3jQhs1ZutABD8oB:22
 a=CKCxWeCRAAAA:8 a=SN12Q1JqfMoISZrO-AIA:9 a=QEXdDO2ut3YA:10
 a=98DSvwJP-PC3Li7B9DIO:22
X-JNJ: AAAAAAABKg5tVE8A8Z4xNp2VAmODDR9VsI/qZow063FUAjT0EzY1TQh4tlKtTOOw3f3ZIW
 knUwrM9jCp1WoltVdfyVbA0ah+vpq0+YGf+OKaD+6nAXMHYHfoN4xLl8O5yZUz+1Ns+I5D
 l3GOZW3Pq+AFZkbLdIO9rLhj3k4dEl9VkCGCtTWzIDAdEa2au8kKVEtCxrTJb+9oOEWJxT
 iyM6Pdw8DyUlTLUyFhb+jiX6fdmbDb263BOia6OYQdcYc82+8KhYW0n9DXFPuY9woIK+cI
 cQlWLVCRvu+EaXQ1JMFQz9HaKjcbOvRoH/g8QsIAZpZkbheAKmpIhJ8krrZs5JveUIYeSB
 1eVotMaCo7ffQEpJ1b03QPi9G8IbT6ndGoKSkYFGXGS6RoopQs0AAdmzzEuA3j3EEQiqr0
 ugY8fF4w/NBkTkfYYucE2JqyJZhWCLVTXQy8DeVTbcZ6STNVNgmT7RneX0RedPVji/mqGz
 kzTtAM36MnIrrm54fiVZv13sOpkPgNfcgdx+DyKVYBaQEK3JapokElFkrDQAdM5Qmum+d4
 7rFnG8Z93VQxOu7ZnkOKa3IGuM//pEzOXULywfPRDagII0F2VZGfs9UM3O7r/3sn8ym1eB
 xwcWIor0ilTEOSPlgPCgy1SJIRJxiFdddIz8yqV2a8FIji9d/lb+yw2HAOk1Fbc1q/MeV1
 RgIYgaxCt/tE7MmZLeM8RmEUejrzq0OH2mJf+1Z1czvz+CW/Tj8SgKLEr3nmq3Wi0B65er
 da+BTe88vPmSudcobGqb+C7FmsmSik9WV6zgfA2pjuWuBQdxfFMhNHq8kk4zTwTBOqZCgf
 LVKgTVm7sQVonrQsK4hgs0PexSALtbI8bmYoxad30yvH6ERV0NrmLLpMtKTLC/jRfOyRum
 l3IYP/252JsQ==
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

Saving the GART reset marker with memcpy() and checking it with
memcmp() both assume an ordinary memory mapping. When the GART
table is in VRAM, the source can be a PCI BAR. Neither routine
guarantees access widths and alignment suitable for I/O memory.

Use amdgpu_bo_kmap_is_iomem() to select memcpy_fromio() for an I/O
kmap and compare the 64 bytes in RAM. System-memory GART tables
use a direct RAM pointer with no I/O kmap and retain memcpy().
Leave the reset method checks unchanged.

This path was found by inspecting the reset code after the arm64
bind failures. No GART reset fault was observed or reproduced.

Fixes: 0c49e0b8a43c ("drm/amdgpu: check if vram is lost v2")
Signed-off-by: Ryan Murray <ryan@aurorasilicon.org>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_device.c | 32 ++++++++++++++++++------------
 1 file changed, 19 insertions(+), 13 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
index 557292ea2..43e49385a 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
@@ -2612,34 +2612,40 @@ static int amdgpu_device_ip_init(struct amdgpu_device *adev)
 	return r;
 }
 
+static void amdgpu_device_read_reset_magic(struct amdgpu_device *adev,
+					   u8 *magic)
+{
+	if (amdgpu_bo_kmap_is_iomem(adev->gart.bo))
+		memcpy_fromio(magic, (const void __iomem *)adev->gart.ptr,
+			      AMDGPU_RESET_MAGIC_NUM);
+	else
+		memcpy(magic, adev->gart.ptr, AMDGPU_RESET_MAGIC_NUM);
+}
+
 /**
- * amdgpu_device_fill_reset_magic - writes reset magic to gart pointer
- *
+ * amdgpu_device_fill_reset_magic - save the GART reset marker
  * @adev: amdgpu_device pointer
  *
- * Writes a reset magic value to the gart pointer in VRAM.  The driver calls
- * this function before a GPU reset.  If the value is retained after a
- * GPU reset, VRAM has not been lost. Some GPU resets may destroy VRAM contents.
+ * Save the current bytes at the start of the GART table for comparison
+ * after a GPU reset.
  */
 static void amdgpu_device_fill_reset_magic(struct amdgpu_device *adev)
 {
-	memcpy(adev->reset_magic, adev->gart.ptr, AMDGPU_RESET_MAGIC_NUM);
+	amdgpu_device_read_reset_magic(adev, adev->reset_magic);
 }
 
 /**
  * amdgpu_device_check_vram_lost - check if vram is valid
- *
  * @adev: amdgpu_device pointer
  *
- * Checks the reset magic value written to the gart pointer in VRAM.
- * The driver calls this after a GPU reset to see if the contents of
- * VRAM is lost or now.
- * returns true if vram is lost, false if not.
+ * Compare the GART table with the saved reset marker.
  */
 static bool amdgpu_device_check_vram_lost(struct amdgpu_device *adev)
 {
-	if (memcmp(adev->gart.ptr, adev->reset_magic,
-			AMDGPU_RESET_MAGIC_NUM))
+	u8 magic[AMDGPU_RESET_MAGIC_NUM];
+
+	amdgpu_device_read_reset_magic(adev, magic);
+	if (memcmp(magic, adev->reset_magic, AMDGPU_RESET_MAGIC_NUM))
 		return true;
 
 	if (!amdgpu_in_reset(adev))

-- 
2.56.1

