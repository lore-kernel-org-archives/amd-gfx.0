Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CF09606A31A
	for <amd-gfx@archiver.kernel.org>; Sun, 20 Dec 2026 16:53:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hQxedTQo
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CFA5C10E8B4;
	Sun, 20 Dec 2026 16:53:21 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9BCA510E8B4;
 Sun, 20 Dec 2026 16:53:15 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id F04CF618BB;
 Sun, 20 Dec 2026 16:53:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8BF4D1F000D9;
 Sun, 20 Dec 2026 16:53:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797785594;
 bh=SCetKwGQxqArBrzZX8lhR7JV/YrCRBafR1OG3r2wFVE=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=hQxedTQohz6WIex2Hz0DIMAYZXGHpAk9n5AKE4gK00ExyFCPmHYzeWTnioDb42ntX
 tr8e1jyM1sogiv1YsmtrXNsaX7thHLbGuNziF2IugL0/0rOabJ5h3X4vt5fSPM52rz
 +b+4SbwncaZswG2PU6ue9BQpz7mMIRlyjiojN5LwjFBfp22TSrJDB3phNDYSydnpFa
 tsPR6W2gqjGBbxl6+RYBF9qNeLrj1AEGrNE0gDHpI9ozqejVIYkVGm9Urp6vnWXIQR
 Vq8rEH+J/iGoimOEidd0bghGCknpR81ZioAptXOZ7pAzrWXlJO9o+2O01FTkvUIRVw
 GFVsNPZJgtDDA==
Message-ID: <sashiko-outbox-280526@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] drm/amdgpu: dump a single device directly on a job
 timeout
To: "Sasha Levin" <sashal@kernel.org>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261220163920.3069286-2-sashal@kernel.org>
References: <20261220163920.3069286-1-sashal@kernel.org>
 <20261220163920.3069286-2-sashal@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 20 Dec 2026 16:53:14 +0000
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/amdgpu: dead checks and needless reset_list use in
  amdgpu_job_core_dump()
--

commit df2d5d2022776222066b66f7947a0c9d243c5eec
Author: Sasha Levin <sashal@kernel.org>

drm/amdgpu: dump a single device directly on a job timeout

This commit changes amdgpu_job_core_dump() to dump a single device directly
and return early when no XGMI hive is present, instead of linking
adev->reset_list onto a stack-local list without locking.

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_job.c b/drivers/gpu/drm/am=
d/amdgpu/amdgpu_job.c
> index 8689a3c933b27..07d21835f1d23 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_job.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_job.c
> @@ -57,8 +57,12 @@ static void amdgpu_job_core_dump(struct amdgpu_device =
*adev,
> =20
>  	if (!amdgpu_sriov_vf(adev))
>  		hive =3D amdgpu_get_xgmi_hive(adev);
> -	if (hive)
> -		mutex_lock(&hive->hive_lock);
> +	if (!hive) {
> +		amdgpu_job_do_core_dump(adev, job);
> +		return;
> +	}
> +
> +	mutex_lock(&hive->hive_lock);
>  	/*
>  	 * Reuse the logic in amdgpu_device_gpu_recover() to build list of
>  	 * devices for code dump

[Severity: Low]
Can the remaining device_list logic in amdgpu_job_core_dump() be simplified
now that !hive returns early?

Because hive is only set when !amdgpu_sriov_vf(adev), both that check and
the hive check in the num_physical_nodes > 1 condition below are now always
true.  For a single-node hive, the else branch also still links
adev->reset_list onto the stack-local device_list just to dump adev.

Even for multi-node hives, nothing here needs reset_list while holding
hive->hive_lock.  Dumping adev directly and then iterating hive->device_list
via gmc.xgmi.head (skipping tmp_adev =3D=3D adev) would remove the dead che=
cks,
device_list, and all reset_list mutations.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220163920.3069=
286-1-sashal@kernel.org?part=3D2
