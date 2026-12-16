Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9FAB606A31D
	for <amd-gfx@archiver.kernel.org>; Wed, 16 Dec 2026 14:26:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J3EwGCXd
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5074311299A;
	Wed, 16 Dec 2026 14:26:43 +0000 (UTC)
Received: from mail-qt1-f180.google.com (mail-qt1-f180.google.com
 [209.85.160.180])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 27C26112943
 for <amd-gfx@lists.freedesktop.org>; Wed, 16 Dec 2026 13:59:47 +0000 (UTC)
Received: by mail-qt1-f180.google.com with SMTP id
 d75a77b69052e-55ece5e9717so499031cf.1
 for <amd-gfx@lists.freedesktop.org>; Wed, 16 Dec 2026 05:59:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797429586; x=1798034386; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=c3sHK6Oc0AHDwgP0TwvUQnTsKeLem/6re5Ae5BkKDys=;
 b=J3EwGCXdZjTwCfkqxmb9P5idm6ZCTb1DuDEK1EvEkNsOCMIyzbYiAqi9Li98YJx/v7
 MvpNyQi0TiGawT5GOUcIpDJACw76wh3ywnbnQ0rbv/ScOjA+5aD9bFNIg/q4hGWPa4bw
 HabUhuM0tBthBR6RjdFtVtsbAJTf7ZkQ6DzSlSAoLJiv5fcv6q6cwdX0isSKpUocntva
 Z+2UBQMeEWO0KiEYYb9q9YWb0jQjgcs5wnOswc6OCTK+bnq/nH4b/Xz5RtmZBho+Z7iV
 4yBrz4Llc/WA9dMuFBR2dRaVxpOoyTSloixt3kF9/nvh1Tk7i96WC0Gw1YdAn4PB/ZFk
 85yw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797429586; x=1798034386;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=c3sHK6Oc0AHDwgP0TwvUQnTsKeLem/6re5Ae5BkKDys=;
 b=HAhdd6YO59IdPeu2MTrQiQr4jCOGffSYF7au7nioOY/6rEIDHMb6K+7gV3DEndhqqP
 TEb1frKzK606vPEJYZVnT5VN17TPHQvHWLrROBzJ2zcmhDq87JwJVS64/TIED0xcLkZ+
 I4hIVgc1/tDHpexHuuPxiDlsRlcG1h6M8k4QlIeZAw7FvNOfIoqhk7sJzD6vuplBcgKh
 X27+nI6gcYkVI6N6Gl4UlM6WkKVYqePrN2XDNFalUyVt2va0tbKtmZd+reRNQTZXwI92
 dNWMsbhgXhQIwzd6bKjfPxmbrpOimoAVoYCuDnP0q+db7HQuM/MIxMH+yXCFYcBvf5s4
 ikPw==
X-Forwarded-Encrypted: i=1;
 AL+hErGd5SlHQIGbv1b0OVZDKb1gw7sf3UeUFTkqtiysqnDELI7tMHzJCIRW+148BzPxfIEtE837pc0y@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFGKDO9ZM4c7QIfHT2iGgCIvHj3GvGi5pLsDqEZKys1/3YhYzie
 pE9vddozBI/DkoYDnR7Mc3aOnaaVs8B7k0WVp0MXHyIGHw03tcCAOANQ
X-Gm-Gg: AZFdTZchr5nUHssSclGAIw6xoXM0AfDuKECmeF5QwAOQ35Or3aWeySbuigPWtSFxAMv
 3jlRDfuE8kIiIiV7Ie7CUbEqntXzJzIM78RfywyOYDHztg2LLrkTcQlTA6xeezubd634hKcmADe
 LaaYRoiR9FNtdZodOVVrisMDXQxj9LenkqbrrucsJ2fR2RIMjcQxNTwh6Yf7K0ayixxx1Gi0s+G
 y8FlHT7qos59eoUD/kZeLf+cD/9Nlb2Jvcago3btNp3CHdEhV3KV9XkaBcKZwaHAUouDiKM0000
 4c4+RfiAAnD48vKmQkZsKkH6NRAh/4Q9gpRSFlZOWAZ2WpMAdLwItHEfDGhouZy5IPfn8HfcKyH
 se+I1A2iDTTMGBRIbcRyUGym101fUeQS1DdglwANLQC8sfEmf0xsABRDs6Hrivj2HTCiexKpTNK
 C1ynjLJHa9bENz2fRuYmm+AmESdiNONnz/ywzoOgZx1TRGAspuQizQxpRkZ1/3q/+5/tyHSaSWi
 VXXOWoCe5cvy9/lHQ8pLzULX485tbxmH+dHzujBigTFaCi7UxFq4w+3wgCF4CB0IQeAS1bVK4fH
 l/pT05hwtOUrl961qTITECjfM99yg7+QBKRC0Q7LnsSaw9vNDUpTMK8kg/PpAVxYZHyeixy4I4s
 UsTfIcDSH5AS6meCkMXSzKy12jYOvk3MWSfE6YNxw7HciF0GKMRdKJvPoIv+E31xmg2W8/w==
