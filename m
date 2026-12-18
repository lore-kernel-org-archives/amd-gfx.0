Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9319606A31D
	for <amd-gfx@archiver.kernel.org>; Fri, 18 Dec 2026 05:32:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fcX7hnrb
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8C94C10E688;
	Fri, 18 Dec 2026 05:32:05 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4720310E71F
 for <amd-gfx@lists.freedesktop.org>; Fri, 18 Dec 2026 05:31:59 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 41FA360054;
 Fri, 18 Dec 2026 05:31:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DDB691F000D9;
 Fri, 18 Dec 2026 05:31:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797571918;
 bh=r3Qkq+1HuZhbdneYGpayBU9VjppyzNHnZHRQ+1sjK8E=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=fcX7hnrbo7jrmF4N2KBF0X+FTkW2GaxQDK7BmxYn2oAp4bUz0aAYH/Niu1M215l0V
 woJksNeOp/WCrt04MJ0rE+tWuVXPr/ru7WF7OnLjwoxhKUyqiojQ7bQbpb9/b/z7va
 OIoLfYZR8lMsOJdWgnFY0571jTxwqyR0vC8Jc/ugqXjY66FSs858EqYDearOk93Yfx
 CNV6FbO2MQhWDHwvQIFO98N8zDEpxIug/fxsHYxBQZdmgYj6taFH74AuqnT096z7n0
 bpD7ddrh5oSK/dF1f5hfqxrsftfqAuPvyVoAcMRUkmho4ebX5lKFW8mHz4DsaawBgf
 8vhrLEoPwZOkA==
Message-ID: <sashiko-outbox-276768@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v15 2/9] drm/amd/pm: add NVE slice power control for SMU
 15.0.5
To: "Ruijing Dong" <ruijing.dong@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261218051609.2976483-3-ruijing.dong@amd.com>
References: <20261218051609.2976483-1-ruijing.dong@amd.com>
 <20261218051609.2976483-3-ruijing.dong@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 05:31:57 +0000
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
- [Medium] drm/amd/pm: unlocked read of smu->nve_slices in
  smu_v15_0_0_emit_clk_levels()
--

commit 8b873ce7c28847f0736bc0ac0bd9107127823b13
Author: Ruijing Dong <ruijing.dong@amd.com>

drm/amd/pm: add NVE slice power control for SMU 15.0.5

This commit adds NVE slice power control, soft clock limits, and clock
level reporting for SMU 15.0.5, and expands its feature mask to 96 bits so
bit 67 (NVE DPM) is included.

> diff --git a/drivers/gpu/drm/amd/pm/swsmu/smu15/smu_v15_0_0_ppt.c b/drive=
rs/gpu/drm/amd/pm/swsmu/smu15/smu_v15_0_0_ppt.c
> index facb7ddf904cc..12ad2898667f8 100644
> --- a/drivers/gpu/drm/amd/pm/swsmu/smu15/smu_v15_0_0_ppt.c
> +++ b/drivers/gpu/drm/amd/pm/swsmu/smu15/smu_v15_0_0_ppt.c

[ ... ]

> @@ -1292,6 +1330,18 @@ static int smu_v15_0_0_emit_clk_levels(struct smu_=
context *smu,
>  					      cur_value =3D=3D value ? "*" : "");
>  		}
>  		break;
> +	case SMU_NVECLK1:
> +	case SMU_NVECLK2:
> +	case SMU_NVECLK3:
> +		/* PMFW reports no NVE clock, so no level is marked as current. */
> +		table =3D smu_nve_clk_table(&smu->nve_slices, clk_type);
> +		if (!table || !table->count)
> +			return -ENOENT;
> +
> +		for (i =3D 0; i < table->count; i++)
> +			size +=3D sysfs_emit_at(buf, size, "%d: %uMhz\n", i,
> +					      table->dpm_levels[i].value);
> +		break;

[Severity: Medium]
Should this branch hold smu->nve_slices.lock while reading smu->nve_slices?

amdgpu_dpm_emit_clock_levels() holds only adev->pm.mutex, whereas
smu_resume() reinitializes NVE clock levels without adev->pm.mutex and
synchronizes only with smu->nve_slices.lock:

CPU0                                CPU1
amdgpu_dpm_emit_clock_levels()      smu_resume()
  mutex_lock(&adev->pm.mutex)         smu_smc_hw_setup()
  ...                                   ...
  smu_v15_0_0_emit_clk_levels()         smu_v15_0_init_nve_slices()
                                          guard(mutex)(&nve->lock)
                                          memset(table, 0, ...)
                                          table->count =3D lvl[s]
    smu_nve_clk_table(...)
    table->dpm_levels[i].value            table->dpm_levels[j].value =3D ...
      <-- data race

A sysfs read of pp_dpm_nveclk1..3 racing with GPU reset or resume can read
smu->nve_slices.slot[] and table[] mid-update, producing a spurious
-ENOENT or torn/0 MHz output.  Acquiring smu->nve_slices.lock here, as
smu_nve_force_clk_levels() already does under adev->pm.mutex, would close
the race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218051609.2976=
483-1-ruijing.dong@amd.com?part=3D2
