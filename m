Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7E8A606A327
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 20:20:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eap8ytwo
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4DE6410E876;
	Wed,  9 Dec 2026 20:20:36 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F0FF210E876
 for <amd-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 20:20:29 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id ED5B060D3D;
 Wed,  9 Dec 2026 20:20:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 93E8D1F00A04;
 Wed,  9 Dec 2026 20:20:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796847628;
 bh=EKmgBFOAItdGaPELbGHLY/eePRr0q7bykslsolG/F2o=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=eap8ytwoliEg4Mg6XKb8bEyRzJAjQY/ryrXEwXUrZyhVHvusBSg5IQqVQwtn+cY8q
 oZH3R25wrd0wIqTXjITVTgq9fXnnRSCcA2AvuwjjFxEYKm2p8JiSXWcYZpzEF7OR2n
 2ZXmm4bLfKWR5vHFnN5sPwSkIUvQhQ41KUdCzSTTTPko1yGYgWMFf7rdL/lo2arAo7
 dl3O31ZXczisuh6pcQJvHHUScyg3f6o9rhbN+QHrWWcIcQha31BanCUJNIR5J4eD7Z
 kR337OVrcsriO0p4zbW2yEN5baHPY4jjsWzCBbLFRZXTmhqLjr9Pr2SvLt7G7n9h2t
 UEIyjuasQOJnw==
Message-ID: <sashiko-outbox-259605@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] drm/amdgpu: filter reported video codecs
To: "Benjamin Cheng" <benjamin.cheng@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261209195704.3637289-2-benjamin.cheng@amd.com>
References: <20261209195704.3637289-1-benjamin.cheng@amd.com>
 <20261209195704.3637289-2-benjamin.cheng@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 20:20:28 +0000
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

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] drm/amdgpu: wrong VCN instance indexing in
  amdgpu_vcn_codec_disabled()
- [Medium] drm/amdgpu: amdgpu_vcn_codec_disabled() ignores VCN asymmetry
  and vcn_config
- [Medium] drm/amdgpu: amdgpu_discovery_get_vcn_info() ignores instance
  count and num
- [Low] drm/amdgpu: reuse amdgpu_device_ip_is_valid() in
  amdgpu_video_codec_disabled()
--

commit 4848cf433069a290f6dce321bf8b9b9b09a9378f
Author: Benjamin Cheng <benjamin.cheng@amd.com>

drm/amdgpu: filter reported video codecs

This commit adds amdgpu_video_codec_disabled() and uses it in
amdgpu_info_ioctl() to filter fused-off VCN codecs out of the
AMDGPU_INFO_VIDEO_CAPS query results.

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_kms.c b/drivers/gpu/drm/am=
d/amdgpu/amdgpu_kms.c
> index d540ed1f365ef..0af83b88db5f8 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_kms.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_kms.c
> @@ -643,6 +643,18 @@ static int amdgpu_hw_ip_info(struct amdgpu_device *a=
dev,
>  	return 0;
>  }
> =20
> +static bool amdgpu_video_codec_disabled(struct amdgpu_device *adev, u32 =
codec_idx)
> +{
> +	struct amdgpu_ip_block *ip_block;
> +
> +	/* UVD/VCE based ASICs don't have a fuse mask */
> +	ip_block =3D amdgpu_device_ip_get_ip_block(adev, AMD_IP_BLOCK_TYPE_VCN);
> +	if (ip_block && ip_block->status.valid)
> +		return amdgpu_vcn_codec_disabled(adev, codec_idx);
> +
> +	return false;
> +}

[Severity: Medium]
Does amdgpu_vcn_codec_disabled() index vcn_codec_disable_mask by logical
VCN instance on ASICs that compact num_vcn_inst?

In amdgpu_discovery_set_ip_blocks(), amdgpu_discovery_get_vcn_info()
populates inst[v].vcn_codec_disable_mask by physical index before
aqua_vanjaram_init_soc_config() and soc_v1_0_init_soc_config() clear
harvest_config and compact num_vcn_inst via hweight32(inst_mask).

