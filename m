Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B9FB606A33C
	for <amd-gfx@archiver.kernel.org>; Fri, 18 Dec 2026 16:51:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dm/H+8aN
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1DB161138D5;
	Fri, 18 Dec 2026 16:50:57 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E1E491138C7;
 Fri, 18 Dec 2026 16:47:30 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id B13934426A;
 Fri, 18 Dec 2026 16:47:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EDB1E1F000DB;
 Fri, 18 Dec 2026 16:47:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797612450;
 bh=+5OBU6x7j0VP39CbUdzjzrPabQX/hV5I7kSlTG67auE=;
 h=From:To:Cc:Subject:Date;
 b=dm/H+8aNW+IIlfWhsfIuzeJ1YlcqhuGY+bgURXvxHtQ+lKZL9R0m+Qnh/EXthZSTK
 08O2wbIS0ay6sL9gud+WftHH77WTxC3fNHupsc+uhzH3TFtyZgfikaHbxZ7UPZ2PRX
 FWoPnABu3hA6vOoYdiADZo9M3s24FlqotV8JHLA5ag76MDBZ/GRNyYVO75kNIwXfdI
 Fc8HLX/NPiuqH3flp36ISND12wVv5ikBZ94sOd6hQrqlAm1DHSn37J0bQBq32LjmdZ
 N+YHRLiWYoen7j77eqhoB7Qi/nlr2sAMiXEMgr1Q4/MNqdo13Y8kZWzSdjkCsaEqv5
 lVf2KzI4L2FYg==
From: Sasha Levin <sashal@kernel.org>
To: Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>
Cc: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org
Subject: [PATCH v2] drm/amdgpu: release the reset lock when PCI error recovery
 fails
Date: Fri, 18 Dec 2026 11:47:28 -0500
Message-ID: <20261218164728.3543810-1-sashal@kernel.org>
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When PCI error recovery fails and neither amdgpu_pci_slot_reset() nor
amdgpu_pci_resume() releases the reset domain lock taken in the frozen
case, for example because the GPU's HDMI audio function has no error
handler, the perm_failure case returns with the lock still held. GPU
recovery, the next frozen PCI error and readers of the lock then block.

Set no_hw_access and release the lock there, since the config space of
the device may not have been restored.

Found while reviewing a fix for a report from slockdep.

Fixes: c9a6b82f45e2 ("drm/amdgpu: Implement DPC recovery")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
v2: set no_hw_access before releasing the lock; shorter message.
v1: https://lore.kernel.org/all/20261218011022.1678642-1-sashal@kernel.org/

 drivers/gpu/drm/amd/amdgpu/amdgpu_device.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
index 487961995ae95..51edffc308f99 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
@@ -6303,6 +6303,15 @@ pci_ers_result_t amdgpu_pci_error_detected(struct pci_dev *pdev, pci_channel_sta
 	case pci_channel_io_perm_failure:
 		/* Permanent error, prepare for device removal */
 		dev_info(adev->dev, "pci_channel_io_perm_failure: state(%d)!!\n", state);
+		/*
+		 * Still set if the recovery failed and neither slot_reset() nor
+		 * resume() released the reset lock taken in the frozen case.
+		 */
+		if (adev->pcie_reset_ctx.reset_prepared) {
+			adev->no_hw_access = true;
+			amdgpu_device_unlock_reset_domain(adev->reset_domain);
+			adev->pcie_reset_ctx.reset_prepared = false;
+		}
 		return PCI_ERS_RESULT_DISCONNECT;
 	}
 
-- 
2.53.0

