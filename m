Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E267F606A32D
	for <amd-gfx@archiver.kernel.org>; Sat, 19 Dec 2026 00:19:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KOEP9qPM
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 83D4610E76E;
	Sat, 19 Dec 2026 00:18:58 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CDBBA10E76E
 for <amd-gfx@lists.freedesktop.org>; Sat, 19 Dec 2026 00:18:52 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 84A2241FDF;
 Sat, 19 Dec 2026 00:18:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 53D421F000D9;
 Sat, 19 Dec 2026 00:18:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797639532;
 bh=6NXRd7RL+1rkQgjxMaMyIFdmvmnzimt2FSMW4DDGGA8=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=KOEP9qPMY+kJMl/VBC8PzOpbgQhbZcwPQMjv41RHZVWujesRLPdfU3bU4zVEaNr52
 Vz9sn0yqwl6MxqzPb5oDBUlJosE5KUlSbZ3k+o0PYxG5U2KTEYqeMcGEFA+zVsR3ck
 zoNOflfpx9zpQL7poDJt85640q6eOfWrb5XVszcfvUOW8qS6Xnj2IKQM3gcAhUWhXg
 z9ZSDXpafPXSBv2sKe+4DOtp+/f7wAredtt2Jie81JovG+jJOGTGB08GuH1W0kNs0b
 H5B6ztQPCA/afOqvuu7P0MueH/SMWjviDn1XCYAbNzVVGj57yr2KHSxmL/9iJHPNQQ
 pexiuoJXSuvfQ==
Message-ID: <sashiko-outbox-278850@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v16 03/11] drm/amd/pm: add pp_dpm_nveclk sysfs files
To: "Ruijing Dong" <ruijing.dong@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261218232321.120056-4-ruijing.dong@amd.com>
References: <20261218232321.120056-1-ruijing.dong@amd.com>
 <20261218232321.120056-4-ruijing.dong@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 19 Dec 2026 00:18:51 +0000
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
- [Medium] drm/amd/pm: unlocked smu->nve_slices reset updates race with
  pp_dpm_nveclk
--

commit 143e671f9bbbc525cd0acf175e34d6af1c1bae32
Author: Ruijing Dong <ruijing.dong@amd.com>

drm/amd/pm: add pp_dpm_nveclk sysfs files

This commit adds the pp_dpm_nveclk1..3 sysfs attributes for SMU 15.0.3
and 15.0.5 to display and select NVE slice clock levels, along with the
corresponding PP_NVECLK1..3 clock type mappings in swsmu.

> diff --git a/drivers/gpu/drm/amd/pm/amdgpu_pm.c b/drivers/gpu/drm/amd/pm/=
amdgpu_pm.c
> index 65be0ccc4bf19..4a574cfb846fc 100644
> --- a/drivers/gpu/drm/amd/pm/amdgpu_pm.c
> +++ b/drivers/gpu/drm/amd/pm/amdgpu_pm.c

[ ... ]

> @@ -1224,6 +1225,51 @@ static ssize_t amdgpu_set_pp_dpm_dclk1(struct devi=
ce *dev,
>  	return amdgpu_set_pp_dpm_clock(dev, PP_DCLK1, buf, count);
>  }
> =20
> +static ssize_t amdgpu_get_pp_dpm_nveclk1(struct device *dev,
> +		struct device_attribute *attr,
> +		char *buf)
> +{
> +	return amdgpu_get_pp_dpm_clock(dev, PP_NVECLK1, buf);
> +}
> +
> +static ssize_t amdgpu_set_pp_dpm_nveclk1(struct device *dev,
> +		struct device_attribute *attr,
> +		const char *buf,
> +		size_t count)
> +{
> +	return amdgpu_set_pp_dpm_clock(dev, PP_NVECLK1, buf, count);
> +}

[Severity: Medium]
Can concurrent GPU reset race with these pp_dpm_nveclk1..3 handlers on
smu->nve_slices and the per-slice NVE DPM tables?

amdgpu_pm_dev_state_check() checks amdgpu_in_reset() locklessly without
taking adev->reset_domain->sem, so the sysfs path only holds
adev->pm.mutex when calling into the SMU 15.0.5 callbacks wired in commit
"drm/amd/pm: add NVE slice power control for SMU 15.0.5".

Meanwhile, amdgpu_device_gpu_recover() holds only adev->reset_domain->sem
while smu_suspend() turns off active slices and smu_resume() reinitializes
the tables in place via smu_v15_0_init_nve_slices():

CPU0                                CPU1
amdgpu_set_pp_dpm_nveclk1()
  amdgpu_pm_get_access()
  mutex_lock(&adev->pm.mutex)
  smu_force_smuclk_levels()
    /* adev->pm.dpm_enabled =3D=3D true */
                                    amdgpu_device_gpu_recover()
                                      down_write(&reset_domain->sem)
                                      smu_suspend()
                                        smu_set_nve_slices_internal(...)
                                        adev->pm.dpm_enabled =3D false
                                      smu_resume()
                                        smu->nve_slices.on =3D 0
                                        smu_v15_0_init_nve_slices()
                                          memset(table, 0, ...)
                                          table->count =3D lvl[s]
  smu_v15_0_nve_force_clk_levels()
    dpm_table->dpm_levels[i].value  <-- reads torn 0 MHz
                                          table->dpm_levels[j].value =3D ...

A racing write can cache 0 MHz soft_min_mhz/soft_max_mhz limits out of
sync with user_dpm_profile.clk_mask (dropping the user's clock limit on
the next slice turn-on) or send SetSoftMinNve/SetSoftMaxNve while
smu_suspend() is powering slices off.  A racing read can similarly emit
torn 0 MHz levels to userspace.

Taking adev->pm.mutex around the smu->nve_slices and NVE table updates in
smu_suspend() and smu_resume(), or serializing PM sysfs access with
adev->reset_domain->sem, would close this race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218232321.1200=
56-1-ruijing.dong@amd.com?part=3D3
