Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A8A2606A31A
	for <amd-gfx@archiver.kernel.org>; Fri, 25 Dec 2026 08:48:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ceMPGg9l
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BAE3D10E3E5;
	Fri, 25 Dec 2026 08:48:24 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0455A10E3E5
 for <amd-gfx@lists.freedesktop.org>; Fri, 25 Dec 2026 08:48:18 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 0BA8260EE7;
 Fri, 25 Dec 2026 08:48:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A79441F000DA;
 Fri, 25 Dec 2026 08:48:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798188496;
 bh=WqZDpUHZ8GXPJD/XWUJ+KGoPIhj/g3YzViQ1BGvTwKQ=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=ceMPGg9l4uV7qa2W9qv5Ny6CLZuYprHWry1isKuLhTIGR3JEDEucxCQGodTDVFZCs
 KW49gQztaT7NI1z+w/KujsUP+hQXDVvTivoyDtfxpKS1CIZGDq4LXAcTxfiQK4SUr0
 vPeou6QJ/eIlpz/bqUIAfOdTSsDI9kkGQGaFfK7vm4VVW56WGUniaIHA9Aa57ZGG+a
 1T2jLHBce09L6qC2kXXcsFNo1bqj3gHBf6ycbuu60Zm+LQFR0eThJmRzus+IjUswiU
 zFbQ0hYzT1qQPmIMm5BKUIpQPZu1A46F/BBsoJ935fgVeRHcYf37WrXfZmJqXL2CxQ
 vRpkeXOq08Jsg==
Message-ID: <sashiko-outbox-288082@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/amdkfd: Add checkpoint callbacks for GFX12.0 MQDs
To: "Perry Yuan" <perry.yuan@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261225084018.125027-1-perry.yuan@amd.com>
References: <20261225084018.125027-1-perry.yuan@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 25 Dec 2026 08:48:16 +0000
X-BeenThere: amd-gfx@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Discussion list for AMD gfx <amd-gfx.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/amd-gfx>
List-Post: <mailto:amd-gfx@lists.freedesktop.org>
List-Help: <mailto:amd-gfx-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/amd-gfx>,
 <mailto:amd-gfx-request@lists.freedesktop.org?subject=subscribe>
Reply-To: sashiko-reviews@lists.linux.dev
Sender: "amd-gfx" <amd-gfx-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/amdkfd: inaccurate Fixes trailer citing b1f9601237d0
--

commit 5026a0273e6897311dd63dbdaeda52f2e5725b1b
Author: Perry Yuan <perry.yuan@amd.com>

> drm/amdkfd: Add checkpoint callbacks for GFX12.0 MQDs
>
> CRIU cannot dump a process that has a KFD queue on GFX12.0. The restore
> callbacks were added by "drm/amdkfd: implement restore_mqd callbacks for
> GFX12/12.1", which left checkpoint_mqd to a follow-up. GFX12.1 got its
> callbacks since, GFX12.0 did not, so AMDKFD_IOC_CRIU_OP CHECKPOINT fails:
>
>   amdgpu: Failed checkpoint queue_mqd (-95)
>   amdgpu: Failed to dump CRIU ret:-95
>
> Add checkpoint_mqd for the compute and SDMA queues, as on GFX11. The
> control stack is part of the CWSR area in user memory, which CRIU saves
> with the process, so get_checkpoint_info is not needed.
>
> Fixes: b1f9601237d0 ("drm/amdkfd: implement restore_mqd callbacks for GFX=
12/12.1")
> Signed-off-by: Perry Yuan <perry.yuan@amd.com>

[Severity: Low]
Is the Fixes tag accurate?  Commit b1f9601237d0 ("drm/amdkfd: implement
restore_mqd callbacks for GFX12/12.1") only added restore_mqd and deferred
checkpoint_mqd to a follow-up.

The checkpoint_mqd callbacks have been missing since commit 48f0bdf4e38e
("drm/amdkfd: Added MQD manager files for GFX12.") added
kfd_mqd_manager_v12.c.  Should this either cite:

  Fixes: 48f0bdf4e38e ("drm/amdkfd: Added MQD manager files for GFX12.")

or drop the Fixes tag if this is feature completion?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225084018.1250=
27-1-perry.yuan@amd.com?part=3D1
