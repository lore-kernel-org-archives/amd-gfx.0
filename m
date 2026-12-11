Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 335C7606A690
	for <amd-gfx@archiver.kernel.org>; Fri, 11 Dec 2026 08:51:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FrnCsImf
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C527E10E334;
	Fri, 11 Dec 2026 08:51:31 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2B6A910E334
 for <amd-gfx@lists.freedesktop.org>; Fri, 11 Dec 2026 08:51:25 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 2E71E601FE;
 Fri, 11 Dec 2026 08:51:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C657A1F0092B;
 Fri, 11 Dec 2026 08:51:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796979083;
 bh=y43hZcMKLZ3/ULav5YG9P1MKCQmvECwXjNxZWP40WbM=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=FrnCsImfMqg7eqz/ATV9dc06Okvb4sNJ6djbEjfk73tGJLdNZFn/kr96XRDkySd4a
 7VzkcfhiWHVUOCOu8cmYpfwIPxZ9NNyvSl1QdBRIGsTGoa5ITfl+BfjeX4IPy+XoQA
 ErFGGXs52rosXxaRKQ7Bg/Fz3a/Xg3fNygmeBFUku8zFwimbq83/pCk1VfJPnzZ7MK
 Zv0XkXPDjeKgnZwOHWCO6PiNLoQBMZcenO0Fp8wUa76Z28We4U3k89j+u/qNJuXhns
 e8/4IdaFh5jC+J5/nk+Om8cvFSFGh2rCDyL2TgIW1ORxUhndIuSbbXkXxdpXJf6EoZ
 de7bkWAhqtiEg==
Message-ID: <sashiko-outbox-262920@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/amdkfd: Update the perfcount bit on existing GFX12
 queues
To: "Jesse Zhang" <Jesse.Zhang@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261211083949.126838-1-Jesse.Zhang@amd.com>
References: <20261211083949.126838-1-Jesse.Zhang@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 08:51:23 +0000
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] drm/amdkfd: bitwise AND breaks perfcount disable in GFX12
  update_mqd()
--

commit 680dd0d4e0a2dcf4d15e94fe41e3b57413cb7bae
Author: Jesse Zhang <Jesse.Zhang@amd.com>

drm/amdkfd: Update the perfcount bit on existing GFX12 queues

This commit updates GFX12 update_mqd() to set or clear
compute_perfcount_enable based on the perfcount flags in
minfo->update_flag.

> diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v12.c b/drivers/g=
pu/drm/amd/amdkfd/kfd_mqd_manager_v12.c
> index 1d9b4890909f8..42587dacd48d9 100644
> --- a/drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v12.c
> +++ b/drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v12.c
> @@ -238,6 +238,13 @@ static void update_mqd(struct mqd_manager *mm, void =
*mqd,
>  	if (mm->dev->kfd->cwsr_enabled)
>  		m->cp_hqd_ctx_save_control =3D 0;
> =20
> +	if (minfo) {
> +		if (minfo->update_flag & UPDATE_FLAG_PERFCOUNT_ENABLE)
> +			m->compute_perfcount_enable =3D 1;
> +		else if (minfo->update_flag & UPDATE_FLAG_PERFCOUNT_DISABLE)
> +			m->compute_perfcount_enable =3D 0;
> +	}

[Severity: High]
Does the bitwise AND on minfo->update_flag prevent
compute_perfcount_enable from ever being cleared?

In drivers/gpu/drm/amd/amdkfd/kfd_priv.h, the perfcount constants are
not single-bit masks:

drivers/gpu/drm/amd/amdkfd/kfd_priv.h:enum mqd_update_flag {
	UPDATE_FLAG_DBG_WA_ENABLE =3D 1,
	UPDATE_FLAG_DBG_WA_DISABLE =3D 2,
	UPDATE_FLAG_IS_GWS =3D 4, /* quirk for gfx9 IP */
	UPDATE_FLAG_PERFCOUNT_ENABLE =3D 5,
	UPDATE_FLAG_PERFCOUNT_DISABLE =3D 6,
};

Because UPDATE_FLAG_PERFCOUNT_ENABLE (5) and
UPDATE_FLAG_PERFCOUNT_DISABLE (6) both have bit 2 set,
set_perfcount(dqm, 0) matches the first branch (6 & 5 =3D=3D 4) and writes
1 instead of 0, leaving perfcount permanently enabled on existing queues.

For the same reason, pqm_set_gws() passing UPDATE_FLAG_IS_GWS (4) also
matches (4 & 5 =3D=3D 4) and spuriously enables perfcount.

Comparing minfo->update_flag with =3D=3D (as the other MQD managers do) or
assigning disjoint power-of-two values in enum mqd_update_flag would
avoid the collision.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211083949.1268=
38-1-Jesse.Zhang@amd.com?part=3D1