drivers/gpu/drm/amd/amdgpu/amdgpu_vcn.c:amdgpu_vcn_codec_disabled() {
	...
	for (i =3D 0; i < adev->vcn.num_vcn_inst; i++) {
		if (adev->vcn.harvest_config & (1 << i))
			continue;
		if (!(adev->vcn.inst[i].vcn_codec_disable_mask & disable_bit))
			return false;
	}
	...
}

If a lower-numbered physical instance such as VCN0 is harvested on those
ASICs, amdgpu_vcn_codec_disabled() inspects the harvested inst[0] slot
and skips active instances at indices >=3D num_vcn_inst, causing
AMDGPU_INFO_VIDEO_CAPS to misreport codec support to userspace.

Using GET_INST(VCN, i) or compacting vcn_codec_disable_mask when
compacting num_vcn_inst would keep the indices aligned.

[Severity: Low]
Could amdgpu_video_codec_disabled() call
amdgpu_device_ip_is_valid(adev, AMD_IP_BLOCK_TYPE_VCN) from amdgpu_ip.c
instead of duplicating the IP block lookup and status.valid check?

[ ... ]

> @@ -1365,6 +1377,9 @@ int amdgpu_info_ioctl(struct drm_device *dev, void =
*data, struct drm_file *filp)
>  		for (i =3D 0; i < codecs->codec_count; i++) {
>  			int idx =3D codecs->codec_array[i].codec_type;
> =20
> +			if (amdgpu_video_codec_disabled(adev, idx))
> +				continue;

[Severity: Medium]
Can amdgpu_vcn_codec_disabled() falsely advertise unavailable codecs when
VCN instances are asymmetric or disabled via vcn_config?

On VCN 3.0 and VCN 4.0, only VCN0 supports AV1 (vcn_v3_0_limit_sched()
and vcn_v4_0_limit_sched()), yet amdgpu_vcn_codec_disabled() returns
false if any non-harvested instance has the bit clear.  An unharvested
VCN1 with the bit clear will still advertise AV1 when VCN0 fuses it off.

In addition, vcn_v3_0_dec_msg() and vcn_v4_0_dec_msg() allow H264, HEVC,
and VP9 to schedule on any instance without checking
vcn_codec_disable_mask, so advertising a codec enabled on only one
instance can still dispatch jobs onto a fused-off instance.

On VCN 3.0 SR-IOV, vcn_v3_0_early_init() forces harvest_config to 0 while
vcn_v3_0_hw_init() disables decode and encode rings separately via
vcn_config.  Because direction and vcn_config are ignored, a disabled
instance can mask a fused-off codec and cause userspace jobs to fail.

[Severity: Medium]
Now that AMDGPU_INFO_VIDEO_CAPS exposes vcn_codec_disable_mask to
userspace, is amdgpu_discovery_get_vcn_info() parsing the VCN_INFO table
correctly?

In discovery.h, struct vcn_info_v1_0 defines num_of_instances as the
number of used entries in instance_info[] and instance_num as the target
VCN IP instance, but amdgpu_discovery_get_vcn_info() ignores both:

drivers/gpu/drm/amd/amdgpu/amdgpu_discovery.c:amdgpu_discovery_get_vcn_info=
() {
	...
		for (v =3D 0; v < adev->vcn.num_vcn_inst; v++) {
			adev->vcn.inst[v].vcn_codec_disable_mask =3D
				le32_to_cpu(vcn_info->v1.instance_info[v].fuse_data.all_bits);
		}
	...
}

If firmware populates only active entries on a harvested GPU (for example
num_of_instances =3D 1 with instance_num =3D 1 when VCN0 is harvested), VCN=
1's
mask is written into inst[0] (skipped via harvest_config) and inst[1]
reads an unused entry, misreporting codec capabilities to userspace.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209195704.3637=
289-1-benjamin.cheng@amd.com?part=3D2
