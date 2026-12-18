Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D11F4606A32D
	for <amd-gfx@archiver.kernel.org>; Fri, 18 Dec 2026 09:22:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m81KJ3G0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6DF5511352E;
	Fri, 18 Dec 2026 09:22:39 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2F371113535
 for <amd-gfx@lists.freedesktop.org>; Fri, 18 Dec 2026 09:22:33 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 14A1B433F1;
 Fri, 18 Dec 2026 09:22:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DA00B1F000D9;
 Fri, 18 Dec 2026 09:22:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797585753;
 bh=bNEPLZ8PVd0IQ/ZSlNJn4ppcLYsYAzG/wHdOGrRdIeg=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=m81KJ3G0tb0Bni6dxrMw5qgNA00IaEQ5g8D0eNtX31DT7a+Me7Svrru2UAXgZ+g3M
 2aesnGQ0+ymSGUDxesAd0xifxTALtfSbUzqmI5MbD5CARJfiwmQ1DAucGiP73rYqDT
 mBW7tDEJh0JrY52zpOGAdLKaf7MbszC1s4q8te2mwSBp+Klmc6sqJglTXuan9PRJOJ
 AuNIBpC1RGv0FyrYF0BkmB4ixljv12KRYz2GhTEEfzXEY/RzDFFKyIHgI6EaTu++sl
 fobN1A/cwhla7TgDn/xA5rz5Ajr1kAAT6o8wpng7e+A54Z0VCpHynvP+NiEcYn4qDG
 p0nJSlHQSOy1g==
Message-ID: <sashiko-outbox-277153@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 1/2] drm/amd/display: don't release an MST payload
 that holds no time slots
To: "Bart Verwilst" <bart@verwilst.be>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261217202644.10361-2-bart@verwilst.be>
References: <20261217202644.10361-1-bart@verwilst.be>
 <20261217202644.10361-2-bart@verwilst.be>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 09:22:32 +0000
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] drm/amd/display: double drm_dp_mst_put_port_malloc() on
  repeated MST dealloc
- [Low] drm/amd/display: Fixes tag cites 83a79dd6f4fb instead of
  5aa1dfcdf0a4
- [Low] drm/amd/display: driver reaches into internal DRM MST payload
  state fields
--

commit b5de550dc9bf7a7c4f5e588aa7f52672541f35d9
Author: Bart Verwilst <bart@verwilst.be>

> drm/amd/display: don't release an MST payload that holds no time slots
>
> dm_helpers_dp_mst_update_mst_mgr_for_deallocation() calls
> drm_dp_remove_payload_part2() unconditionally. That function decrements
> payload_count and moves next_start_slot back by the payload's time
> slots. If the payload was never added with drm_dp_add_payload_part1(),
> or was already released, both counters underflow. Every payload
> allocated afterwards then starts at a bogus slot and ACT never
> completes.
>
> This can happen when the same stream is disabled twice, e.g. first by
> link_set_all_streams_dpms_off_for_link() during a destructive link
> verification and then again when userspace disables its CRTC, or when
> the stream enable was aborted before its payload was allocated.
>
> drm_dp_add_payload_part1() sets vc_start_slot and
> drm_dp_remove_payload_part2() resets it to -1, so a negative
> vc_start_slot means there is nothing to release. Skip the time slot
> accounting in that case, but still drop the port reference of a deleted
> payload and mark it unallocated, as drm_dp_remove_payload_part2() would.
>
> Fixes: 83a79dd6f4fb ("drm/amd/display: adjust flow for deallocation mst p=
ayload")
> Signed-off-by: Bart Verwilst <bart@verwilst.be>

[Severity: Low]
Should the Fixes tag point to 5aa1dfcdf0a4 ("drm/mst: Refactor the flow for
payload allocation/removement") instead?

Commit 83a79dd6f4fb ("drm/amd/display: adjust flow for deallocation mst
payload") only moved the existing drm_dp_remove_payload_part2() call.  The
earlier refactor was what dropped the vc_start_slot =3D=3D -1 guard when
splitting payload removal into part1 and part2.

> diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_helpers.c b/=
drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_helpers.c
> index 0863628c9d67c..26b4d600c3b5f 100644
> --- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_helpers.c
> +++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_helpers.c
> @@ -550,10 +550,35 @@ void dm_helpers_dp_mst_update_mst_mgr_for_deallocat=
ion(
[ ... ]
> +	if (new_payload->vc_start_slot >=3D 0) {
> +		dm_helpers_construct_old_payload(mst_mgr, mst_state,
> +						 new_payload, &old_payload);
> +		drm_dp_remove_payload_part2(mst_mgr, mst_state, &old_payload,
> +					    new_payload);
> +	} else {
> +		drm_dbg_kms(mst_mgr->dev,
> +			    "MST payload for VCPI %d holds no time slots, nothing to release\=
n",
> +			    new_payload->vcpi);
> +		/*
> +		 * Still do what drm_dp_remove_payload_part2() does apart from
> +		 * the time slot accounting: drop the port reference of a
> +		 * deleted payload, which drm_dp_mst_destroy_state() skips, and
> +		 * mark the payload as unallocated.
> +		 */
> +		if (new_payload->delete)
> +			drm_dp_mst_put_port_malloc(new_payload->port);

[Severity: High]
Can this double-put new_payload->port and trigger a use-after-free when a
payload is deallocated twice against the same mst_state?

Each payload owns one port->malloc_kref reference.  On the first release,
drm_dp_remove_payload_part2() drops that reference and resets vc_start_slot
to -1, but leaves new_payload->delete set because drm_dp_mst_destroy_state()
checks !pos->delete to avoid a second put.

CPU0 (atomic commit)            CPU1 (HPD worker)
drm_atomic_helper_swap_state()
  installs mst_state
  (delete=3D1, vc_start_slot>=3D0)
                                handle_hpd_irq_helper()
                                  mutex_lock(&dm->dc_lock)
                                  ... -> deallocate_mst_payload()
                                    drm_dp_remove_payload_part2()
                                      vc_start_slot =3D -1
                                      drm_dp_mst_put_port_malloc()
                                  mutex_unlock(&dm->dc_lock)
amdgpu_dm_commit_streams()
  mutex_lock(&dm->dc_lock)
  dc_commit_streams()
    ... -> deallocate_mst_payload()
      vc_start_slot < 0, delete =3D=3D 1
      drm_dp_mst_put_port_malloc()  <-- double put / use-after-free

Underflowing port->malloc_kref frees struct drm_dp_mst_port while
aconnector->mst_output_port still references it.  Tracking whether the port
reference has already been dropped (or handling this state transition inside
drm_dp_remove_payload_part2()) would avoid the double put.

> +		new_payload->payload_allocation_status =3D
> +			DRM_DP_MST_PAYLOAD_ALLOCATION_NONE;
> +	}

[Severity: Low]
Should this cleanup live in drm_dp_remove_payload_part2() instead of
reaching into payload->delete and payload->payload_allocation_status here?

No other DRM driver accesses those fields outside drm_dp_mst_topology.c.
Duplicating the tail of drm_dp_remove_payload_part2() couples amdgpu_dm to
drm_dp_mst_destroy_state()'s internal port refcounting convention; guarding
vc_start_slot < 0 in the MST helper would keep that contract encapsulated.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217202644.1036=
1-1-bart@verwilst.be?part=3D1
