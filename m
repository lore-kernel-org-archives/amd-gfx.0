Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D61B606A31D
	for <amd-gfx@archiver.kernel.org>; Fri, 18 Dec 2026 03:27:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YPZyApmT
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2790210E8BC;
	Fri, 18 Dec 2026 03:27:02 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6E0C610E8BC
 for <amd-gfx@lists.freedesktop.org>; Fri, 18 Dec 2026 03:26:56 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 251994029C;
 Fri, 18 Dec 2026 03:26:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E7CB41F000D9;
 Fri, 18 Dec 2026 03:26:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797564416;
 bh=QScCesl8/iL/u3VYe3QXOClaBFni78WhW5Pgp7S2FM0=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=YPZyApmTWJ8W1l7AdQ03oKVKOG24qr7sV8RELXvgqXTD3PjbBulmC73ALu8jdLjc5
 m7t3mZYV0ngbUnn6ajm15J2XxaAQqrLRC8poZdn8U5VGcuH/lX+6yytJfXP4uo36k3
 0+lBbSmgdugkl1as1/u7XGll+ceYKU6R6CoDUb7SVKYf/7pC6MeQEWLDpkV1LeLcQM
 mR9PZoG6Zd6lKOT3RtPUlb6ihJJ5W0s2U5Js4ZeFUnw1Ae8YhqG7DVl+m4bmq63eFj
 IpG6LsNcID1cD7e82cesdTLUe5cFaYrCLO8uDeEziqrK/PaJzGIckjD/CPQEfVv9zF
 hkPk4sYxcw4/Q==
Message-ID: <sashiko-outbox-276651@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/amdgpu/gfx9: Enable cleaner shader support for
 GFX9.5.0 GPUs
To: "Srinivasan Shanmugam" <srinivasan.shanmugam@amd.com>
Cc: amd-gfx@lists.freedesktop.org
In-Reply-To: <20261218031043.89498-1-srinivasan.shanmugam@amd.com>
References: <20261218031043.89498-1-srinivasan.shanmugam@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 03:26:55 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] drm/amdgpu: GC 9.5.0 cleaner shader only clears 64 KB of per-CU
  LDS
- [Medium] drm/amdgpu: GC 9.5.0 compute rings take
  enforce_isolation_mutex when off
--

commit 034d18ec53ab701798a46b6fbd41ac5269d044a5
Author: Srinivasan Shanmugam <srinivasan.shanmugam@amd.com>

drm/amdgpu/gfx9: Enable cleaner shader support for GFX9.5.0 GPUs

This commit adds IP_VERSION(9, 5, 0) to the cleaner shader setup in
gfx_v9_4_3_sw_init(), reusing gfx_9_4_3_cleaner_shader_hex and enabling
it when MEC firmware is version 30 or later.

> diff --git a/drivers/gpu/drm/amd/amdgpu/gfx_v9_4_3.c b/drivers/gpu/drm/am=
d/amdgpu/gfx_v9_4_3.c
> index cb740bd7fb189..bfdf8149188eb 100644
> --- a/drivers/gpu/drm/amd/amdgpu/gfx_v9_4_3.c
> +++ b/drivers/gpu/drm/amd/amdgpu/gfx_v9_4_3.c
> @@ -996,19 +996,28 @@ static int gfx_v9_4_3_sw_init(struct amdgpu_ip_bloc=
k *ip_block)
>  {
>  	int i, j, k, r, ring_id, xcc_id, num_xcc;
>  	struct amdgpu_device *adev =3D ip_block->adev;
> +	u32 gc_version =3D amdgpu_ip_version(adev, GC_HWIP, 0);
> +	u32 min_mec_fw_version;
> =20
> -	switch (amdgpu_ip_version(adev, GC_HWIP, 0)) {
> +	switch (gc_version) {
>  	case IP_VERSION(9, 4, 3):
>  	case IP_VERSION(9, 4, 4):
> +	case IP_VERSION(9, 5, 0):
> +		min_mec_fw_version =3D
> +			gc_version =3D=3D IP_VERSION(9, 5, 0) ? 30 : 153;
>  		adev->gfx.cleaner_shader_ptr =3D gfx_9_4_3_cleaner_shader_hex;
> -		adev->gfx.cleaner_shader_size =3D sizeof(gfx_9_4_3_cleaner_shader_hex);
> -		if (adev->gfx.mec_fw_version >=3D 153) {
> -			adev->gfx.enable_cleaner_shader =3D true;
> -			r =3D amdgpu_gfx_cleaner_shader_sw_init(adev, adev->gfx.cleaner_shade=
r_size);
> -			if (r) {
> -				adev->gfx.enable_cleaner_shader =3D false;
> -				dev_err(adev->dev, "Failed to initialize cleaner shader\n");
> -			}
> +		adev->gfx.cleaner_shader_size =3D
> +			sizeof(gfx_9_4_3_cleaner_shader_hex);

[Severity: High]
Does gfx_9_4_3_cleaner_shader_hex leave per-CU LDS above 64 KB uncleared
on GC 9.5.0?

The GC 9.4.3 cleaner shader hardcodes 64 iterations with a 1024-byte stride
(64 KB total per CU) instead of querying SQ_WAVE_LDS_ALLOC:

drivers/gpu/drm/amd/amdgpu/gfx_v9_4_3_cleaner_shader.asm {
    ...
  s_mov_b32     s2, 0x00000003f               // 64 loop iteraions
  s_mov_b32     m0, 0xffffffff
  // Clear all of LDS space
  // Each FirstWave of WorkGroup clears 64kbyte block
=20
label_001F:
  ds_write2_b64  v1, v[2:3], v[2:3] offset1:32
  ds_write2_b64  v1, v[4:5], v[4:5] offset0:64 offset1:96
  v_add_co_u32     v1, vcc, 0x00000400, v1
  s_sub_u32     s2, s2, 1
  s_cbranch_scc0  label_001F
    ...
}

Unlike GC 9.4.3 and 9.4.4, GC 9.5.0 has more than 64 KB of LDS per CU (as
seen in amdgpu_trap_cwsr_get_wg_ctxt_size_per_cu()).

With this shader, amd-smi reset -l and enforce_isolation report success
while leaving LDS above 64 KB unscrubbed, allowing a subsequent user's
compute shader to read residual data from a prior workload.

> +
> +		if (adev->gfx.mec_fw_version < min_mec_fw_version)
> +			break;
> +
> +		adev->gfx.enable_cleaner_shader =3D true;

[Severity: Medium]
Can setting enable_cleaner_shader here cause every GC 9.5.0 compute
submission to contend on adev->enforce_isolation_mutex even when isolation
is disabled?

Previously, amdgpu_gfx_enforce_isolation_ring_begin_use() and
amdgpu_gfx_enforce_isolation_ring_end_use() returned early on GC 9.5.0.
With enable_cleaner_shader set, every amdgpu_ib_schedule() on
gfx_v9_4_3_ring_funcs_compute takes the device-wide mutex three times.

begin_use acquires it twice back-to-back (once in
amdgpu_gfx_enforce_isolation_wait_for_kfd() and again to re-check
enforce_isolation[idx]), and end_use acquires it a third time, even under
the default enforce_isolation=3D0.

This adds cross-ring contention across all compute rings and stalls
submissions on non-isolated XCP partitions whenever another partition holds
enforce_isolation_mutex in amdgpu_gfx_enforce_isolation_handler().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218031043.8949=
8-1-srinivasan.shanmugam@amd.com?part=3D1
