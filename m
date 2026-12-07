Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86310606A687
	for <amd-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 09:30:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LX0lebF5
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 221FC10E321;
	Mon,  7 Dec 2026 09:30:23 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9447910E321
 for <amd-gfx@lists.freedesktop.org>; Mon,  7 Dec 2026 09:30:17 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 36A9F42AAD;
 Mon,  7 Dec 2026 09:30:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0B1A71F0093B;
 Mon,  7 Dec 2026 09:30:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796635817;
 bh=GlPzRGxYVMVVWadJyZKXBCig0g2dOPjx0OjW7/sdwmY=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=LX0lebF5B5B4Clcv+ACq1t+O8CFCOOX+V8podiewnrRa1GOUNx4A70t0dWzVjpFr7
 7LISku8xEeXCYjrvuICH442issZjCWtF9nB5sq2WM0wv6Wm4+u1JZepuSJkcCFAlWE
 1AR5t8H+Nhxei3ETsgkoHPqYEXfgRdp8yZhK1lAwj7+3NVmL3CtHzPsyrnXZ2sZMzm
 uMxL4QyXGOqYJ4g1GTyzrZ8sYbwa+a6DVEUXcm2Cpgzl6z8fa2HZdI/3WKM5H7z0dm
 d/rLQaG60l+QsPNmApJBR4Bqbiuab1rIEVGgO2uhLWTN8elHp7uESqsb75ta9yoT0w
 HdYC4lpy+mM0w==
Message-ID: <sashiko-outbox-253696@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] drm/amdkfd: Preserve GFX11 CU masks during profiling
To: "Jesse Zhang" <Jesse.Zhang@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261207091144.1953839-2-Jesse.Zhang@amd.com>
References: <20261207091144.1953839-1-Jesse.Zhang@amd.com>
 <20261207091144.1953839-2-Jesse.Zhang@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 09:30:16 +0000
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/amdkfd: local equality workaround in update_cu_mask() leaves
  enum broken
--

commit 5b8e7791069cc934e6a292e3f8d9067671aed634
Author: Jesse Zhang <Jesse.Zhang@amd.com>

drm/amdkfd: Preserve GFX11 CU masks during profiling

This commit changes update_cu_mask() in kfd_mqd_manager_v11.c from bitwise
mask checks to exact equality checks against UPDATE_FLAG_DBG_WA_ENABLE and
UPDATE_FLAG_DBG_WA_DISABLE so perfcount updates do not overwrite GFX11 CU
masks.

> diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v11.c b/drivers/g=
pu/drm/amd/amdkfd/kfd_mqd_manager_v11.c
> index 62c3023152a5f..9c9bd56f5bb95 100644
> --- a/drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v11.c
> +++ b/drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v11.c
> @@ -46,8 +46,8 @@ static void update_cu_mask(struct mqd_manager *mm, void=
 *mqd,
>  {
>  	struct v11_compute_mqd *m;
>  	uint32_t se_mask[KFD_MAX_NUM_SE] =3D {0};
> -	bool has_wa_flag =3D minfo && (minfo->update_flag & (UPDATE_FLAG_DBG_WA=
_ENABLE |
> -			UPDATE_FLAG_DBG_WA_DISABLE));
> +	bool has_wa_flag =3D minfo && (minfo->update_flag =3D=3D UPDATE_FLAG_DB=
G_WA_ENABLE ||
> +				     minfo->update_flag =3D=3D UPDATE_FLAG_DBG_WA_DISABLE);
> =20
>  	if (!minfo || !(has_wa_flag || minfo->cu_mask.ptr))
>  		return;
> @@ -56,7 +56,7 @@ static void update_cu_mask(struct mqd_manager *mm, void=
 *mqd,
> =20
>  	if (has_wa_flag) {
>  		uint32_t wa_mask =3D
> -			(minfo->update_flag & UPDATE_FLAG_DBG_WA_ENABLE) ? 0xffff : 0xfffffff=
f;
> +			minfo->update_flag =3D=3D UPDATE_FLAG_DBG_WA_ENABLE ? 0xffff : 0xffff=
ffff;

[Severity: Low]
Should enum mqd_update_flag in drivers/gpu/drm/amd/amdkfd/kfd_priv.h be
fixed directly instead of working around the overlapping values here?

Commit a789761de305 ("amd/amdkfd: Add kfd_ioctl_profiler to contain profiler
kernel driver changes") appended sequential values
UPDATE_FLAG_PERFCOUNT_ENABLE (5) and UPDATE_FLAG_PERFCOUNT_DISABLE (6) to
power-of-two flags (1, 2, 4), overlapping bits 0, 1, and 2.

Switching update_cu_mask() back to =3D=3D reverts commit 3459ffe8a8bc
("drm/amdgpu: Fix implicit assumtion in gfx11 debug flags") locally while
leaving a split bitmask-versus-enum contract across MQD managers.  In
particular, GFX 9.4.2+ still tests update_flag as a bitmask:

drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v9.c:update_mqd() {
    ...
	if (minfo && KFD_GC_VERSION(mm->dev) >=3D IP_VERSION(9, 4, 2)) {
		if (minfo->update_flag & UPDATE_FLAG_IS_GWS)
			m->compute_resource_limits |=3D
				COMPUTE_RESOURCE_LIMITS__FORCE_SIMD_DIST_MASK;
    ...
}

Because both perfcount values set bit 2 (UPDATE_FLAG_IS_GWS =3D 4), enabling
or disabling perfcount on GFX 9.4.2+ still triggers the GWS quirk.  Giving
the perfcount flags disjoint bit values in kfd_priv.h (or unifying how
update_flag is checked across MQD managers) would fix the root cause for
all callers.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207091144.1953=
839-1-Jesse.Zhang@amd.com?part=3D2