X-Received: by 2002:a05:622a:30a:b0:560:48fb:8c8 with SMTP id
 d75a77b69052e-56048fb8b32mr37201cf.1.1797429585946; 
 Wed, 16 Dec 2026 05:59:45 -0800 (PST)
Received: from server01.dyck.services
 (hlfxns016cw-156-57-141-101.dhcp-dynamic.fibreop.ns.bellaliant.net.
 [156.57.141.101]) by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-5603e08703asm19696581cf.5.2026.12.16.05.59.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 05:59:45 -0800 (PST)
From: Aaron Dyck <aaron.p.dyck@gmail.com>
To: alexander.deucher@amd.com, christian.koenig@amd.com,
 amd-gfx@lists.freedesktop.org
Cc: harry.wentland@amd.com, sunpeng.li@amd.com, siqueira@igalia.com,
 dri-devel@lists.freedesktop.org, Aaron Dyck <aaron.p.dyck@gmail.com>
Subject: [RFC PATCH 1/3] drm/amdgpu: clear asic_reset_res when a GPU reset
 fails
Date: Wed, 16 Dec 2026 09:59:39 -0400
Message-ID: <20261216135941.1116114-2-aaron.p.dyck@gmail.com>
X-Mailer: git-send-email 2.52.1
In-Reply-To: <20261216135941.1116114-1-aaron.p.dyck@gmail.com>
References: <20261216135941.1116114-1-aaron.p.dyck@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Wed, 16 Dec 2026 14:26:36 +0000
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

amdgpu_device_asic_reset() and amdgpu_device_reinit_after_reset() store
the error of a failed reset in adev->asic_reset_res for each device. The
field is cleared only in amdgpu_device_sched_resume(). When the ASIC reset
fails, amdgpu_device_gpu_recover() goes to reset_unlock without calling
amdgpu_device_sched_resume(), so the field keeps the error.

The next recovery of the device then reaches amdgpu_device_sched_resume()
with the stale value. The function logs "GPU reset(...) failed", returns
the old error, and sets reset_res to it, even when that recovery's reset
succeeded.

Clear asic_reset_res for each device of the reset domain on the failure
path, before the reset lock is released.

Testing: RHEL 9 backport of this series (5.14.0-741.29.1.el9_9), not
mainline, on a Ryzen 5 7600X (Raphael iGPU, VCN 3.1.2) with an RX 5700
XT dGPU. A test-only patch skipped the per-ring reset, so a full MODE2
reset ran and failed on the hardware (vcn_dec_0 ring test, -110).
The machine was then suspended to RAM and resumed, which power-cycles
the VCN, and a recovery was started through debugfs. Without this patch
(patches 2 and 3 only), that reset worked but the recovery logged
"GPU reset(2) failed with error -110" and returned -110 (3 of 3 runs).
With this patch the recovery logged "GPU reset(2) succeeded!" and
returned 0 (3 of 3). S3 is only the means of making the later reset
succeed. On v7.0 the series compiles with DRM_AMD_DC on and off; it was
not run there.

Signed-off-by: Aaron Dyck <aaron.p.dyck@gmail.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_device.c | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
index 6d8531f9b..01096b69a 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
@@ -6452,6 +6452,19 @@ static int amdgpu_device_sched_resume(struct list_head *device_list,
 	return r;
 }
 
+/*
+ * amdgpu_device_sched_resume() clears asic_reset_res, but it is not called
+ * when the ASIC reset fails. Clear the field here so that the next reset
+ * does not report this failure.
+ */
+static void amdgpu_device_clear_asic_reset_res(struct list_head *device_list)
+{
+	struct amdgpu_device *tmp_adev = NULL;
+
+	list_for_each_entry(tmp_adev, device_list, reset_list)
+		tmp_adev->asic_reset_res = 0;
+}
+
 static void amdgpu_device_gpu_resume(struct amdgpu_device *adev,
 			      struct list_head *device_list,
 			      bool   need_emergency_restart)
@@ -6587,6 +6600,8 @@ int amdgpu_device_gpu_recover(struct amdgpu_device *adev,
 skip_sched_resume:
 	amdgpu_device_gpu_resume(adev, &device_list, need_emergency_restart);
 reset_unlock:
+	if (r)
+		amdgpu_device_clear_asic_reset_res(&device_list);
 	amdgpu_device_recovery_put_reset_lock(adev, &device_list);
 	amdgpu_ras_post_reset(adev, &device_list);
 end_reset:
-- 
2.52.0

