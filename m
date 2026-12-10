Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0AB9606A31D
	for <amd-gfx@archiver.kernel.org>; Thu, 10 Dec 2026 07:28:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lqE6tEJ1
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4544210E722;
	Thu, 10 Dec 2026 07:27:55 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7D5AC10E722
 for <amd-gfx@lists.freedesktop.org>; Thu, 10 Dec 2026 07:27:48 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 543A361D51;
 Thu, 10 Dec 2026 07:27:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EADBB1F00A04;
 Thu, 10 Dec 2026 07:27:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796887667;
 bh=g754t8mhJ9nOyhHJLMj6M2lxZmHpuQ5eMVM1HimgLjQ=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=lqE6tEJ12JMMxLJga/LVpR711a32jgHreZIddtWNVwcbfYtD5yc5KY80I4Fxxsg+P
 8XdIm68GDpF6/4XxZkLsK+hrT9iInxvpyoHb521eFRBz5YEGOPTzx4l71CS+GZICHE
 B26YdZJXLCQz3M3o44ELdqUZPJEt1ti/5+5mJJuolVjTh4QmuZwK2WRLH9kSAn62pr
 LW+xt5MLVhxkX3cVS+Nr+CnsvIQtHqAk7F4LwaMHIGE7APcqLAL0K1wJYtGmhjyZfi
 zn0TghC1ZjcN2KRqBLr9fdJhetESBQAK8jVwX+9g1aF1gypFI0eToo6Qqm10RM/Pue
 V7Svtz0YdmTUQ==
Message-ID: <sashiko-outbox-260401@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/amd/pm: fix hwmon power1_input above 2147 W
To: "Asad Kamal" <asad.kamal@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261210071431.2936142-1-asad.kamal@amd.com>
References: <20261210071431.2936142-1-asad.kamal@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 07:27:46 +0000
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] drm/amd/pm: wrong Fixes tag citing 757ba0790baf instead of
  a5600853167a
- [Low] drm/amd/pm: u32 overflow in amdgpu_hwmon_get_power() above 4294
  W
--

commit 917437a15379f592ee9632d11e19384332a4e35b
Author: Asad Kamal <asad.kamal@amd.com>

> drm/amd/pm: fix hwmon power1_input above 2147 W
>
> hwmon power1_input and power1_average return microwatts through an int,
> so values above 2147.48 W look like errors. Return the status separately
> and pass the value back through a u32.
>
> Fixes: 757ba0790baf ("drm/amd/pm: use milliwatts for GPU power sensors")
>
> Signed-off-by: Asad Kamal <asad.kamal@amd.com>

[Severity: Low]
Should this Fixes tag point to a5600853167a ("drm/amd/pm: fix error flow
in sensor fetching") instead?

Commit 757ba0790baf ("drm/amd/pm: use milliwatts for GPU power sensors")
only changed how query was converted to milliwatts;
amdgpu_hwmon_get_power() already returned microwatts through a signed int
after a5600853167a ("drm/amd/pm: fix error flow in sensor fetching").

The current Fixes tag prevents stable trees released between those commits
from picking up the fix.

> diff --git a/drivers/gpu/drm/amd/pm/amdgpu_pm.c b/drivers/gpu/drm/amd/pm/=
amdgpu_pm.c
> index 9780afbf1d9ec..bf5d393a95b2b 100644
> --- a/drivers/gpu/drm/amd/pm/amdgpu_pm.c
> +++ b/drivers/gpu/drm/amd/pm/amdgpu_pm.c
> @@ -3374,44 +3374,51 @@ static ssize_t amdgpu_hwmon_show_vddnb_label(stru=
ct device *dev,
>  }
> =20
>  static int amdgpu_hwmon_get_power(struct device *dev,
> -				  enum amd_pp_sensors sensor)
> +				  enum amd_pp_sensors sensor, u32 *val)
>  {
>  	struct amdgpu_device *adev =3D dev_get_drvdata(dev);
>  	u32 query =3D 0;
>  	int r;
> =20
> +	if (!val)
> +		return -EINVAL;
> +
>  	r =3D amdgpu_pm_get_sensor_generic(adev, sensor, (void *)&query);
>  	if (r)
>  		return r;
> =20
>  	/* convert to microwatts */
> -	return query * 1000;
> +	*val =3D query * 1000;

[Severity: Low]
Can query * 1000 overflow a u32 here?

Both AMDGPU_PP_SENSOR_GPU_AVG_POWER and AMDGPU_PP_SENSOR_GPU_INPUT_POWER
return an unclamped u32 in milliwatts, so any reading above 4,294,967 mW
(4294.967 W) wraps modulo 2^32 and reports bogus low microwatt values via
power1_average and power1_input.

Passing u64 *val, computing (u64)query * 1000, and formatting with %llu in
amdgpu_hwmon_show_power_avg() and amdgpu_hwmon_show_power_input() would
cover the full u32 milliwatt range.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210071431.2936=
142-1-asad.kamal@amd.com?part=3D1
