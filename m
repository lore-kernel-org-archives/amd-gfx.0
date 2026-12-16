Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2FBB606A31F
	for <amd-gfx@archiver.kernel.org>; Wed, 16 Dec 2026 09:50:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IEKd8ZAJ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 554C510E147;
	Wed, 16 Dec 2026 09:50:05 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3098110E379
 for <amd-gfx@lists.freedesktop.org>; Wed, 16 Dec 2026 09:49:59 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 657E36194F;
 Wed, 16 Dec 2026 09:49:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0B8D21F00936;
 Wed, 16 Dec 2026 09:49:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797414598;
 bh=Cg1c9q6mbAmfzfOkTrsRngcBVDSC22JUiLsuAHda5/M=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=IEKd8ZAJ/zy5J50md+8VZIaPEfhdoLG3Hm3myzC/e8P/ldMTnHIzQbAQFc/2TT6TE
 wg1Og1vI6U1dR90mLIGn5nEAp2Ylob+9/vhIPClIloB48n9CNUR0rkCuTohR1x4DKR
 6BZ8diaKk5ZO4gopO9Axwv48Mei5uYtFi6Yv/f7wLIHf9BQigrkCXV/oBZz0vGqmSi
 MVNs2MwACHZz7cVSLa4s2GpKIXmOaB4oGri4Y5lKTgSNNxqLAejy/mjuem4oVgdMUr
 5W56JaK97YHU/AvApPwFzST3DvU+cj40Xdcyo2ohicYWLtNySw5Dqtx4FrRxw9sVn4
 ydUnhBgbHUsoA==
Message-ID: <sashiko-outbox-272668@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/1] drm/amd/pm: report FCLK levels on SMU v13.0.5
To: "Satyanarayana Yandapalli" <Satyanarayana.Yandapalli@amd.com>,
 amd-gfx@lists.freedesktop.org
In-Reply-To: <37396f8f8f7c60600ade30a58067fd05d6ff1119.1797413007.git.Satyanarayana.Yandapalli@amd.com>
References: <cover.1797413007.git.Satyanarayana.Yandapalli@amd.com>
 <37396f8f8f7c60600ade30a58067fd05d6ff1119.1797413007.git.Satyanarayana.Yandapalli@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 09:49:57 +0000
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
- [Low] drm/amd/pm: ambiguous active FCLK inference in
  smu_v13_0_5_emit_clk_levels()
--

commit 2ec718d4e578e7482748b2d481d6e61372505a3c
Author: Satyanarayana Yandapalli <Satyanarayana.Yandapalli@amd.com>

drm/amd/pm: report FCLK levels on SMU v13.0.5

This commit adds SMU_FCLK handling to smu_v13_0_5_emit_clk_levels() so
reading pp_dpm_fclk reports the FCLK levels from the DF P-state table
and infers the active level by matching the current MEMCLK.

> diff --git a/drivers/gpu/drm/amd/pm/swsmu/smu13/smu_v13_0_5_ppt.c b/drive=
rs/gpu/drm/amd/pm/swsmu/smu13/smu_v13_0_5_ppt.c
> index f95b15af436d2..2d951ac028bfe 100644
> --- a/drivers/gpu/drm/amd/pm/swsmu/smu13/smu_v13_0_5_ppt.c
> +++ b/drivers/gpu/drm/amd/pm/swsmu/smu13/smu_v13_0_5_ppt.c

[ ... ]

> @@ -928,6 +930,36 @@ static int smu_v13_0_5_emit_clk_levels(struct smu_co=
ntext *smu,
>  		size +=3D sysfs_emit_at(buf, size, "2: %uMhz %s\n", max,
>  				i =3D=3D 2 ? "*" : "");
>  		break;
> +	case SMU_FCLK:
> +		ret =3D smu_v13_0_5_get_current_clk_freq(smu, SMU_MCLK, &cur_value);
> +		if (ret)
> +			return ret;
> +
> +		ret =3D smu_v13_0_5_get_dpm_level_count(smu, SMU_FCLK, &count);
> +		if (ret)
> +			return ret;
> +
> +		for (i =3D 0; i < count; i++) {
> +			ret =3D smu_v13_0_5_get_dpm_freq_by_index(smu, SMU_MCLK, i, &mclk);
> +			if (ret)
> +				return ret;
> +			if (mclk =3D=3D cur_value) {
> +				current_pstate =3D i;
> +				break;
> +			}
> +		}
> +
> +		for (i =3D 0; i < count; i++) {
> +			idx =3D count - i - 1;
> +			ret =3D smu_v13_0_5_get_dpm_freq_by_index(smu, SMU_FCLK, idx, &value);
> +			if (ret)
> +				return ret;
> +
> +			size +=3D sysfs_emit_at(buf, size, "%d: %uMhz %s\n",
> +					i, value,
> +					idx =3D=3D current_pstate ? "*" : "");
> +		}
> +		break;

[Severity: Low]
Can breaking on the first MemClk match mark the wrong FCLK level as active
when multiple DF P-states share the same MemClk?

On AMD APUs, distinct DF P-states can pair the same MemClk with different
FClk values (as in rn_bw_params in rn_clk_mgr.c, where 1600 MHz MemClk is
paired with both 800 MHz and 1333 MHz FClk).  Breaking on the first match
then always marks the highest-FCLK entry active in pp_dpm_fclk.

Scanning all matching entries and leaving current_pstate at -1 if their
FClk values disagree would avoid marking an ambiguous active level.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797413007.gi=
t.Satyanarayana.Yandapalli@amd.com?part=3D1
