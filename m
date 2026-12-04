Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9390D606A322
	for <amd-gfx@archiver.kernel.org>; Fri,  4 Dec 2026 16:13:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DKkYNxaE
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3704F113117;
	Fri,  4 Dec 2026 16:13:06 +0000 (UTC)
Received: from mail-ot1-f54.google.com (mail-ot1-f54.google.com
 [209.85.210.54])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4C0A410EC2F
 for <amd-gfx@lists.freedesktop.org>; Fri,  4 Dec 2026 16:13:00 +0000 (UTC)
Received: by mail-ot1-f54.google.com with SMTP id
 46e09a7af769-862b273ed58so110906a34.2
 for <amd-gfx@lists.freedesktop.org>; Fri, 04 Dec 2026 08:13:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796400779; cv=none;
 d=google.com; s=arc-20260327;
 b=mTSqXPeJReyvx/KH7JTWMVgouK01Mj6pT++P37UkD0qH1Nw9YxkNiew8VM4ZOc5B0f
 c02x3KEOrEHwh3XyppShoDeVtKWsiqm/Y/uR/Xy2RVUs3RBKF1OanPRfToj/JonD2Ap1
 /EKB2UysvvCrw3ibQEXjw9JrjIB8bC/nVzF0ZmRoNGZLCYTZt8ein8J1f0ACExvxMVQU
 xfSwKI/o0dxdRKSGUnLMfH1LXxtODB5UnoNV9Cx5VNMS8dFfNXZuyBF3j4twIIjSTfPS
 Cl49jqffls8NiA6fx4DHMQh3ohgyFtZvg/AiXq/EqYmJHvRRP1wF9/mRW2AQwyZxx15O
 v9/A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=+uPatsVVmvDsKZ+IdULYnVQRRCPBBfHApTHnxOgBSrI=;
 fh=bgp+Oy1FESLatqH9Qe55/9dTFVQDpG29OCDWmIZpeJU=;
 b=abUDd1nHmk/vzrzUSl8NGeaa6Sq54R0rk/DHb8s42+xmHTzeHnaJaMbJA5aYaoXp3g
 Ra3SEOkk2ihWKTUj8rL83ut+hOs2JdI7dWf2D3PRpDu6KKV10zhZjzZDwQGYDCfKWhka
 7swQ5notAGmsLSPJHojSxnpSyKXujX/ckbHUg8xTOvtS518ePRHDvNrdjZmD44so2ggA
 ++cVDqEIcoE2IMuFIpd5ZblbTMnHJoN3IiKpPOmv+ZOjuWoQ4vaiVGqG1UT92+v/+CFY
 sgVRgKAbLYnAOEx1U2CAr30gDc1WAzWPwDkiRdBVnns4N8HS7GEMeNEoC1dqMzbpC0zW
 09GA==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796400779; x=1797005579; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=+uPatsVVmvDsKZ+IdULYnVQRRCPBBfHApTHnxOgBSrI=;
 b=DKkYNxaECbsKdn/suoG1a02DmHfTQ3CPc1W+9I2w3Yv19whNJyr8krzgfDEq0IwGal
 BTT8jQWxf7gvJt/dRIqp0C5WoHMZLNzVqDkq+AI8s4+T1R2dtomLpx6s5qDEj0p81bLm
 Cn4Nlvo0M7xDISMG+8fHRbsG/D6ohHZGiwr6raS9Ox++c7DeiybZDDIbyHSAGllNP2kP
 rzvOWUb8tlHx/oqKQn46Zxq0BXAW3xq9awC8UnhTJP01uM8R2yqp41MCTb277Mjtvba5
 0J8ZYad8JZ5tLVPjugtNctEP8gP3rLKHPgDgOH3Vn4aS+KQt74GIJgwJHsxE1Fny2a5H
 krVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796400779; x=1797005579;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=+uPatsVVmvDsKZ+IdULYnVQRRCPBBfHApTHnxOgBSrI=;
 b=klKoEfprfOEpcBQyOZ3Wt5LcoQ+9udbRgiSlXlh9+TJMbxhYQhYG2gAfOmHXtcbtSL
 IRiCjht1hMRwXL+fiBwr4xlqmxyfH9OUKG4CB0ZOaGFDi5bN7hwlGFu3yZ+6sCwVZEOt
 MUN5VG8YRyiOW+HjBOUIlhZ+0C4cHwsqRNSlKCDxJShIM56DZi40suyxokaVaA0lNalA
 6NrUAJ6LQjrGaTvX/flATwDekq5bQowggZl8kO56OVyCN/jLPcIPK6WW+ju7msgCa51i
 Fs9zd/FlfqoG1s2vbAUZuwUUcD7i01MQXrisErbtiz6Jo1mqWKLf/jMnqCqGevH9rnhB
 9yUQ==
