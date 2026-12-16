Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59EA0606A31F
	for <amd-gfx@archiver.kernel.org>; Wed, 16 Dec 2026 10:19:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f5IMUeSY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EA93E1126F2;
	Wed, 16 Dec 2026 10:19:22 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 503B21126DD
 for <amd-gfx@lists.freedesktop.org>; Wed, 16 Dec 2026 10:19:06 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 0B0A840B4C;
 Wed, 16 Dec 2026 10:19:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CE1161F01567;
 Wed, 16 Dec 2026 10:19:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797416345;
 bh=zV/iDR+pW51fVlCfoGDw7w2tBD6VR/PzI6xbCBLYci8=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=f5IMUeSYqJHiH7QVvcV8IHWFnZOeazcMVRs514VKbCLD6LLpgYPWMjrAQg21gvGV5
 4fJG2M/dU6rYeZOpMSM1oVbwh23UYIocoiVYsxKXDepN+yHA0HSPCYdfbkqzIW6k5z
 mMCuxizviDGvEy8bbHwCIV2G+nR1pSkIn/tua9V7UU6dy6k+hd47Y1mObcwJQsOn0U
 xuAvhtZPqP7fuanhlDezwIhYM0Fe+ZWHPiGMe1QRJhbgyd1s/22yiZAjCMDLAH6Qw4
 MmKQOU1u+SOUCpqvlCxWBv2U9UU5y7oba1tZEi72BX3YluPhQlAl1nIL4D7hO32Oq1
 er3QKGp8jpZxw==
Message-ID: <sashiko-outbox-272733@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] drm/amd/pm: Use attribute group for pm sysfs
To: "Lijo Lazar" <lijo.lazar@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261216100705.1630992-1-lijo.lazar@amd.com>
References: <20261216100705.1630992-1-lijo.lazar@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 10:19:05 +0000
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/amd/pm: read-only downgraded pm sysfs attributes remain
  writable via chmod
--

commit 47885aceb8ff2c4fa8fcf11ba8ce46b5c9361bfe
Author: Lijo Lazar <lijo.lazar@amd.com>

drm/amd/pm: Use attribute group for pm sysfs

This commit converts the PM sysfs device attributes to static const
objects registered through an attribute group, updating per-device
visibility and permissions in the is_visible callback instead of
mutating shared attribute structs.

> diff --git a/drivers/gpu/drm/amd/pm/amdgpu_pm.c b/drivers/gpu/drm/amd/pm/=
amdgpu_pm.c
> index 9780afbf1d9ec..3dd22ef52235c 100644
> --- a/drivers/gpu/drm/amd/pm/amdgpu_pm.c
> +++ b/drivers/gpu/drm/amd/pm/amdgpu_pm.c

[ ... ]

> @@ -2721,10 +2761,8 @@ static int default_attr_update(struct amdgpu_devic=
e *adev, struct amdgpu_device_
>  		    gc_ver < IP_VERSION(9, 0, 0))
>  			*states =3D ATTR_STATE_UNSUPPORTED;
> =20
> -		if (adev->scpm_enabled) {
> -			dev_attr->attr.mode &=3D ~S_IWUGO;
> -			dev_attr->store =3D NULL;
> -		}
> +		if (adev->scpm_enabled)
> +			*mode &=3D ~0222;
>  	} else if (DEVICE_ATTR_IS(gpu_metrics)) {
>  		if (gc_ver < IP_VERSION(9, 1, 0))
>  			*states =3D ATTR_STATE_UNSUPPORTED;

[Severity: Low]
Can downgraded read-only PM sysfs attributes still be written after
chmod u+w?

Because dev_attr.store is no longer cleared on the shared const
attributes, sysfs_add_file_mode_ns() still attaches sysfs_file_kfops_rw.
If root runs chmod u+w on a 0444 attribute, dev_attr_store() invokes the
non-NULL store callback instead of failing with -EIO.

For example, when adev->scpm_enabled is true, writing pp_features reaches
smu_cmn_set_pp_feature_mask() and sends SMU feature updates even though
SCPM owns feature control.  The same applies to the other *mode &=3D ~0222
downgrades whose store paths do not re-check the per-device restriction.

Checking these per-device restrictions inside the corresponding store
callbacks or SMU helpers would preserve the previous write blocking
without mutating shared attributes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216100705.1630=
992-1-lijo.lazar@amd.com?part=3D1
