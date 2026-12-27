Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B695606A31F
	for <amd-gfx@archiver.kernel.org>; Sun, 27 Dec 2026 07:24:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N0dwbvrz
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0575D10E489;
	Sun, 27 Dec 2026 07:24:05 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CE08610E48F;
 Sun, 27 Dec 2026 07:23:58 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 38C9A601F6;
 Sun, 27 Dec 2026 07:23:58 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1798356237;
 b=cvD4rC/Kkbn5LSn8e/jKCIpAI+p4dXOSFnD9Ns9aJ7exxnnebaRdjonqyzpl9B06WDCo
 NbcMbCYu4H9biXxsk7vc1q70WxBaCGZV6AunpgqvmOIM7KLmwtySonxd4DT/fSlUtdVSA
 7HmKa3G7ZZ2MsjPjzFL20Yxp/VznE4bEXyrteC25uI00NcFSwTRXBm5UEtHb9bKPGDqds
 6VZmi3d2GCm23fTidX43HzyL0Dk1EQpxcf8amDIBjxqXmHPfoms4H5p3J34qxGVLYV75K
 BGhUOrEdm94WDVnFcfN8fT+bPqRzs1udQteHsY4BxTb3TeZ6YTQmNmgjBD5YUXt5EGQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1798356237;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=/qCWjhnLsKSLR6t7idGy1k4znPnJe+nMmp1j+15FCBI=;
 b=TcSFKADR0im4GDNGk/+ahtmO54ItjfQziiWpqAjIrelXNo/h0zrgLlm1HwivM/q055Pt
 rekRU2BtP/fS00mF3ufxJjKt0CuvDCw77fjeILEtqmKvNLSo12H0dkt5jzmrt3Lih/cm2
 +o/aIqdXXySNhBA95GPxGZ8DOTtS/zO/jUkO3YMqeB55XEUIL8uugyBQCXSWBaYCqpXnW
 MnTM/ZwyjYZD9UfoCTqY2rU33/d74QvqHMwrCvKiCCxrmp6uPrV0/ken76fz9XvsAQHrv
 4BG/kj6ePrQBnm+Z2L53AyeYrYSfxB+1yikz58CEBi6DpU6941vuwhrR2jGsGN/+OIQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 415AC1F000DA;
 Sun, 27 Dec 2026 07:23:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798356237;
 bh=/qCWjhnLsKSLR6t7idGy1k4znPnJe+nMmp1j+15FCBI=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=N0dwbvrzxuX1Y09/OurSGNg3gTUugqOE7QdGr1jR1E5eN0djZirJfD2bdpCPd/vPd
 tsNn994Svf4MiXY0GH2Xm99+BvRnhvoFopkRO4zvg+mvOJNS3KGcxnwu9AaHFbcPV0
 /h7OcpGh4x9GtLH7CE4ljtgbRB/KAwYuCs833kQ7MBgFY2sZzBFkwRRezSTl8nCyK+
 QH81zmF0jULHDDGN+ByqKx8bp0blu/HnbtT3wDASQRdnB4tEVP7K620zyXB2SZhLF3
 b8Sf7Y0mdBdkJd3TU10RF3QUQ4W8WwutLAJebsj5b7M45gr7zUVLXwX6DL8wu7fBM+
 LRJcPpXD1xdRA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id C1B3E57FE9;
 Sun, 27 Dec 2026 07:23:56 +0000 (UTC)
From: Dmitry Bakhmatov via B4 Relay <devnull+desmitry.gmail.com@kernel.org>
Date: Sun, 27 Dec 2026 12:23:55 +0500
Subject: [PATCH v3 1/2] drm/amd/display: Restore flip throttling with VRR
 on DCN
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261227-amdgpu-vrr-flips-v3-1-84bec8993cd8@gmail.com>
References: <20261227-amdgpu-vrr-flips-v3-0-84bec8993cd8@gmail.com>
In-Reply-To: <20261227-amdgpu-vrr-flips-v3-0-84bec8993cd8@gmail.com>
To: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>, 
 Rodrigo Siqueira <siqueira@igalia.com>, 
 Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Matthew Schwartz <matthew.schwartz@linux.dev>, 
 "Mario Limonciello (AMD)" <superm1@kernel.org>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 stable@vger.kernel.org, Dmitry Bakhmatov <desmitry@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798356235; l=4139;
 i=desmitry@gmail.com; s=20261226; h=from:subject:message-id;
 bh=3d9nMFD1Yh5QyPsie7yx39r60RAvVrIjRkuVoD6w9q4=;
 b=gwakYE6zwAj/d/8j/RPNBTf4XAGb3nT4yQ00/s38w+fK0sIkd7O+ugvj7QXCX2rgK2A2XlXfc
 +saOQCGaZazDoccx8QPb3ihR3EUy0SXijvr+Vir79HIH/2/FB3d0Kvd
