Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1610606A31D
	for <amd-gfx@archiver.kernel.org>; Thu, 17 Dec 2026 06:58:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KLYSJ9Vo
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 684C310E407;
	Thu, 17 Dec 2026 06:58:39 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E4B9110E407
 for <amd-gfx@lists.freedesktop.org>; Thu, 17 Dec 2026 06:58:32 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id BE33944150;
 Thu, 17 Dec 2026 06:58:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8E55D1F00936;
 Thu, 17 Dec 2026 06:58:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797490712;
 bh=aUoSD1V0aShdZ+iikAhZMlsyL99ABjAjjMwvZCmthPg=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=KLYSJ9VoW6xLn7uZwUbQS1KKhSviqVKAHh6zmTWllTHSHcMUEg0hqo8KtPlhGYHdC
 o1zRtsjqV6bXdN1RCtGVQaChkgIAjdGLq0bjqJj80uHYZmMQv8AwnC/cKzY4bbXbOV
 /uMCuzLp35A/tn7CHaDK5WLkopeGlcc7DJ1H9CV+ZaxOgjLdphHK8xjoB97E6r8gnC
 FwJ2WKz7XMItMADKsUT6L0ZVo0UMakAo6STCag1FtAQfXozeZPPSUT7HvyGvoFepQ1
 8/0GDVv6tQOqqMSypwMGgokfZbZ+yEdVLXMdyMc8C3xfRDZQyTT3TcP+gO49asKKOC
 wC0l7VJcuwz0w==
Message-ID: <sashiko-outbox-274641@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 02/14] drm/amdgpu/ring: preserve pending backups
 across reset escalation
To: "Jesse Zhang" <Jesse.Zhang@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261217063402.2388301-2-Jesse.Zhang@amd.com>
References: <20261217063402.2388301-1-Jesse.Zhang@amd.com>
 <20261217063402.2388301-2-Jesse.Zhang@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 06:58:32 +0000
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/amdgpu: stale ring_backup_pending after failed non-KCQ
  compute reset
--

commit 2c3c77b6a98b3afb551d5aca00dd8f434b6907ab
Author: Timur Krist=C3=B3f <timur.kristof@gmail.com>

drm/amdgpu/ring: preserve pending backups across reset escalation

This commit adds a per-ring ring_backup_pending flag to preserve the
initial ring command backup across reset escalation until a ring test
and replay succeed, fence completion is forced, or schedulers resume.

Link: https://lists.freedesktop.org/archives/amd-gfx/2026-November/158705.h=
tml
Link: https://lists.freedesktop.org/archives/amd-gfx/2026-November/158714.h=
tml

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c b/drivers/gpu/drm/a=
md/amdgpu/amdgpu_ring.c
> index be91143d9aed6..fb1edb1136847 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c

[ ... ]

> @@ -905,8 +907,12 @@ bool amdgpu_ring_sched_ready(struct amdgpu_ring *rin=
g)
>  void amdgpu_ring_reset_helper_begin(struct amdgpu_ring *ring,
>  				    struct amdgpu_fence *guilty_fence)
>  {
> -	/* back up the non-guilty commands */
> -	amdgpu_ring_backup_unprocessed_commands(ring, guilty_fence);
> +	/* Preserve the first backup across reset escalation, even if empty. */
> +	if (!ring->ring_backup_pending)
> +		amdgpu_ring_backup_unprocessed_commands(ring, guilty_fence);
> +	else if (guilty_fence)
> +		ring->guilty_fence =3D guilty_fence;
> +	ring->ring_backup_pending =3D true;
>  }
> =20
>  int amdgpu_ring_reset_helper_end(struct amdgpu_ring *ring,
> @@ -921,6 +927,7 @@ int amdgpu_ring_reset_helper_end(struct amdgpu_ring *=
ring,
> =20
>  	/* set an error on all fences from the context and reemit */
>  	amdgpu_ring_set_fence_errors_and_reemit(ring, guilty_fence);
> +	ring->ring_backup_pending =3D false;
> =20
>  	return 0;
>  }

[Severity: Medium]
Can ring->ring_backup_pending remain stale after a failed non-KCQ
compute reset?

In amdgpu_gfx_reset_mes_compute() with ring =3D=3D NULL (for example from
amdgpu_userq_hang_detect_work()), resetting a hung KCQ sets
ring_backup_pending in amdgpu_ring_reset_helper_begin().

If amdgpu_ring_reset_helper_end() then fails in amdgpu_ring_test_ring(),
ring_backup_pending stays true, yet amdgpu_gfx_reset_mes_compute()
returns r (0) instead of ring_err, so full GPU recovery does not run.

A later successful non-KCQ reset calls
amdgpu_gfx_reset_start_compute_scheds(), restarting every compute
scheduler without clearing ring_backup_pending (unlike
amdgpu_device_sched_resume()).

Once that KCQ accepts new jobs, the next reset skips backing them up and
amdgpu_ring_set_fence_errors_and_reemit() replays stale packets from
ring->ring_backup[0..] while under-allocating ring space, or
force-cancels innocent pending jobs if ring_backup_entries_to_copy is 0.

Clearing ring->ring_backup_pending in
amdgpu_gfx_reset_start_compute_scheds() before restarting each scheduler
would avoid reusing a stale backup.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217063402.2388=
301-1-Jesse.Zhang@amd.com?part=3D2
