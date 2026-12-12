Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A18BA606A31D
	for <amd-gfx@archiver.kernel.org>; Mon, 14 Dec 2026 13:55:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aurorasilicon.org header.i=@aurorasilicon.org header.a=rsa-sha256 header.s=sig1 header.b=Auhzal3e
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 43FAC10F678;
	Mon, 14 Dec 2026 13:55:45 +0000 (UTC)
Received: from outbound.mr.icloud.com (mr-2002f-snip4-3.eps.apple.com
 [57.103.68.236])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5F3DE10EF9F
 for <amd-gfx@lists.freedesktop.org>; Sat, 12 Dec 2026 11:10:40 +0000 (UTC)
Received: from outbound.mr.icloud.com (unknown [127.0.0.2])
 by p00-icloudmta-asmtp-us-west-2a-20-percent-1 (Postfix) with ESMTPS id
 2C6B61800201; Sat, 12 Dec 2026 10:34:37 +0000 (UTC)
X-ICL-RepId: 01a269d1-aa77-7016-9c7f-be6ad7978dd8
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=aurorasilicon.org;
 s=sig1; t=1797071681; x=1828607681;
 bh=iyUFLUj+YV50c1Es3Vsl+GD6Rm7gtGnZuw3bS9kWmvE=;
 h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:To:x-icloud-hme;
 b=Auhzal3eagKFEB8BS+UsWClylvIz3r9uLJv3JW8wAn0A5D72kCC5hpaX4ecxPVIRJrY2mQTwFDf9kKmleBvrxEjLMZ2eTzUq+jTP0rBuIDgP75yw10zdUS7JsC0DQts4enxh8j5W9e0i7jkpFQ0y8UDiT1jAGUK2Zq4b4AY/jsN+ha1nuKk4Mx/Be68HmyWuUbIx+u+AY0TcIhlRSHTQCrLPeZLV5ypf1CjTMQHtmP6vK6njXluulkMxOrIkeInatNnK94//WSalOvgeBEysQK+tgHl9kNnD7akGNqvCkvSRSX6bvJKGEQrlitHznLE8Xkr1cumAjrYmW6EHT8NzMw==
mail-alias-created-date: 1786334582283
Received: from [100.86.161.70] (unknown [17.156.200.36])
 by p00-icloudmta-asmtp-us-west-2a-20-percent-1 (Postfix) with ESMTPSA id
 D0716180021D; Sat, 12 Dec 2026 10:34:35 +0000 (UTC)
From: Ryan Murray <ryan@aurorasilicon.org>
Date: Sat, 12 Dec 2026 21:34:29 +1100
Subject: [PATCH 2/4] drm/amdgpu: clear the GFX7 HPD EOP buffer with I/O
 accessors
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261212-patchdrop-drm-radeon-use-i-o-accessors-for-the-vce-gl54y-v1-2-141d39615d7d@aurorasilicon.org>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA0MiBTYWx0ZWRfX4YlbA1xdq7X/
 7mksrnbgDa0yjvKwXIYyFaVDLqr6VjDrUrZ/S3qIphJiczTCRNB2g6HU0ltOdbAphjnZPiXNqZa
 q+TviAxrhyn/RHK7rEjjYSC+OgWXqLg=
X-Authority-Info-Out: v=2.4 cv=KcJHIgYD c=1 sm=1 tr=0 ts=6b1d233f
 cx=c_apl:c_pps:t_out a=9mRn2PO/+PIrVdEbaIuMPg==:117
 a=9mRn2PO/+PIrVdEbaIuMPg==:17 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=wbbCu9YnSpm8ZdSLOl1R:22 a=RwuFXZ2R_MmAvR3-S1nW:22
 a=CKCxWeCRAAAA:8 a=RvRDEkaRw0QlbEexO7MA:9 a=QEXdDO2ut3YA:10
 a=98DSvwJP-PC3Li7B9DIO:22
X-Proofpoint-GUID: JGUNDAL2sBulMV5gc_4KNzdnqvnaDd1V
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA0MiBTYWx0ZWRfX9877EpfSaThL
 8yePVKS6ogdzTYS0XdRPRm4e3Mhj5ADwVgzSPRbV0hrv5Diz+GcR50m6XuzDMn4CDVcEwa41Q85
 xE5EoQA3OcWKWzk+KOy41MUonfD+m6HBpgIMuclzKJs8dBmZuKcsmBEdij3c60uqLOpyiy0Z1FV
 nQfVKcc0U3OBJruRQhOniQ9vekBpY2gIjSaS9aHTzxUgF06l9IOpC6iJdMjTP2xJzH7aN6AvwmN
 giZWqQRygvKQUTOSyX2RrJXQJ+YBWDvodydQiCxuL7f6C+F1aZWIKxN9WOxIbivKClSuuEpQH+i
 yofVhxZPd4hYdWtMzl7Sv6y/dMp1C3X8Lu5/GvTckDUGJhLjFB3WwzUdCwtFDM=
