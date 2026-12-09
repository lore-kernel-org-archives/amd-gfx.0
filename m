Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44907606A31A
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 20:16:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LIt2bgXI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C7ABB112672;
	Wed,  9 Dec 2026 20:16:15 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 39A1910E89E
 for <amd-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 20:16:09 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id E4076400EA;
 Wed,  9 Dec 2026 20:16:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B5C521F0092B;
 Wed,  9 Dec 2026 20:16:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796847368;
 bh=D80u5ly4v7YaI+E5C2ga8mrSEI47PfYBbsx2yQ+xNJc=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=LIt2bgXIc3w/QGJOPie7fobS7eaygvdTgr/5oEbY2lz0Dmsznyp2GUrDIeT6Mukt3
 3R91euUXJ0zlQ0s4Vu8mamDQe5fmmU2sBIaiRTCxciORBNmTxvsOGJd5vjPJmYEVpZ
 sdHw9cxn5UI1/Nx8ndu43Dvea0FDMioRcFmqnIzdz9jCw+pr67t+N+EsZkkWIxTNED
 oJPu8q5ksnvZkeZZ0TBbXDkrPqTCvO9m27nhjKLLyrEZPIbC04L4U4W5DYJ3L13llD
 p9CwC7YOzKOuiPvhTTYEwVO6VljG4F74FF3yRQVJTqhVBn8iIxXqOoIrvyowpVYZXu
 Vs8IyOGgQ/dsA==
Message-ID: <sashiko-outbox-259596@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] drm/amdgpu/vcn: add a helper for reading the codec
 disable mask
To: "Benjamin Cheng" <benjamin.cheng@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261209195704.3637289-1-benjamin.cheng@amd.com>
References: <20261209195704.3637289-1-benjamin.cheng@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 20:16:08 +0000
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
- [Medium] drm/amdgpu/vcn: amdgpu_vcn_codec_disabled() misindexes
  harvested VCN masks
--

commit 50d4e115841c12e9e294c68099fd0219fae397e9
Author: Benjamin Cheng <benjamin.cheng@amd.com>

drm/amdgpu/vcn: add a helper for reading the codec disable mask

This commit adds amdgpu_vcn_codec_disabled() to check whether a given video
codec is disabled across all non-harvested VCN instances.

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_vcn.c b/drivers/gpu/drm/am=
d/amdgpu/amdgpu_vcn.c
> index 1df2725d31e0c..36539535b694e 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vcn.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vcn.c

[ ... ]

> +bool amdgpu_vcn_codec_disabled(struct amdgpu_device *adev, u32 codec_idx)
> +{

[ ... ]

> +	for (i =3D 0; i < adev->vcn.num_vcn_inst; i++) {
> +		if (adev->vcn.harvest_config & (1 << i))
> +			continue;
> +		if (!(adev->vcn.inst[i].vcn_codec_disable_mask & disable_bit))
> +			return false;
> +	}
> +
> +	return true;
> +}

[Severity: Medium]
Does this loop misindex vcn_codec_disable_mask on platforms that compact
num_vcn_inst after IP discovery?

amdgpu_discovery_get_vcn_info() populates vcn_codec_disable_mask at physical
VCN indices before amdgpu_discovery_init_soc_config() runs.
aqua_vanjaram_init_soc_config() and soc_v1_0_init_soc_config() then clear
harvest_config and compact num_vcn_inst without compacting the disable mask=
s.

If a lower-numbered physical VCN instance is harvested (for example, VCN0 on
a 4-VCN GPU, leaving num_vcn_inst =3D=3D 3 and harvest_config =3D=3D 0), th=
is reads
the harvested slot at inst[0] and skips active VCN3 at inst[3].  As a resul=
t,
AMDGPU_INFO_VIDEO_CAPS can misreport whether a codec is supported or disabl=
ed.

Should this index adev->vcn.inst[] via GET_INST(VCN, i), or compact
vcn_codec_disable_mask when num_vcn_inst is compacted?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209195704.3637=
289-1-benjamin.cheng@amd.com?part=3D1