X-Developer-Key: i=desmitry@gmail.com; a=ed25519;
 pk=lJv59z4AIW1AfI0D9dlxK1pliw24aDiWFTmi63+OrQI=
X-Endpoint-Received: by B4 Relay for desmitry@gmail.com/20261226 with
 auth_id=2000
X-Original-From: Dmitry Bakhmatov <desmitry@gmail.com>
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
Reply-To: desmitry@gmail.com
Sender: "amd-gfx" <amd-gfx-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Dmitry Bakhmatov <desmitry@gmail.com>

With VRR, a flip that is programmed after VUPDATE but still in the same
vblank does not end the front porch of the next frame early. It is shown
only after the longest frame of the display: after 33 ms instead of 8 ms
on a 30-120 Hz panel.

amdgpu_dm_commit_planes() knows this and waits for the end of the vblank
in last_flip_vblank. dm_pflip_high_irq() used to record that vblank, but
since the commit below it isn't registered on DCN any more. The value
stays 0, and the driver never waits.

Record the vblank in dm_crtc_high_irq_handler(), which completes the flips
on DCN now, before it wakes up anyone who waits for that vblank. Do it at
every VUPDATE and not only for a flip: one that comes right after the
display has repeated a frame by itself gets stuck in the same way.

amdgpu_dm_commit_planes() may send the event of a flip before the handler
has run, so record the vblank there as well. An immediate flip needs it,
too: it ends the front porch, and without this 473 of 600 ordinary flips
that came up to 50 us after one got stuck.

On a Radeon 880M (DCN 3.5) with a 30-120 Hz eDP panel, flips queued by a
test program 0 and 50 us after the flip event, stuck ones before: 60 and
47 of 140. After: none of 1820 with thirteen delays from 0 to 4 ms.

Fixes: 8382cd234981 ("drm/amd/display: consolidate DCN vblank/flip handling onto vupdate_no_lock")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-6
Signed-off-by: Dmitry Bakhmatov <desmitry@gmail.com>
---
 drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c     | 13 +++++++++++++
 drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_irq.c | 16 ++++++++++++++++
 2 files changed, 29 insertions(+)

diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
index ba140812fe..eda476de66 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
@@ -4565,6 +4565,19 @@ static void amdgpu_dm_commit_planes(struct drm_atomic_commit *state,
 		if ((immediate_flip || flip_latched_during_prog) &&
 		    acrtc_attach->pflip_status == AMDGPU_FLIP_SUBMITTED &&
 		    acrtc_attach->event) {
+			/*
+			 * The next flip can come as soon as the event is sent,
+			 * and the VUPDATE handler may not have run yet. An
+			 * immediate flip ends the front porch, too, and the
+			 * next one has to wait until that vblank is over. A
+			 * full update can end in the front porch of a later
+			 * frame, but by then the handler has run.
+			 */
+			if (vrr_active &&
+			    acrtc_state->update_type == UPDATE_TYPE_FAST)
+				acrtc_attach->dm_irq_params.last_flip_vblank =
+					amdgpu_get_vblank_counter_kms(pcrtc);
+
 			drm_crtc_accurate_vblank_count(&acrtc_attach->base);
 			drm_crtc_send_vblank_event(&acrtc_attach->base,
 						   acrtc_attach->event);
diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_irq.c b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_irq.c
index 58470dd5a0..4d43f6c308 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_irq.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_irq.c
@@ -2030,6 +2030,22 @@ static void dm_crtc_high_irq_handler(struct amdgpu_device *adev,
 		    "crtc:%d, vupdate-vrr:%d, planes:%d\n", acrtc->crtc_id,
 		    vrr_active, acrtc->dm_irq_params.active_planes);
 
+	/*
+	 * With VRR, a flip that is programmed after VUPDATE but in the same
+	 * vblank does not end the front porch of the next frame early, and is
+	 * shown only after the longest frame of the display. Let
+	 * amdgpu_dm_commit_planes() wait for the end of this vblank, also when
+	 * no flip has latched in it. Record it before anyone who waits for the
+	 * vblank is woken up.
+	 */
+	if (is_dcn) {
+		spin_lock_irqsave(&adev_to_drm(adev)->event_lock, flags);
+		if (acrtc->dm_irq_params.vrr_params.supported)
+			acrtc->dm_irq_params.last_flip_vblank =
+				amdgpu_get_vblank_counter_kms(&acrtc->base);
+		spin_unlock_irqrestore(&adev_to_drm(adev)->event_lock, flags);
+	}
+
 	/**
 	 * Core vblank handling.
 	 *

-- 
2.56.1