X-Proofpoint-ORIG-GUID: JGUNDAL2sBulMV5gc_4KNzdnqvnaDd1V
X-JNJ: AAAAAAABBKPZf5iz+PNzgi6PfUuKObX7EAJ9yrgb4oJVeq+mFDnvrINGQy35deSpd0senX
 Sv+VA84OGOrnDyZNZh/bnxHWjKRD5BsupUcNM9fOzDnYYyjUdTWV68thrOAtNDzQTjSavz
 gL/HfWqJ3uRocZeuA0xlDOtO5RAZ2u0K6iVdYubwOz0BbkWasTqdxfDvvkosK9VeRsNfdO
 rvwypMGDV5hpfun/+cNj6OrPepemM9WdjhF/gWDbtHX5DdC8LbWXWqGMLdm+R8Aelq/9DJ
 c7UfRXtJZfF6gfbKHKiVUC18tur3QL/n9BERAzLmJnX1eTmhMxLdvPupRMpYbA6nCs5A50
 aylGlJhdMXKsO/heol7oallOclRzJ+cPFvQwcEj3UnKLnMuz/kfKxaiepFO0PJ5iYqZqES
 dPLTV/Ul12aWTXeOSqN6HUtugaxTSfi0jWky9/dLyKGWXEa7qdDWT3RqH0HKEStk8cyvj3
 /Ety1EwBJaBt9ha0jQr7JmYtPyrohzZfsShfy4UYH+AETdVNzNr3LYdXYxNzPXNR58eNoC
 7V1RZA+NE43IHGCXQT469WxHfMR+JY+h1JHdUpiThIq/iFnWidKQ+1Ik0ubIaXoi2SyxZG
 F8eNGLNDOSkf135iJiiqIokU2CnhkOF/vXs+LzTxXe7wbZSw3JwGfQC+ZdvvvGAYI+CtBk
 iTvboyFYFrpqKPIkbAD3OZ8Lo+t7JpnNebdXfm3T7noOT3joxZaNBJ+DHhiVkytXz/k3rP
 gnw08CoyWA3iN1xNsRfgy5nx1OW9HRs5u/t9PW13gZeT894BQs/PWHll1apePDWRAJUzTG
 UUa9ZPSHUKmzh2ze6t3zGYVEbkq9r4RasfaKzL1ylWwk1LQNUBSqyTOPUcKVWO4jiKn2su
 ChQL/uEF/jHWR985uN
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

Moving the MEC HPD EOP buffer from GTT to VRAM exposed its memset()
to PCI BAR mappings. A later change allowed GTT as a fallback.

Loading amdgpu with CIK enabled on a K114s MacBook Pro (M5 Pro)
with a Hawaii R9 390X over Thunderbolt 5 triggered an arm64
alignment fault on the downstream kernel. The clear issued DC ZVA
on a non-posted Device mapping:

  ESR = 0x96000061 (write, alignment fault)
  pc : __pi_memset_generic+0x16c/0x188
  lr : gfx_v7_0_mec_init+0x90/0x120 [amdgpu]
  Code: 91010108 54ffff4a 8b040108 cb050042 (d50b7428)

Check the live TTM kmap and use memset_io() on I/O memory. Keep
memset() for system memory. With the downstream fix, initialization
advanced past this clear to the UVD IB test.

Fixes: b44da694a74a ("drm/amdgpu: put HQD EOP buffers into VRAM")
Signed-off-by: Ryan Murray <ryan@aurorasilicon.org>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_object.h | 8 ++++++++
 drivers/gpu/drm/amd/amdgpu/gfx_v7_0.c      | 6 ++++--
 2 files changed, 12 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_object.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_object.h
index 33a1bfce7..594233c78 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_object.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_object.h
@@ -286,6 +286,14 @@ void amdgpu_bo_free_kernel(struct amdgpu_bo **bo, u64 *gpu_addr,
 void amdgpu_bo_free_isp_user(struct amdgpu_bo *bo);
 int amdgpu_bo_kmap(struct amdgpu_bo *bo, void **ptr);
 void *amdgpu_bo_kptr(struct amdgpu_bo *bo);
+
+static inline bool amdgpu_bo_kmap_is_iomem(struct amdgpu_bo *bo)
+{
+	bool is_iomem;
+
+	ttm_kmap_obj_virtual(&bo->kmap, &is_iomem);
+	return is_iomem;
+}
 void amdgpu_bo_kunmap(struct amdgpu_bo *bo);
 struct amdgpu_bo *amdgpu_bo_ref(struct amdgpu_bo *bo);
 void amdgpu_bo_unref(struct amdgpu_bo **bo);
diff --git a/drivers/gpu/drm/amd/amdgpu/gfx_v7_0.c b/drivers/gpu/drm/amd/amdgpu/gfx_v7_0.c
index 3c9e478d5..0df135326 100644
--- a/drivers/gpu/drm/amd/amdgpu/gfx_v7_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/gfx_v7_0.c
@@ -2749,8 +2749,10 @@ static int gfx_v7_0_mec_init(struct amdgpu_device *adev)
 		return r;
 	}
 
-	/* clear memory.  Not sure if this is required or not */
-	memset(hpd, 0, mec_hpd_size);
+	if (amdgpu_bo_kmap_is_iomem(adev->gfx.mec.hpd_eop_obj))
+		memset_io((void __iomem *)hpd, 0, mec_hpd_size);
+	else
+		memset(hpd, 0, mec_hpd_size);
 
 	amdgpu_bo_kunmap(adev->gfx.mec.hpd_eop_obj);
 	amdgpu_bo_unreserve(adev->gfx.mec.hpd_eop_obj);

-- 
2.56.1

