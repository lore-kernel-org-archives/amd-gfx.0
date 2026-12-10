Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAF1D606A33E
	for <amd-gfx@archiver.kernel.org>; Thu, 10 Dec 2026 13:02:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gwnyxXW7
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5B91E10E369;
	Thu, 10 Dec 2026 13:02:21 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B62F910E369
 for <amd-gfx@lists.freedesktop.org>; Thu, 10 Dec 2026 13:02:14 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 84D68409C5;
 Thu, 10 Dec 2026 13:02:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 543381F0092B;
 Thu, 10 Dec 2026 13:02:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796907734;
 bh=+vBt0Qaz6YePSjjSG3q9qJ4IzUc1tZbJi/XxzlzJNbo=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=gwnyxXW7O0fl2QzwUAx2vVK7EVzlvxf8kbpuJh+6vBC0B6Lued6KYENX62nlT32HO
 UO9fRuK/5e9YsTIo+WLurdEKwF9w0AQVpOwngNQGcRy1T2Ytm0ZNISyi0jzZorSdXN
 +NLohaVEHxkZfOOiqg0Y1TK7RvW+wtHegTxZJW0VLKVGjQwsCeSCAzIgn956kbv6LJ
 l2os1+7okl6qPQzDrhP8iz7BbzfLj5r3QTSfXh7HFeStSthTXXVchx9cRIPpZzznJR
 Q4muA0TP/iowp8lOx3SDZ8oFNjrGiuyun2jmjxuyXaPm5wUtTfaxE1Xt4NtExVm7Fj
 bW9OjBPwsBBiw==
Message-ID: <sashiko-outbox-261112@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/amd/pm: send EnableAudioStutterWA on smu
 13.0.0/13.0.7/14.0.2/14.0.3
To: "Kenneth Feng" <kenneth.feng@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261210124559.3554698-1-kenneth.feng@amd.com>
References: <20261210124559.3554698-1-kenneth.feng@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 13:02:13 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/amd/pm: smu_v13_0_0_post_init() runs on SMU 13.0.10 and
  displayless SKUs
- [Low] drm/amd/pm: triplicated post_init() across smu13 and smu14
  backends
--

commit 9a134b52e005e7fb4f05c609160e7bb906b8572d
Author: Kenneth Feng <kenneth.feng@amd.com>

drm/amd/pm: send EnableAudioStutterWA on smu 13.0.0/13.0.7/14.0.2/14.0.3

This commit adds the SMU_MSG_EnableAudioStutterWA message and wires up
post_init callbacks for SMU 13.0.0, 13.0.7, and 14.0.2/14.0.3 to enable
the PMFW audio stutter workaround after SMU bring-up.

> diff --git a/drivers/gpu/drm/amd/pm/swsmu/smu13/smu_v13_0_0_ppt.c b/drive=
rs/gpu/drm/amd/pm/swsmu/smu13/smu_v13_0_0_ppt.c
> index 1a02ba70d3000..21bd1aee02fce 100644
> --- a/drivers/gpu/drm/amd/pm/swsmu/smu13/smu_v13_0_0_ppt.c
> +++ b/drivers/gpu/drm/amd/pm/swsmu/smu13/smu_v13_0_0_ppt.c

[ ... ]

> @@ -2985,6 +2986,27 @@ static int smu_v13_0_0_set_df_cstate(struct smu_co=
ntext *smu,
>  					       NULL);
>  }
> =20
> +static int smu_v13_0_0_post_init(struct smu_context *smu)
> +{
> +	struct amdgpu_device *adev =3D smu->adev;
> +	int ret;
> +
> +	if (amdgpu_sriov_vf(adev))
> +		return 0;
> +
> +	/*
> +	 * Audio stutter may be observed when PMFW puts the memory clock
> +	 * into its low power states. Ask PMFW to apply the workaround
> +	 * once, right after the SMU is brought up.
> +	 */
> +	ret =3D smu_cmn_send_smc_msg_with_param(smu, SMU_MSG_EnableAudioStutter=
WA,
> +					      1, NULL);
> +	if (ret)
> +		dev_err(adev->dev, "Failed to enable audio stutter workaround!\n");
> +
> +	return ret;
> +}
> +
>  static void smu_v13_0_0_set_mode1_reset_param(struct smu_context *smu,
>  						uint32_t supported_version,
>  						uint32_t *param)

[Severity: Medium]
Should smu_v13_0_0_post_init() also run on SMU 13.0.10 and displayless SKUs?

smu_set_funcs() binds both IP_VERSION(13, 0, 0) and IP_VERSION(13, 0, 10)
to smu_v13_0_0_ppt_funcs, including headless 13.0.10 SKUs without display
hardware, while the commit subject omits 13.0.10.

Because smu_late_init() aborts on a non-zero return from smu_post_init(),
any 13.0.10 PMFW that rejects SMU_MSG_EnableAudioStutterWA will break device
initialization; even if accepted, it restricts memory-clock low-power states
on headless SKUs with no audio output.

Could this check amdgpu_ip_version(adev, MP1_HWIP, 0) and
amdgpu_device_has_display_hardware(adev), or note 13.0.10 in the commit
message if it is intended there?

[ ... ]

> diff --git a/drivers/gpu/drm/amd/pm/swsmu/smu14/smu_v14_0_2_ppt.c b/drive=
rs/gpu/drm/amd/pm/swsmu/smu14/smu_v14_0_2_ppt.c
> index 62f16d17e22bc..f97ccefc042af 100644
> --- a/drivers/gpu/drm/amd/pm/swsmu/smu14/smu_v14_0_2_ppt.c
> +++ b/drivers/gpu/drm/amd/pm/swsmu/smu14/smu_v14_0_2_ppt.c

[ ... ]

> @@ -2221,6 +2222,27 @@ static int smu_v14_0_2_enable_gfx_features(struct =
smu_context *smu)
>  		return -EOPNOTSUPP;
>  }
> =20
> +static int smu_v14_0_2_post_init(struct smu_context *smu)
> +{
> +	struct amdgpu_device *adev =3D smu->adev;
> +	int ret;
> +
> +	if (amdgpu_sriov_vf(adev))
> +		return 0;
> +
> +	/*
> +	 * Audio stutter may be observed when PMFW puts the memory clock
> +	 * into its low power states. Ask PMFW to apply the workaround
> +	 * once, right after the SMU is brought up.
> +	 */
> +	ret =3D smu_cmn_send_smc_msg_with_param(smu, SMU_MSG_EnableAudioStutter=
WA,
> +					      1, NULL);
> +	if (ret)
> +		dev_err(adev->dev, "Failed to enable audio stutter workaround!\n");
> +
> +	return ret;
> +}
> +
>  static void smu_v14_0_2_init_msg_ctl(struct smu_context *smu)
>  {
>  	struct amdgpu_device *adev =3D smu->adev;

[Severity: Low]
Can smu_v13_0_0_post_init(), smu_v13_0_7_post_init(), and
smu_v14_0_2_post_init() share a single helper in smu_cmn.c?

All three functions are identical copies that only call
smu_cmn_send_smc_msg_with_param() with SMU_MSG_EnableAudioStutterWA.  The
explicit amdgpu_sriov_vf() check is also redundant because
smu_msg_v1_send_msg() already skips messages without SMU_MSG_VF_FLAG on VFs.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210124559.3554=
698-1-kenneth.feng@amd.com?part=3D1
