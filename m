Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BB8E606A68F
	for <amd-gfx@archiver.kernel.org>; Fri, 18 Dec 2026 01:10:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CuW2gafJ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DA8C610F0D9;
	Fri, 18 Dec 2026 01:10:30 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D34A910EAEC;
 Fri, 18 Dec 2026 01:10:24 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 9B6E245A39;
 Fri, 18 Dec 2026 01:10:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CBF591F000D9;
 Fri, 18 Dec 2026 01:10:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797556224;
 bh=qho6a7QjSBwnsZNk2hUpQ4yGrNx4Mn9hVPF07CFgLCo=;
 h=From:To:Cc:Subject:Date;
 b=CuW2gafJXtSqvGboy2Ka9W7hP3wSIvInWU28DiC+w++zKHwmVmO35qZvc1ZweDl7b
 uOx/Q/jj0Pj6ZS7567kKU9CHBRObmY1C/6BeBmaeNU7LZcurSkFg0qxMZdCB3DOJIf
 gmbh8qmAPySFCRJ5AIUEa6sYw9fEvQvVuhftCg905WyuOYW4FJhuoasW4Yt6IC5aHS
 ZgNMobX2+fqLTAb0Hy62oePfEaRMOxfrXXrwoQjd9nMM4tsGnakKk7NEsT9+BcS4nc
 40MDE/r27dUD+pJ8xNmjSuykw9lhFTE2+jG1zNUjN1o9JEh2TbJ4Q3no9CVstMhaiv
 5r7uBuWgghuGQ==
From: Sasha Levin <sashal@kernel.org>
To: Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>
Cc: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org
Subject: [PATCH] drm/amdgpu: release the reset lock when PCI error recovery
 fails
Date: Thu, 17 Dec 2026 20:10:22 -0500
Message-ID: <20261218011022.1678642-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
Sender: "amd-gfx" <amd-gfx-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When amdgpu_pci_error_detected() votes PCI_ERS_RESULT_NEED_RESET for a
frozen PCI channel, it has taken the reset domain lock for writing,
which also sets in_gpu_reset, halted the device and set
pcie_reset_ctx.reset_prepared. The lock is released by
amdgpu_pci_slot_reset() when the reset fails and by amdgpu_pci_resume()
after a successful recovery.

pcie_do_recovery() does not call resume() when the recovery fails, and
it does not call slot_reset() either when the reset of the port fails
or when another device below the port, other than a bridge, has no
driver or no error_detected() callback, for example the HDMI audio
function of the GPU, which is driven by snd_hda_intel. The PCI core then
calls error_detected() with pci_channel_io_perm_failure, and amdgpu
returns PCI_ERS_RESULT_DISCONNECT without releasing anything.

The reset domain then stays locked for writing and in_gpu_reset stays
set. A later GPU recovery on that reset domain blocks in down_write()
while the GPUs still respond on the bus, the next frozen PCI error of
the device blocks in amdgpu_pci_error_detected() with the device lock
held, and readers of the lock, such as the AMDGPU_INFO_READ_MMR_REG
query, block in down_read(). The devices of an XGMI hive share one reset
domain, so all GPUs of the hive are affected.

In the pci_channel_io_perm_failure case, release the reset domain lock
and clear reset_prepared when error_detected() prepared the device and
the lock is still held, as amdgpu_pci_slot_reset() does when the reset
fails. The device, and with it the other devices of its XGMI hive, stay
halted, as after a failed slot_reset().

Found while reviewing a fix for a report from slockdep.

Fixes: c9a6b82f45e2 ("drm/amdgpu: Implement DPC recovery")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_device.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
index 487961995ae95..8b05b1df4ac73 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
@@ -6303,6 +6303,14 @@ pci_ers_result_t amdgpu_pci_error_detected(struct pci_dev *pdev, pci_channel_sta
 	case pci_channel_io_perm_failure:
 		/* Permanent error, prepare for device removal */
 		dev_info(adev->dev, "pci_channel_io_perm_failure: state(%d)!!\n", state);
+		/*
+		 * Still set if the recovery failed and neither slot_reset() nor
+		 * resume() released the reset lock taken in the frozen case.
+		 */
+		if (adev->pcie_reset_ctx.reset_prepared) {
+			amdgpu_device_unlock_reset_domain(adev->reset_domain);
+			adev->pcie_reset_ctx.reset_prepared = false;
+		}
 		return PCI_ERS_RESULT_DISCONNECT;
 	}
 
-- 
2.53.0

