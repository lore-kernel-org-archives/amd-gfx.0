Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56F3C606A32F
	for <amd-gfx@archiver.kernel.org>; Sat, 19 Dec 2026 11:36:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=myfqYg32
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E48AC10F26B;
	Sat, 19 Dec 2026 11:36:33 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1D61410F23A;
 Sat, 19 Dec 2026 11:36:28 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id EAD4760214;
 Sat, 19 Dec 2026 11:36:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B10C71F000D9;
 Sat, 19 Dec 2026 11:36:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797680186;
 bh=x+8o6UHSKL26K/MU3yZk2EZH/V2VoWTB4y830kf6dR0=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=myfqYg32y13P3GIYEnlh+CN9JKunEmYwy3d0Cw+qFl0B3lBai26h2OVtsFyfZIN3o
 E/sAfk0LdRDiq2xj8zTOKS/i+a4aw7WqIKZPwQiRN0YpEaeTmn+v7EfREeULmNYSiV
 f/Ygwg22pz7gNl3hqcz9ggvETDVop3MZOSY+AnngevDBnTW5BJ/R8WxIvhB3flawck
 Y+zYXcEU/O55GNLzKHkTmjqUslPAAvhfJWcl801vU783rR7fz7+AytVdeYZC9aO+1b
 TB4hDWi3zRtFoPsbRRdN1CbWLGNbogmOgz8YliqcheiK3V5XcEKtPpZy8gm5Prj83w
 DwZhNqTuvNn/A==
From: Sasha Levin <sashal@kernel.org>
To: Alex Deucher <alexander.deucher@amd.com>,
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
Cc: Lijo Lazar <lijo.lazar@amd.com>, Ce Sun <cesun102@amd.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 sashiko-reviews@lists.linux.dev
Subject: Re: [PATCH v2] drm/amdgpu: release the reset lock when PCI error
 recovery fails
Date: Sat, 19 Dec 2026 06:36:24 -0500
Message-ID: <20261219113624.1532258-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-278258@kernel.org>
References: <20261218164728.3543810-1-sashal@kernel.org>
 <sashiko-outbox-278258@kernel.org>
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 18, 2026 at 05:04:19PM +0000, sashiko-bot@kernel.org wrote:
> Can a subsequent amdgpu_device_gpu_recover() clear adev->no_hw_access
> and issue MMIO to the unconfigured device?
> [...]
> On non-mode1 paths, amdgpu_device_reinit_after_reset() also clears
> no_hw_access via amdgpu_reset_set_dpc_status(tmp_adev, false) before
> amdgpu_device_asic_init().

Yes, and releasing the lock is not enough on its own.

The leak is real: when PCI recovery fails after the frozen case, for
example because the HDMI audio function has no error handler,
perm_failure returns with the reset domain lock still held. But once the
lock is free, a mode1 reset and the reinit after a fatal error on an
XGMI hive peer both clear no_hw_access and touch a function whose config
space was never restored.

How would you like a device whose PCI recovery failed to be left? Please
drop v2.

-- 
Thanks,
Sasha
