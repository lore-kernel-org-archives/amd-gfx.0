Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45E85606A32D
	for <amd-gfx@archiver.kernel.org>; Tue,  8 Dec 2026 05:26:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZFZG4qh0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D7D4610E054;
	Tue,  8 Dec 2026 05:26:39 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D999610E054
 for <amd-gfx@lists.freedesktop.org>; Tue,  8 Dec 2026 05:26:32 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id D77A160D90;
 Tue,  8 Dec 2026 05:26:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7CC0E1F0092B;
 Tue,  8 Dec 2026 05:26:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796707591;
 bh=+j+bGjNIjnd0iE1VygXQH6iI+kwMgkWUH+/h5zEudGo=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=ZFZG4qh0JRv7KqEfeKLFXZrnYKbTzTXuEqh4IH3ZEJQOAJg+1yTb6si0pO8IMMs/4
 ZL5XvdV49fl3nEhpUY+6xeusCZRuWZV3vD6/0uWonx/hJkO/eQWFWYFi0vXbuv1Xlw
 04oMp1ieljZj8GxWti0Q6MjByryC2TQ7g/Vu8pcQi8PtIJBHYAOde7149+jLmEv6G3
 IStTdDv4gTg5h2ijiAQcFsZ7IwDcCUwQJludM0tERSvdrcRVy0QbJpLjuUEobXSeiG
 YWkl4Lv2rCLY6sW7+mtd/2wfPF9NDeEVJJSVFDY69TrjvGBo5IgDKdx8VBVzsubiEe
 ZT0FaydhbZHaw==
Message-ID: <sashiko-outbox-255792@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/2] drm/amdkfd: Fix overlapping MQD update flags
To: "Jesse Zhang" <Jesse.Zhang@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261208050422.2297455-2-Jesse.Zhang@amd.com>
References: <20261208050422.2297455-1-Jesse.Zhang@amd.com>
 <20261208050422.2297455-2-Jesse.Zhang@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 05:26:31 +0000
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
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/amdkfd: perfcount MQD update clears FORCE_SIMD_DIST on
  GFX 9.4.2+ GWS
--

commit f16604b34c4796832468de4afc77a7a76e2bd65a
Author: Jesse Zhang <Jesse.Zhang@amd.com>

drm/amdkfd: Fix overlapping MQD update flags

This commit assigns distinct bit positions using BIT() to each value in
enum mqd_update_flag, moving UPDATE_FLAG_PERFCOUNT_ENABLE and
UPDATE_FLAG_PERFCOUNT_DISABLE to BIT(3) and BIT(4).

> diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_priv.h b/drivers/gpu/drm/amd/=
amdkfd/kfd_priv.h
> index df6e31185b6dc..076492f376219 100644
> --- a/drivers/gpu/drm/amd/amdkfd/kfd_priv.h
> +++ b/drivers/gpu/drm/amd/amdkfd/kfd_priv.h
> @@ -566,11 +566,11 @@ struct queue_properties {
>  			    !(q).is_suspended)
> =20
>  enum mqd_update_flag {
> -	UPDATE_FLAG_DBG_WA_ENABLE =3D 1,
> -	UPDATE_FLAG_DBG_WA_DISABLE =3D 2,
> -	UPDATE_FLAG_IS_GWS =3D 4, /* quirk for gfx9 IP */
> -	UPDATE_FLAG_PERFCOUNT_ENABLE =3D 5,
> -	UPDATE_FLAG_PERFCOUNT_DISABLE =3D 6,
> +	UPDATE_FLAG_DBG_WA_ENABLE =3D BIT(0),
> +	UPDATE_FLAG_DBG_WA_DISABLE =3D BIT(1),
> +	UPDATE_FLAG_IS_GWS =3D BIT(2), /* quirk for gfx9 IP */
> +	UPDATE_FLAG_PERFCOUNT_ENABLE =3D BIT(3),
> +	UPDATE_FLAG_PERFCOUNT_DISABLE =3D BIT(4),
>  };

[Severity: Medium]
Does moving UPDATE_FLAG_PERFCOUNT_ENABLE and UPDATE_FLAG_PERFCOUNT_DISABLE
to BIT(3) and BIT(4) cause perfcount updates to clear
COMPUTE_RESOURCE_LIMITS__FORCE_SIMD_DIST_MASK on active GWS queues on
GFX 9.4.2+?

Previously, values 5 and 6 had bit 2 (UPDATE_FLAG_IS_GWS) set, so
set_perfcount() preserved FORCE_SIMD_DIST_MASK on existing GWS queues.
With bit 2 now clear in those flags, update_mqd() takes the else branch
whenever set_perfcount() updates queues across the device:

drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v9.c:update_mqd() {
	...
	if (minfo && KFD_GC_VERSION(mm->dev) >=3D IP_VERSION(9, 4, 2)) {
		if (minfo->update_flag & UPDATE_FLAG_IS_GWS)
			m->compute_resource_limits |=3D
				COMPUTE_RESOURCE_LIMITS__FORCE_SIMD_DIST_MASK;
		else
			m->compute_resource_limits &=3D
				~COMPUTE_RESOURCE_LIMITS__FORCE_SIMD_DIST_MASK;
	}
	...
}

Toggling system-wide PMC profiling via AMDKFD_IOC_PROFILER therefore
strips the cooperative-group soft-hang workaround from active GWS queues
while q->properties.is_gws stays true, and does not restore it when
profiling stops.

Adding a paired GWS-disable flag (matching the DBG_WA and PERFCOUNT
enable/disable pairs) and checking it explicitly in update_mqd() would
keep unrelated MQD updates from clobbering GWS state.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208050422.2297=
455-1-Jesse.Zhang@amd.com?part=3D2
