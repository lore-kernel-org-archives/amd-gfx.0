Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32C2E606A31F
	for <amd-gfx@archiver.kernel.org>; Mon, 28 Dec 2026 15:29:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YWgkNayT
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BF59710EF43;
	Mon, 28 Dec 2026 15:29:06 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 59A0810EF43
 for <amd-gfx@lists.freedesktop.org>; Mon, 28 Dec 2026 15:29:00 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 696E760123;
 Mon, 28 Dec 2026 15:28:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AC0FD1F000D9;
 Mon, 28 Dec 2026 15:28:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798471739;
 bh=mgY2kft87jHARURoib592y1umwqxPIAWBynqFQl9cZE=;
 h=From:Date:Subject:To:Cc;
 b=YWgkNayT5Owc13gwzrcls1lxC82JBVeYjaFG5UvsagKji7c0ovZNu7G+Ho5fPfywx
 TNpbad4g1scQqj0brMAC8mFEH/22gh/YwCmkVDxklzALn+XXlq4AOoKe6970d65Mmd
 kIVZORm9G6Fdoxkhn8UUJroKuRrve9+ZFW3bZVZAzlfolZHA6ztjk55g/BVDE/h30G
 xZAKOLFQPrQM/VyzHBRdjmhh8onpwuicBEDRH7+XfzkyrCqHlyETYqxgt6PrSmUbXz
 iqtZcV0P0CEBsVOLXYByRNma8IGC18bO0vQOm46GiV1g7i+28/ShWvTiJ3d+rs0gRa
 52MUVoD9dH75g==
From: Mario Limonciello <superm1@kernel.org>
Date: Mon, 28 Dec 2026 09:28:54 -0600
Subject: [PATCH] drm/amdgpu: Add PCIe Gen 6 speed recognition
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261228-fdo-6368-v1-1-0a6e5da79842@kernel.org>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ5AMBCF4avIrDVhqiWuIhbUlLFAWkTSuLti+
 SX/ewE8OSYPdRLA0cme1yUiTxMwU7eMJHiIBsxQ54iVsMMqtNSV6G2hyEqJmSoh5psjy9d31bS
 //dHPZPZ3D/f9ABfqqWFsAAAA
X-Change-ID: 20261228-fdo-6368-bf45ef332057
To: Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 Kenneth Feng <kenneth.feng@amd.com>
Cc: amd-gfx@lists.freedesktop.org, Mario Limonciello <superm1@kernel.org>
X-Mailer: b4 0.16.0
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
X-Spam-Status: No, score=-19.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When an AMD GPU is attached to a PCIe 6.0 root port (such as QEMU's
pcie-root-port advertising 64.0 GT/s), amdgpu_device_get_pcie_info()
fails to match PCIE_SPEED_64_0GT in its exact equality chain up to
PCIE_SPEED_32_0GT and falls back to CAIL_PCIE_LINK_SPEED_SUPPORT_GEN1.

Add CAIL_PCIE_LINK_SPEED_SUPPORT_GEN6 and
CAIL_ASIC_PCIE_LINK_SPEED_SUPPORT_GEN6 flags and handle PCIE_SPEED_64_0GT
in amdgpu_device_get_pcie_info(). Use >= threshold checks (after handling
PCI_SPEED_UNKNOWN) so future higher enum pci_bus_speed values also set
all supported lower gens instead of falling back to Gen 1.

Also handle Gen 6 in the KFD PCIe bandwidth calculation and swsmu
helpers so platforms advertising Gen 6 report accurate capabilities
instead of zero or invalid indices.

Closes: https://gitlab.freedesktop.org/drm/amd/-/work_items/6368
Signed-off-by: Mario Limonciello <superm1@kernel.org>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd.c |  3 ++
 drivers/gpu/drm/amd/amdgpu/amdgpu_device.c | 63 +++++++++++-------------------
 drivers/gpu/drm/amd/include/amd_pcie.h     |  2 +
 drivers/gpu/drm/amd/pm/swsmu/amdgpu_smu.c  |  6 ++-
 drivers/gpu/drm/amd/pm/swsmu/smu_cmn.c     |  2 +-
 5 files changed, 32 insertions(+), 44 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd.c
