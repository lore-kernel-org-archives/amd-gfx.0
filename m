Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA958606A32C
	for <amd-gfx@archiver.kernel.org>; Fri, 18 Dec 2026 05:41:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZlquB6at
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6AB9610F00C;
	Fri, 18 Dec 2026 05:41:27 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6FEF810F00C
 for <amd-gfx@lists.freedesktop.org>; Fri, 18 Dec 2026 05:41:21 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id D9B1F61400;
 Fri, 18 Dec 2026 05:41:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8055C1F000D9;
 Fri, 18 Dec 2026 05:41:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797572480;
 bh=PI4oVfC6bnI1hC84p2kZ26xCtKw7lFAG4afn6dt2W1o=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=ZlquB6atMyBRa837Hp+K0OuFao+hgUNJk9X0yX4UtobaOQq8+4tbVzw0pJZXpZpEk
 RxlUzcl+mNuLkQFTm1zDZ+Iqdd8Aa5rp541lLoFzHD2kW3CsUn5B6hTVrmyLrdqBUl
 wCmN2sad+r/dBF6RJESZzViSYEyHeVJZWy6DDi7j5f4v0cu8GQ1FKLTeyVr/vC/mso
 ewpmc1kWr+lUqod9sFiG3p/qUkUSku5QOj/f5ulQDnE9ZNnGDI/YMy/TzcF4mUTXSd
 k/rI+50OAHrWRe5kUrv09QaxwzSCNmSkCEygFXTeqS5xVMm4uyFZ45DKERWpOip+Hi
 EdTN6HZBjpRdQ==
Message-ID: <sashiko-outbox-276774@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v15 8/9] drm/amdgpu: add NVE queue types and context
 support
To: "Ruijing Dong" <ruijing.dong@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261218051609.2976483-9-ruijing.dong@amd.com>
References: <20261218051609.2976483-1-ruijing.dong@amd.com>
 <20261218051609.2976483-9-ruijing.dong@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 05:41:20 +0000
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/amdgpu: NVE ring wipe and spurious fence signal after
  wake failure
--

commit 1ee6e5a8dcc214bf322d1fea87fcef73d8d40dab
Author: Ruijing Dong <ruijing.dong@amd.com>

drm/amdgpu: add NVE queue types and context support

This commit registers one context entity per NVE queue type, names the
NVE engines in fdinfo, sets the ring IB limit and scheduler submission
depth for NVE queues, and wires up NVE ring reset support checks.

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c b/drivers/gpu/drm/a=
md/amdgpu/amdgpu_ring.c
> index ba09c8760bf83..349275e69200a 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c

[ ... ]

> @@ -238,6 +246,14 @@ int amdgpu_ring_init(struct amdgpu_device *adev, str=
uct amdgpu_ring *ring,
>  		sched_hw_submission =3D 8;
>  	else if (ring =3D=3D &adev->sdma.instance[0].page)
>  		sched_hw_submission =3D 256;
> +	if (ring->funcs->type =3D=3D AMDGPU_RING_TYPE_NVE_DEC ||
> +	    ring->funcs->type =3D=3D AMDGPU_RING_TYPE_NVE_JPEG ||
> +	    ring->funcs->type =3D=3D AMDGPU_RING_TYPE_NVE_ENC ||
> +	    ring->funcs->type =3D=3D AMDGPU_RING_TYPE_NVE_VPP ||
> +	    ring->funcs->type =3D=3D AMDGPU_RING_TYPE_NVE_AES_0 ||
> +	    ring->funcs->type =3D=3D AMDGPU_RING_TYPE_NVE_AES_1 ||
> +	    ring->funcs->type =3D=3D AMDGPU_RING_TYPE_NVE_VPP_ML)
> +		sched_hw_submission =3D 4;

[Severity: Medium]
Can setting sched_hw_submission =3D 4 allow a second job to wipe an
unexecuted first job and its VM flush from the ring after a power-on
failure?

When vinst->set_pg_state() fails in amdgpu_nve_ring_begin_use(), it
returns with BIT(q) still clear in vinst->queues_up.
amdgpu_ib_schedule() still emits job 1's VM_INVALIDATE, IB, and fences
and updates id->last_flush, while the doorbell write is a no-op.

With sched_hw_submission =3D 4, job 2 can dispatch before job 1 times out
with job->vm_needs_flush =3D false from the updated id->last_flush.  If
job 2's set_pg_state() retry succeeds, nve_v0_5_add_queues() ->
nve_v0_5_init_ring_ctx() zeros ring->wptr and clears the ring.

Job 2 then runs against stale page tables, and when it completes,
amdgpu_fence_process() advances last_seq across job 1's sequence numbers
and signals job 1's fences with error 0 instead of letting it time out.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218051609.2976=
483-1-ruijing.dong@amd.com?part=3D8
