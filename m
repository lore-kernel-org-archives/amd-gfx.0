Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB3F8606A32E
	for <amd-gfx@archiver.kernel.org>; Fri, 18 Dec 2026 20:45:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mY8cpALZ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 72DC710E12E;
	Fri, 18 Dec 2026 20:45:00 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6D15110E12E
 for <amd-gfx@lists.freedesktop.org>; Fri, 18 Dec 2026 20:44:54 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 886E1621C1;
 Fri, 18 Dec 2026 20:44:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2F86D1F000DB;
 Fri, 18 Dec 2026 20:44:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797626693;
 bh=/ZiTZwOhhBWgEytoWzr/HSQo4161cbi1MF7Lc9H7PoM=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=mY8cpALZErl6YpOuc8xAbii9kaASX1ON4nu7apOVra2do3mlHoR7VaWhvXWJ93s9N
 kLjlzehC5kxYlvVqL/s3iWfbM89MU+fR0DJ78z7HjvKhkhqQ+MjNwF/cTP+dMBemmu
 JZgRNQbOcSSNn12m6qvo1PfKaDzOmm8nNw6L8M83qm7kEc5o+E3AfVh3SdB7IJyIa2
 MeuugZ8q3xn9SUYfX+CJTeU+a+ItBNk2QqLtz+GZckMV8l4101lZS/m1myJEHHJ2Db
 +lIBq3Ll/Ommmp1qXZqidWWAavKuKCaybVKX2snaUvvYzDvhtgahaQD5L6FV0uFPLZ
 UlL/2jNCBZMeg==
Message-ID: <sashiko-outbox-278648@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/amdkfd: Fix bad queue not removed from MES when
 reset fails
To: "Gang Ba" <gang.ba@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261218202719.339104-1-gang.ba@amd.com>
References: <20261218202719.339104-1-gang.ba@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 20:44:52 +0000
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/amdkfd: bad-queue fallback omits MES suspend/resume_all
  protocol
--

commit 4f8758496ab0c956523ea23fc90c84857cd926fa
Author: Gang Ba <gang.ba@amd.com>

drm/amdkfd: Fix bad queue not removed from MES when reset fails

This patch checks the return value of reset_queues_mes() in
kfd_dqm_suspend_bad_queue_mes(), falls back to remove_queue_mes() on
-ENOTRECOVERABLE, and guards clearing is_active and decrementing the
queue count.

> diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_device_queue_manager.c b/driv=
ers/gpu/drm/amd/amdkfd/kfd_device_queue_manager.c
> index 676484df4c426..0672be5dbe444 100644
> --- a/drivers/gpu/drm/amd/amdkfd/kfd_device_queue_manager.c
> +++ b/drivers/gpu/drm/amd/amdkfd/kfd_device_queue_manager.c
> @@ -3856,12 +3856,16 @@ int kfd_dqm_suspend_bad_queue_mes(struct kfd_node=
 *knode, u32 pasid, u32 doorbel
>  					convert_to_amdgpu_ring_type(q->properties.type);
>  				queue_input.xcc_id =3D ffs(dqm->dev->xcc_mask) - 1;
> =20
> -				if (reset_queues_mes(dqm, pdd, &queue_input, NULL))
> -					dev_dbg(knode->adev->dev,
> -					"Fail to remove bad queue. doorbell_id 0x%x\n", q->doorbell_id);
> +				ret =3D reset_queues_mes(dqm, pdd, &queue_input, NULL);
> +				if (ret =3D=3D -ENOTRECOVERABLE)
> +					ret =3D remove_queue_mes(dqm, q, qpd);
> +				if (ret)
> +					break;

[Severity: Medium]
Should the -ENOTRECOVERABLE fallback bracket remove_queue_mes() with
amdgpu_mes_suspend() and amdgpu_mes_resume()?

On firmware supporting suspend/resume_all but not MES queue reset (e.g.
GFX11 with 0x63 <=3D mes_rev < 0x8c), reset_queues_mes() returns
-ENOTRECOVERABLE without unmapping queues.  Per eb067d65c33e ("drm/amdkfd:
Update BadOpcode Interrupt handling with MES"), direct removal can fail.

When remove_hw_queue() fails in remove_queue_mes_on_reset_option(), it
re-enters reset_queues_mes() and escalates to a full GPU reset via
kfd_hws_hang().  Bracketing remove_queue_mes() with amdgpu_mes_suspend()
and amdgpu_mes_resume() preserves the protocol and no-ops if unsupported.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218202719.3391=
04-1-gang.ba@amd.com?part=3D1
