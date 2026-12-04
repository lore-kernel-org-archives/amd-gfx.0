Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51DC6606A322
	for <amd-gfx@archiver.kernel.org>; Fri,  4 Dec 2026 15:26:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l3IPe3ac
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D96AA11303A;
	Fri,  4 Dec 2026 15:25:56 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BA0D010EC05
 for <amd-gfx@lists.freedesktop.org>; Fri,  4 Dec 2026 15:25:50 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id CD7E262093;
 Fri,  4 Dec 2026 15:25:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 773C61F00935;
 Fri,  4 Dec 2026 15:25:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796397949;
 bh=G0LWytGTIfOo9YPg0C/QoXTWnWHWx/n3LH3meEHiS7w=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=l3IPe3acWlk90Be5OajRR7G9rQQt75u6CH6agY2MhlLwGoy4VECPl01M2IYT5Pxyy
 D3pwK20eaZRQknuXwqPByHkWD0EV/w311ISGt9kmsfLUwG+GnD7WNA5nNuMXcJ1rU/
 K15NS+jh6oBle2tj3oTF1SMnJUpEe5B/Nyobt6Ff221lq7WTcU9W/3v7BpmeX/FfiR
 wQkOEHA3OY+tHYkbN09p+lDjFx+Ij0KI8jOl8rlgElvwPs5yc3BeJlGfQ+IUJxABoJ
 XbpJxHgy9SirjbbTteWc64guBv9NsVZFbHtHqfyVU7V8knlGJc+TNceInNIwYiF/nC
 epYEJv0qAUFUA==
Message-ID: <sashiko-outbox-250093@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/9] drm/amdgpu: add lsdma v8 fw query interface
To: "Frank Min" <Frank.Min@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261204142408.988734-4-Frank.Min@amd.com>
References: <20261204142408.988734-1-Frank.Min@amd.com>
 <20261204142408.988734-4-Frank.Min@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 15:25:49 +0000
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
X-Spam-Status: No, score=-11.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] drm/amdgpu: build failure in amdgpu_kms.c from missing
  amdgpu_lsdma fields
--

commit a926f15d698b8e97f1a0c23946c2b960f6427223
Author: Frank Min <Frank.Min@amd.com>

drm/amdgpu: add lsdma v8 fw query interface

This commit adds the AMDGPU_INFO_FW_LSDMA firmware query subquery and
exposes LSDMA firmware and feature versions through amdgpu_firmware_info()
and debugfs.

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_kms.c b/drivers/gpu/drm/am=
d/amdgpu/amdgpu_kms.c
> index 21ca29ff9eb78..a8d2acfabbd0e 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_kms.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_kms.c
> @@ -335,6 +335,10 @@ static int amdgpu_firmware_info(struct drm_amdgpu_in=
fo_firmware *fw_info,
>  		fw_info->ver =3D adev->sdma.instance[query_fw->index].fw_version;
>  		fw_info->feature =3D adev->sdma.instance[query_fw->index].feature_vers=
ion;
>  		break;
> +	case AMDGPU_INFO_FW_LSDMA:
> +		fw_info->ver =3D adev->lsdma.fw_version;
> +		fw_info->feature =3D adev->lsdma.feature_version;
> +		break;
>  	case AMDGPU_INFO_FW_SOS:
>  		fw_info->ver =3D adev->psp.sos.fw_version;
>  		fw_info->feature =3D adev->psp.sos.feature_version;
> @@ -2022,6 +2026,16 @@ static int amdgpu_debugfs_firmware_info_show(struc=
t seq_file *m, void *unused)
>  			   i, fw_info.feature, fw_info.ver);
>  	}
> =20
> +	/* LSDMA */
> +	if (adev->lsdma.fw) {
> +		query_fw.fw_type =3D AMDGPU_INFO_FW_LSDMA;
> +		ret =3D amdgpu_firmware_info(&fw_info, &query_fw, adev);
> +		if (ret)
> +			return ret;
> +		seq_printf(m, "LSDMA feature version: %u, firmware version: 0x%08x\n",
> +			   fw_info.feature, fw_info.ver);
> +	}
> +
>  	/* VCN */
>  	query_fw.fw_type =3D AMDGPU_INFO_FW_VCN;
>  	ret =3D amdgpu_firmware_info(&fw_info, &query_fw, adev);

[Severity: High]
Does this fail to build because struct amdgpu_lsdma does not yet define
fw_version, feature_version, or fw?

In drivers/gpu/drm/amd/amdgpu/amdgpu_lsdma.h, struct amdgpu_lsdma only
has lock, funcs, and inst_mask here, so building amdgpu_kms.c fails and
breaks git bisect.

Those fields are added in the next commit "drm/amdgpu: add lsdma v8 fw
loading support", so moving that patch before this one would keep the
series bisectable.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204142408.9887=
34-1-Frank.Min@amd.com?part=3D4