X-Gm-Message-State: APuU4Z+DZ/JNXRg4Ax166h35Af6noFPLjUTg3VJLqETrdmtjVydtxzVe
 JvTZQH9xBaxQE0ClFpQFx5AC2tdfrgqWrJ1Mq2QlCw+wqHx5qoQdTv6gMRARACsnmjdfEufWxjV
 r9T/SoQHcOZQbLaRrPJM/l1FCz/xBUJY=
X-Gm-Gg: AZFdTZdWRTmZo5+5EvuLTFCs7LZ8cBd61KQj4cbs/ZAFlL9Gwiss72fk8YGb+JWXgVr
 vpbQcXm8G3SFCec9qByn7sFyvmd4yFHgza5dG8806emwMyWQA7nG455kHLD0aTVrsiG48Nxbusj
 /EMxIUqpAo88mXyvaBzGQxJNp0LNizDMxF5IJMOTO/wdRPJgkKEbaLuO/33srb/7ISCKDNq4tz3
 pM4Ic0CXTm/cmnIsjwrnArqRy5FfwkVxf6OR4QXJjlT7HV1mE4qaUnmDVc8u9Q0i5N9MQbE1KQ3
 topEbbfR1+ztz/HVxJmazcE2kCVOAjbRpULUWOBlFY7DBOwrPrLgbUsVQhFizkwuj+zcMc0yDql
 TpvJIx+fWfpgcDi5QbkD0xjxn59f/jrr/frq+k0pnbDol7WSiScWFlrEVx8cTn2zzxVQ0cyEv65
 EfvXsn7aBIO9cHuHtz5A/iPfOl4zVMS1shMCCWglZ43WznBbAou6F1u3xV1lw=
X-Received: by 2002:a05:6820:a29c:20b0:71a:ee8a:5d26 with SMTP id
 006d021491bc7-71bf18cececmr2372977eaf.0.1796400779398; Fri, 04 Dec 2026
 08:12:59 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261204142408.988734-1-Frank.Min@amd.com>
 <20261204142408.988734-9-Frank.Min@amd.com>
In-Reply-To: <20261204142408.988734-9-Frank.Min@amd.com>
From: Alex Deucher <alexdeucher@gmail.com>
Date: Fri, 4 Dec 2026 11:12:48 -0500
X-Gm-Features: Aa3M54rqVZCQx6udtARAQjdAwEogIdZhjYtk3k0sxT3qkWp-byKtAwhkaYwshOE
Message-ID: <CADnq5_O+pVa2PNfem2WVvR7=Kqmwddt+NjXsSRS6EA_Nw20faw@mail.gmail.com>
Subject: Re: [PATCH 9/9] drm/amdgpu: fix mutex unlock position for ucode
 loading
To: Frank Min <Frank.Min@amd.com>
Cc: amd-gfx@lists.freedesktop.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-BeenThere: amd-gfx@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Discussion list for AMD gfx <amd-gfx.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/amd-gfx>
List-Post: <mailto:amd-gfx@lists.freedesktop.org>
List-Help: <mailto:amd-gfx-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/amd-gfx>,
 <mailto:amd-gfx-request@lists.freedesktop.org?subject=subscribe>
Sender: "amd-gfx" <amd-gfx-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 4, 2026 at 9:41=E2=80=AFAM Frank Min <Frank.Min@amd.com> wrote:
>
> Reset the GRBM selection before dropping srbm_mutex.
>
> Fix gfx v11.0/v12.0/v12.1 and v13.0.
>
> Signed-off-by: Frank Min <Frank.Min@amd.com>
> ---
>  drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c | 4 ++--
>  drivers/gpu/drm/amd/amdgpu/gfx_v12_0.c | 2 +-
>  drivers/gpu/drm/amd/amdgpu/gfx_v12_1.c | 2 +-
>  drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c | 3 ++-

Would be good to split this out per IP to make it easier to backport
to stable.  WIth that fixed,
Reviewed-by: Alex Deucher <alexander.deucher@amd.com>

