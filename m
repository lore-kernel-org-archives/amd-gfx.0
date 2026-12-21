Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97129606B9A0
	for <amd-gfx@archiver.kernel.org>; Mon, 21 Dec 2026 18:43:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E9wUH4VN
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 350AE10E190;
	Mon, 21 Dec 2026 18:43:22 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 183A910E190;
 Mon, 21 Dec 2026 18:43:16 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id C371144234;
 Mon, 21 Dec 2026 18:43:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8B8C41F000DA;
 Mon, 21 Dec 2026 18:43:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797878595;
 bh=GOBO0FQ6GSm4tvNWEYR9m+YKleVBFiK93UxTWWrJNGk=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=E9wUH4VNdbOcbc3rwI8rOxfecnqGwGEt2QzRnggt5+EZwfttBYC3hVFED6ECywCn3
 y0nKJ8BTUZS82J71++Gy+UZFpPZQRsyVV64jY2RO9173LnmYCP3odTwJWx714cPXqf
 MNDOqPSVzgC4iFn+TqN7tK0NVgym/vpQK3nPZTzjlXJvO9hfHOUCE0x66iZcotazu5
 RCZ2cpBX0/IKZcofLG1KCrOXz/M7sFTLPNoAc6bI5uu5CqM3Ezb378rXgLGV0hP9G4
 kETiHwFdWlY/JdjA79cJl7/2JBLYkGYxXCJjZ33JDSeuj2jj7XmVoNbJwGwySeEqzR
 TsrSWvFBOipww==
Message-ID: <sashiko-outbox-282527@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH AUTOSEL 7.3] drm/amd/ras: record the fatal state on
 every device of the hive
To: "Sasha Levin" <sashal@kernel.org>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261221171316.1184659-513-sashal@kernel.org>
References: <20261221171316.1184659-1-sashal@kernel.org>
 <20261221171316.1184659-513-sashal@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 18:43:15 +0000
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/amd/ras: missing prerequisite leaves fatal winner without
  SRAM ECC flag
--

commit 821189e94ce5cc1e1bcc0d1bd2472b04e335d049
Author: Xiang Liu <xiang.liu@amd.com>

drm/amd/ras: record the fatal state on every device of the hive

This backport updates amdgpu_ras_sys_detect_fatal_event() to record the
KFD SRAM ECC flag and FED state on hive devices that receive -EBUSY from
amdgpu_ras_global_ras_isr(), converting -EBUSY to 0.

> diff --git a/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_sys.c b/drivers/g=
pu/drm/amd/ras/ras_mgr/amdgpu_ras_sys.c
> index 0b36b689fcfc1..d0a7c1d129fe3 100644
> --- a/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_sys.c
> +++ b/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_sys.c
> @@ -33,8 +33,14 @@ static int amdgpu_ras_sys_detect_fatal_event(struct ra=
s_core_context *ras_core,
>  	uint64_t seq_no;
> =20
>  	ret =3D amdgpu_ras_global_ras_isr(adev);
> -	if (ret)
> -		return ret;
> +	if (ret) {
> +		/* Another device of the hive already asked for the reset, this
> +		 * one still has to record that it saw the error.
> +		 */
> +		kgd2kfd_set_sram_ecc_flag(adev->kfd.dev);
> +		amdgpu_ras_set_fed(adev, true);
> +		return ret =3D=3D -EBUSY ? 0 : ret;
> +	}
> =20
>  	seq_no =3D amdgpu_ras_mgr_gen_ras_event_seqno(adev, RAS_SEQNO_TYPE_UE);
>  	RAS_DEV_INFO(adev,

[Severity: Medium]
Does this backport leave the winning device without sram_ecc_flag set?

When amdgpu_ras_global_ras_isr() returns 0, the winning GPU falls through
to amdgpu_ras_process_handle_unexpected_interrupt(), which in this tree
omits kgd2kfd_set_sram_ecc_flag() because commit 61ed5cff46f4
("drm/amd/ras: tell KFD the reset came from an ECC error") is missing.

As a result, kfd_signal_reset_event() reports KFD_HW_EXCEPTION_GPU_HANG
instead of KFD_HW_EXCEPTION_ECC on the winning GPU while the losing hive
devices report KFD_HW_EXCEPTION_ECC.  Backporting that prerequisite commit
would keep the hive state consistent.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221171316.1184=
659-513-sashal@kernel.org?part=3D1