index 816d8817f0b2f..821d9f2ae4625 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd.c
@@ -680,6 +680,9 @@ int amdgpu_amdkfd_get_pcie_bandwidth_mbytes(struct amdgpu_device *adev, bool is_
 	case CAIL_PCIE_LINK_SPEED_SUPPORT_GEN5:
 		gen_speed_mbits_factor = 32000;
 		break;
+	case CAIL_PCIE_LINK_SPEED_SUPPORT_GEN6:
+		gen_speed_mbits_factor = 64000;
+		break;
 	}
 
 	return (num_lanes_factor * gen_speed_mbits_factor)/BITS_PER_BYTE;
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
index d7640da9f6de0..8e62c58c46f4c 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
@@ -5961,53 +5961,34 @@ static void amdgpu_device_get_pcie_info(struct amdgpu_device *adev)
 						  CAIL_ASIC_PCIE_LINK_SPEED_SUPPORT_GEN2 |
 						  CAIL_ASIC_PCIE_LINK_SPEED_SUPPORT_GEN3);
 		} else {
-			if (speed_cap == PCIE_SPEED_32_0GT)
-				adev->pm.pcie_gen_mask |= (CAIL_ASIC_PCIE_LINK_SPEED_SUPPORT_GEN1 |
-							  CAIL_ASIC_PCIE_LINK_SPEED_SUPPORT_GEN2 |
-							  CAIL_ASIC_PCIE_LINK_SPEED_SUPPORT_GEN3 |
-							  CAIL_ASIC_PCIE_LINK_SPEED_SUPPORT_GEN4 |
-							  CAIL_ASIC_PCIE_LINK_SPEED_SUPPORT_GEN5);
-			else if (speed_cap == PCIE_SPEED_16_0GT)
-				adev->pm.pcie_gen_mask |= (CAIL_ASIC_PCIE_LINK_SPEED_SUPPORT_GEN1 |
-							  CAIL_ASIC_PCIE_LINK_SPEED_SUPPORT_GEN2 |
-							  CAIL_ASIC_PCIE_LINK_SPEED_SUPPORT_GEN3 |
-							  CAIL_ASIC_PCIE_LINK_SPEED_SUPPORT_GEN4);
-			else if (speed_cap == PCIE_SPEED_8_0GT)
-				adev->pm.pcie_gen_mask |= (CAIL_ASIC_PCIE_LINK_SPEED_SUPPORT_GEN1 |
-							  CAIL_ASIC_PCIE_LINK_SPEED_SUPPORT_GEN2 |
-							  CAIL_ASIC_PCIE_LINK_SPEED_SUPPORT_GEN3);
-			else if (speed_cap == PCIE_SPEED_5_0GT)
-				adev->pm.pcie_gen_mask |= (CAIL_ASIC_PCIE_LINK_SPEED_SUPPORT_GEN1 |
-							  CAIL_ASIC_PCIE_LINK_SPEED_SUPPORT_GEN2);
-			else
-				adev->pm.pcie_gen_mask |= CAIL_ASIC_PCIE_LINK_SPEED_SUPPORT_GEN1;
+			if (speed_cap >= PCIE_SPEED_64_0GT)
+				adev->pm.pcie_gen_mask |= CAIL_ASIC_PCIE_LINK_SPEED_SUPPORT_GEN6;
+			if (speed_cap >= PCIE_SPEED_32_0GT)
+				adev->pm.pcie_gen_mask |= CAIL_ASIC_PCIE_LINK_SPEED_SUPPORT_GEN5;
+			if (speed_cap >= PCIE_SPEED_16_0GT)
+				adev->pm.pcie_gen_mask |= CAIL_ASIC_PCIE_LINK_SPEED_SUPPORT_GEN4;
+			if (speed_cap >= PCIE_SPEED_8_0GT)
+				adev->pm.pcie_gen_mask |= CAIL_ASIC_PCIE_LINK_SPEED_SUPPORT_GEN3;
+			if (speed_cap >= PCIE_SPEED_5_0GT)
+				adev->pm.pcie_gen_mask |= CAIL_ASIC_PCIE_LINK_SPEED_SUPPORT_GEN2;
+			adev->pm.pcie_gen_mask |= CAIL_ASIC_PCIE_LINK_SPEED_SUPPORT_GEN1;
 		}
 		/* platform caps */
 		if (platform_speed_cap == PCI_SPEED_UNKNOWN) {
 			adev->pm.pcie_gen_mask |= (CAIL_PCIE_LINK_SPEED_SUPPORT_GEN1 |
 						   CAIL_PCIE_LINK_SPEED_SUPPORT_GEN2);
 		} else {
-			if (platform_speed_cap == PCIE_SPEED_32_0GT)
-				adev->pm.pcie_gen_mask |= (CAIL_PCIE_LINK_SPEED_SUPPORT_GEN1 |
-							   CAIL_PCIE_LINK_SPEED_SUPPORT_GEN2 |
-							   CAIL_PCIE_LINK_SPEED_SUPPORT_GEN3 |
-							   CAIL_PCIE_LINK_SPEED_SUPPORT_GEN4 |
-							   CAIL_PCIE_LINK_SPEED_SUPPORT_GEN5);
-			else if (platform_speed_cap == PCIE_SPEED_16_0GT)
-				adev->pm.pcie_gen_mask |= (CAIL_PCIE_LINK_SPEED_SUPPORT_GEN1 |
-							   CAIL_PCIE_LINK_SPEED_SUPPORT_GEN2 |
-							   CAIL_PCIE_LINK_SPEED_SUPPORT_GEN3 |
-							   CAIL_PCIE_LINK_SPEED_SUPPORT_GEN4);
-			else if (platform_speed_cap == PCIE_SPEED_8_0GT)
-				adev->pm.pcie_gen_mask |= (CAIL_PCIE_LINK_SPEED_SUPPORT_GEN1 |
-							   CAIL_PCIE_LINK_SPEED_SUPPORT_GEN2 |
-							   CAIL_PCIE_LINK_SPEED_SUPPORT_GEN3);
-			else if (platform_speed_cap == PCIE_SPEED_5_0GT)
-				adev->pm.pcie_gen_mask |= (CAIL_PCIE_LINK_SPEED_SUPPORT_GEN1 |
-							   CAIL_PCIE_LINK_SPEED_SUPPORT_GEN2);
-			else
-				adev->pm.pcie_gen_mask |= CAIL_PCIE_LINK_SPEED_SUPPORT_GEN1;
-
+			if (platform_speed_cap >= PCIE_SPEED_64_0GT)
+				adev->pm.pcie_gen_mask |= CAIL_PCIE_LINK_SPEED_SUPPORT_GEN6;
+			if (platform_speed_cap >= PCIE_SPEED_32_0GT)
+				adev->pm.pcie_gen_mask |= CAIL_PCIE_LINK_SPEED_SUPPORT_GEN5;
+			if (platform_speed_cap >= PCIE_SPEED_16_0GT)
+				adev->pm.pcie_gen_mask |= CAIL_PCIE_LINK_SPEED_SUPPORT_GEN4;
+			if (platform_speed_cap >= PCIE_SPEED_8_0GT)
+				adev->pm.pcie_gen_mask |= CAIL_PCIE_LINK_SPEED_SUPPORT_GEN3;
+			if (platform_speed_cap >= PCIE_SPEED_5_0GT)
+				adev->pm.pcie_gen_mask |= CAIL_PCIE_LINK_SPEED_SUPPORT_GEN2;
+			adev->pm.pcie_gen_mask |= CAIL_PCIE_LINK_SPEED_SUPPORT_GEN1;
 		}
 	}
 	if (adev->pm.pcie_mlw_mask == 0) {
diff --git a/drivers/gpu/drm/amd/include/amd_pcie.h b/drivers/gpu/drm/amd/include/amd_pcie.h
index a08611cb80411..f0fb1cf5198fe 100644
--- a/drivers/gpu/drm/amd/include/amd_pcie.h
+++ b/drivers/gpu/drm/amd/include/amd_pcie.h
@@ -29,6 +29,7 @@
 #define CAIL_PCIE_LINK_SPEED_SUPPORT_GEN3        0x00040000
 #define CAIL_PCIE_LINK_SPEED_SUPPORT_GEN4        0x00080000
 #define CAIL_PCIE_LINK_SPEED_SUPPORT_GEN5        0x00100000
+#define CAIL_PCIE_LINK_SPEED_SUPPORT_GEN6        0x00200000
 #define CAIL_PCIE_LINK_SPEED_SUPPORT_MASK        0xFFFF0000
 #define CAIL_PCIE_LINK_SPEED_SUPPORT_SHIFT       16
 
@@ -38,6 +39,7 @@
 #define CAIL_ASIC_PCIE_LINK_SPEED_SUPPORT_GEN3   0x00000004
 #define CAIL_ASIC_PCIE_LINK_SPEED_SUPPORT_GEN4   0x00000008
 #define CAIL_ASIC_PCIE_LINK_SPEED_SUPPORT_GEN5   0x00000010
+#define CAIL_ASIC_PCIE_LINK_SPEED_SUPPORT_GEN6   0x00000020
 #define CAIL_ASIC_PCIE_LINK_SPEED_SUPPORT_MASK   0x0000FFFF
 #define CAIL_ASIC_PCIE_LINK_SPEED_SUPPORT_SHIFT  0
 
diff --git a/drivers/gpu/drm/amd/pm/swsmu/amdgpu_smu.c b/drivers/gpu/drm/amd/pm/swsmu/amdgpu_smu.c
index 683862ba82d44..2bc51afce77a9 100644
--- a/drivers/gpu/drm/amd/pm/swsmu/amdgpu_smu.c
+++ b/drivers/gpu/drm/amd/pm/swsmu/amdgpu_smu.c
@@ -1823,7 +1823,9 @@ static int smu_smc_hw_setup(struct smu_context *smu)
 		}
 	}
 
