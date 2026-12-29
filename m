Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DA8D606A335
	for <amd-gfx@archiver.kernel.org>; Tue, 29 Dec 2026 16:31:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ceEKkiO5
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0FF7010F809;
	Tue, 29 Dec 2026 16:31:10 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 390FE10F803;
 Tue, 29 Dec 2026 16:31:04 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 74999609EB;
 Tue, 29 Dec 2026 16:31:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0CF4A1F000D9;
 Tue, 29 Dec 2026 16:31:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798561863;
 bh=mHaZBdyFBXKk+121FlP5SdCQXsA7PLLP7lcr1u3YUUY=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=ceEKkiO5NGOxZ2xwz76QC3k6NJV+tS7v8hbsZVkQeN+L1UjgpkiISzT7hKbhhrkUS
 tggzXv94pYKoC5s+6CjVepUpI8kxoxzUG4K5T8KfysuWHm8epveQeeYNDdNto9nOLx
 Nk87nuLztB6XfIaPmo78+aI4Rlc2sqXfGTImIoRgk+VEHRapqus0/muJGHjXwc8+i8
 HeqPfJH90Eo1kg4OZPgupul9zZsq7L31GkYDT8niZnem2iTe8+J2gNGk4YFIb7vwOs
 sBWWjHPnoAyVFkn27B0A6+fauDfSQPuyrrUIMu1w/b3ZchuC6myaWjjFWvlI5NokXr
 dvsHDtqC5Qsyw==
Message-ID: <sashiko-outbox-291785@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/amdgpu: Accept the BACO reset method at device
 initialization
To: zengwenzheng <zengwenzheng@ncti-gba.cn>, amd-gfx@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261230-baco-v1-1-9ba232608c89@ncti-gba.cn>
References: <20261230-baco-v1-1-9ba232608c89@ncti-gba.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 29 Dec 2026 16:31:02 +0000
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
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/amdgpu: reset_method ABI break shifts BACO from 4 to 5
- [Medium] drm/amdgpu: amdgpu_device_check_arguments() accepts link
  reset value 4
--

commit cc2aee98dcab67cce5de95ace2b758de45633bce
Author: zengwenzheng <zengwenzheng@ncti-gba.cn>

drm/amdgpu: Accept the BACO reset method at device initialization

This commit updates amdgpu_device_check_arguments() to validate
amdgpu_reset_method against AMD_RESET_METHOD_NONE and
AMD_RESET_METHOD_BACO, and updates the reset_method module parameter
documentation to list 5 for BACO/BAMACO.

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c b/drivers/gpu/drm=
/amd/amdgpu/amdgpu_device.c
> index f6a1c1ed61f0b..c937b8ea6ccc2 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
> @@ -1620,9 +1620,10 @@ static int amdgpu_device_check_arguments(struct am=
dgpu_device *adev)
>  		amdgpu_sched_hw_submission =3D roundup_pow_of_two(amdgpu_sched_hw_subm=
ission);
>  	}
> =20
> -	if (amdgpu_reset_method < -1 || amdgpu_reset_method > 4) {
> +	if (amdgpu_reset_method < AMD_RESET_METHOD_NONE ||
> +	    amdgpu_reset_method > AMD_RESET_METHOD_BACO) {
>  		dev_warn(adev->dev, "invalid option for reset method, reverting to def=
ault\n");
> -		amdgpu_reset_method =3D -1;
> +		amdgpu_reset_method =3D AMD_RESET_METHOD_NONE;
>  	}
> =20
>  	amdgpu_device_check_smu_prv_buffer_size(adev);

[Severity: Medium]
Should amdgpu_device_check_arguments() reject AMD_RESET_METHOD_LINK (4)
instead of silently accepting it?

Because AMD_RESET_METHOD_LINK sits between AMD_RESET_METHOD_MODE2 (3) and
AMD_RESET_METHOD_BACO (5), this range check accepts amdgpu.reset_method=3D4
without warning even though 4 is no longer a documented option.

Contrary to the commit message, soc_v1_0_asic_reset_method() returns
amdgpu_reset_method directly when neither CPU-connected XGMI nor
MP1 15.0.8 matches:

drivers/gpu/drm/amd/amdgpu/soc_v1_0.c:soc_v1_0_asic_reset_method() {
	...
	return amdgpu_reset_method;
}

On those soc_v1_0 devices, reset_method=3D4 propagates AMD_RESET_METHOD_LINK
into amdgpu_device_check_vram_lost(), amdgpu_device_set_mp1_state(), and
soc_v1_0_asic_reset(), where it hits the default case and returns
-EOPNOTSUPP, aborting GPU recovery.

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c b/drivers/gpu/drm/am=
d/amdgpu/amdgpu_drv.c
> index d671471fb698b..fb373178866d5 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
> @@ -959,9 +959,11 @@ module_param_named(freesync_video, amdgpu_freesync_v=
id_mode, uint, 0444);
> =20
>  /**
>   * DOC: reset_method (int)
> - * GPU reset method (-1 =3D auto (default), 0 =3D legacy, 1 =3D mode0, 2=
 =3D mode1, 3 =3D mode2, 4 =3D baco)
> + * GPU reset method (-1 =3D auto (default), 0 =3D legacy, 1 =3D mode0,
> + * 2 =3D mode1, 3 =3D mode2, 5 =3D baco/bamaco).
>   */
> -MODULE_PARM_DESC(reset_method, "GPU reset method (-1 =3D auto (default),=
 0 =3D legacy, 1 =3D mode0, 2 =3D mode1, 3 =3D mode2, 4 =3D baco/bamaco)");
> +MODULE_PARM_DESC(reset_method,
> +		 "GPU reset method (-1 =3D auto (default), 0 =3D legacy, 1 =3D mode0, =
2 =3D mode1, 3 =3D mode2, 5 =3D baco/bamaco)");
>  module_param_named_unsafe(reset_method, amdgpu_reset_method, int, 0644);
> =20
>  /**

[Severity: Medium]
Does changing the documented BACO value from 4 to 5 codify a module
parameter ABI break instead of fixing the root cause in
enum amd_reset_method?

Commit 8ba904f54148 ("drm/amdgpu: Multi-GPU DPC recovery support") inserted
the driver-internal AMD_RESET_METHOD_LINK before AMD_RESET_METHOD_BACO,
shifting BACO from 4 (as documented since 273da6ff7ce8 ("drm/amdgpu: add
module parameter choose reset mode")) to 5.

Existing bootloader and modprobe configurations passing
amdgpu.reset_method=3D4 stay broken and must diverge across kernel versions.
Moving AMD_RESET_METHOD_LINK to the end of enum amd_reset_method would
restore BACO to 4, remove the gap at 4, and keep existing configs working.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230-baco-v1-1-=
9ba232608c89@ncti-gba.cn?part=3D1