>  4 files changed, 6 insertions(+), 5 deletions(-)
>
> diff --git a/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c b/drivers/gpu/drm/amd=
/amdgpu/gfx_v11_0.c
> index ea74defe7fea0..13ff74ec3a540 100644
> --- a/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c
> +++ b/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c
> @@ -3030,8 +3030,8 @@ static int gfx_v11_0_config_mec_cache_rs64(struct a=
mdgpu_device *adev, uint64_t
>                 WREG32_SOC15(GC, 0, regCP_CPC_IC_BASE_HI,
>                      upper_32_bits(addr));
>         }
> -       mutex_unlock(&adev->srbm_mutex);
>         soc21_grbm_select(adev, 0, 0, 0, 0);
> +       mutex_unlock(&adev->srbm_mutex);
>
>         /* Trigger an invalidation of the L1 instruction caches */
>         tmp =3D RREG32_SOC15(GC, 0, regCP_MEC_DC_OP_CNTL);
> @@ -3989,8 +3989,8 @@ static int gfx_v11_0_cp_compute_load_microcode_rs64=
(struct amdgpu_device *adev)
>                 WREG32_SOC15(GC, 0, regCP_CPC_IC_BASE_HI,
>                      upper_32_bits(adev->gfx.mec.mec_fw_gpu_addr));
>         }
> -       mutex_unlock(&adev->srbm_mutex);
>         soc21_grbm_select(adev, 0, 0, 0, 0);
> +       mutex_unlock(&adev->srbm_mutex);
>
>         /* Trigger an invalidation of the L1 instruction caches */
>         tmp =3D RREG32_SOC15(GC, 0, regCP_MEC_DC_OP_CNTL);
> diff --git a/drivers/gpu/drm/amd/amdgpu/gfx_v12_0.c b/drivers/gpu/drm/amd=
/amdgpu/gfx_v12_0.c
> index 8d6e74167d1c4..02894a2bb4bf3 100644
> --- a/drivers/gpu/drm/amd/amdgpu/gfx_v12_0.c
> +++ b/drivers/gpu/drm/amd/amdgpu/gfx_v12_0.c
> @@ -2860,8 +2860,8 @@ static int gfx_v12_0_cp_compute_load_microcode_rs64=
(struct amdgpu_device *adev)
>                 WREG32_SOC15(GC, 0, regCP_CPC_IC_BASE_HI,
>                              upper_32_bits(adev->gfx.mec.mec_fw_gpu_addr)=
);
>         }
> -       mutex_unlock(&adev->srbm_mutex);
>         soc24_grbm_select(adev, 0, 0, 0, 0);
> +       mutex_unlock(&adev->srbm_mutex);
>
>         /* Trigger an invalidation of the L1 instruction caches */
>         tmp =3D RREG32_SOC15(GC, 0, regCP_MEC_DC_OP_CNTL);
> diff --git a/drivers/gpu/drm/amd/amdgpu/gfx_v12_1.c b/drivers/gpu/drm/amd=
/amdgpu/gfx_v12_1.c
> index d393435e994b2..b200863bad906 100644
> --- a/drivers/gpu/drm/amd/amdgpu/gfx_v12_1.c
> +++ b/drivers/gpu/drm/amd/amdgpu/gfx_v12_1.c
> @@ -2183,8 +2183,8 @@ static int gfx_v12_1_xcc_cp_compute_load_microcode_=
rs64(struct amdgpu_device *ad
>                 WREG32_SOC15(GC, GET_INST(GC, xcc_id), regCP_CPC_IC_BASE_=
HI,
>                                 upper_32_bits(adev->gfx.mec.mec_fw_gpu_ad=
dr));
>         }
> -       mutex_unlock(&adev->srbm_mutex);
>         soc_v1_0_grbm_select(adev, 0, 0, 0, 0, GET_INST(GC, xcc_id));
> +       mutex_unlock(&adev->srbm_mutex);
>
>         /* Trigger an invalidation of the L1 instruction caches */
>         tmp =3D RREG32_SOC15(GC, GET_INST(GC, xcc_id), regCP_MEC_DC_OP_CN=
TL);
> diff --git a/drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c b/drivers/gpu/drm/amd=
/amdgpu/gfx_v13_0.c
> index 9ef249b95f916..439e51ded70ce 100644
> --- a/drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c
> +++ b/drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c
> @@ -2877,8 +2877,9 @@ static int gfx_v13_0_cp_compute_load_microcode_rs64=
(struct amdgpu_device *adev)
>                                 upper_32_bits(adev->gfx.mec.mec_fw_gpu_ad=
dr));
>                 }
>         }
> -       mutex_unlock(&adev->srbm_mutex);
>         soc_v2_0_grbm_select(adev, 0, 0, 0, 0);
> +       mutex_unlock(&adev->srbm_mutex);
> +
>         /* Trigger an invalidation of the L1 instruction caches */
>         tmp =3D RREG32_SOC15(GC, 0, regCP_CPC_IC_OP_NATIVE_CNTL);
>         tmp =3D REG_SET_FIELD(tmp, CP_CPC_IC_OP_NATIVE_CNTL, INVALIDATE_C=
ACHE, 1);
> --
> 2.43.0
>