-	if (adev->pm.pcie_gen_mask & CAIL_PCIE_LINK_SPEED_SUPPORT_GEN5)
+	if (adev->pm.pcie_gen_mask & CAIL_PCIE_LINK_SPEED_SUPPORT_GEN6)
+		pcie_gen = 5;
+	else if (adev->pm.pcie_gen_mask & CAIL_PCIE_LINK_SPEED_SUPPORT_GEN5)
 		pcie_gen = 4;
 	else if (adev->pm.pcie_gen_mask & CAIL_PCIE_LINK_SPEED_SUPPORT_GEN4)
 		pcie_gen = 3;
@@ -1835,7 +1837,7 @@ static int smu_smc_hw_setup(struct smu_context *smu)
 		pcie_gen = 0;
 
 	/* Bit 31:16: LCLK DPM level. 0 is DPM0, and 1 is DPM1
-	 * Bit 15:8:  PCIE GEN, 0 to 3 corresponds to GEN1 to GEN4
+	 * Bit 15:8:  PCIE GEN, 0 to 5 corresponds to GEN1 to GEN6
 	 * Bit 7:0:   PCIE lane width, 1 to 7 corresponds is x1 to x32
 	 */
 	if (adev->pm.pcie_mlw_mask & CAIL_PCIE_LINK_WIDTH_SUPPORT_X32)
diff --git a/drivers/gpu/drm/amd/pm/swsmu/smu_cmn.c b/drivers/gpu/drm/amd/pm/swsmu/smu_cmn.c
index 2bd3ea17e7897..7871b4fac89f0 100644
--- a/drivers/gpu/drm/amd/pm/swsmu/smu_cmn.c
+++ b/drivers/gpu/drm/amd/pm/swsmu/smu_cmn.c
@@ -1500,7 +1500,7 @@ int smu_cmn_dpm_pcie_gen_idx(int gen)
 	int ret;
 
 	switch (gen) {
-	case 1 ... 5:
+	case 1 ... 6:
 		ret = gen - 1;
 		break;
 	default:

---
base-commit: 75a5e1b6b3661c3f946885d01eebeb6b031035ef
change-id: 20261228-fdo-6368-bf45ef332057

Best regards,
--  
Mario Limonciello <superm1@kernel.org>

