Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7FA9606A31D
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 07:20:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hr1ZPW2C
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4C71B10F980;
	Wed,  9 Dec 2026 07:20:25 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D8AAD10F980
 for <amd-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 07:20:18 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 8718841467;
 Wed,  9 Dec 2026 07:20:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 587191F0092B;
 Wed,  9 Dec 2026 07:20:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796800818;
 bh=aHGc9iUedklGxai2MxW6fxSf7bw/Z+LcVpbmmrwwO6E=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=Hr1ZPW2CiMlNPU4ewgH0d563SFMNCNsG8qrAtp8SH6pVjJ3n0duwV9bKOHOP9LSex
 SiRPe7B67ko8V1a1Nhl7syD1qPxWPjfp8gDAhukM19n8oamQIgu8D71a6l5mLe1PTj
 PLtnfflYWvrFvLOgBEqL2LoghbwT8UWTO5z+li1u41Sc7Nd/xgjUghWEvZU3hTeLzh
 tbOn2pIJWKpFs5VbclsO8Jp4Wu1j+25FDkoXC1SfgZWMzNBmx4hOxQkRVTXOjBf5VL
 +kMgKm/958pZwk+g4oaoRJWAoloFj8GGR4xDBUvSJBd7MCKCQ7rgGarXTFKyWFJe36
 snjhW0gLMusJA==
Message-ID: <sashiko-outbox-258212@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/amdkfd: optimize runlist updates when eviction
 leaves queues unchanged
To: "Perry Yuan" <perry.yuan@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261209070318.231348-1-perry.yuan@amd.com>
References: <20261209070318.231348-1-perry.yuan@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 07:20:17 +0000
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
- [Medium] drm/amdkfd: masking -EIO during GPU reset in
  evict_process_queues_cpsch()
--

commit 23424324a02e84cb82817e51556e6d9e226df96a
Author: Perry Yuan <perry.yuan@amd.com>

drm/amdkfd: optimize runlist updates when eviction leaves queues unchanged

This commit skips calling execute_queues_cpsch() in
evict_process_queues_cpsch() and restore_process_queues_cpsch() on HWS
devices when the process had no active queues on that device and is not
being debugged.

> diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_device_queue_manager.c b/driv=
ers/gpu/drm/amd/amdkfd/kfd_device_queue_manager.c
> index 9b0eb3abae879..3bd658101267d 100644
> --- a/drivers/gpu/drm/amd/amdkfd/kfd_device_queue_manager.c
> +++ b/drivers/gpu/drm/amd/amdkfd/kfd_device_queue_manager.c

[ ... ]

> @@ -1548,11 +1550,16 @@ static int evict_process_queues_cpsch(struct devi=
ce_queue_manager *dqm,
> =20
>  	if (!dqm->dev->kfd->shared_resources.enable_mes) {
>  		pdd->last_evict_timestamp =3D get_jiffies_64();
> -		retval =3D execute_queues_cpsch(dqm,
> -					      qpd->is_debug ?
> -					      KFD_UNMAP_QUEUES_FILTER_ALL_QUEUES :
> -					      KFD_UNMAP_QUEUES_FILTER_DYNAMIC_QUEUES, 0,
> -					      USE_DEFAULT_GRACE_PERIOD);
> +		/* Resubmitting the runlist preempts the queues of every
> +		 * process on this device. Skip it if this process had no
> +		 * active queue here, because the runlist is unchanged then.
> +		 */
> +		if (runlist_changed || qpd->is_debug)
> +			retval =3D execute_queues_cpsch(dqm,
> +					qpd->is_debug ?
> +					KFD_UNMAP_QUEUES_FILTER_ALL_QUEUES :
> +					KFD_UNMAP_QUEUES_FILTER_DYNAMIC_QUEUES, 0,
> +					USE_DEFAULT_GRACE_PERIOD);
>  	}

[Severity: Medium]
Can skipping execute_queues_cpsch() mask an -EIO return during a GPU reset
in kfd_process_evict_queues()?

kfd_process_evict_queues() continues the loop after -EIO and overwrites r
on each iteration:

drivers/gpu/drm/amd/amdkfd/kfd_process.c:kfd_process_evict_queues() {
    ...
	for (i =3D 0; i < p->n_pdds; i++) {
		...
		r =3D pdd->dev->dqm->ops.evict_process_queues(pdd->dev->dqm,
							    &pdd->qpd);
		if (r && r !=3D -EIO) {
			dev_err(dev, "Failed to evict process queues\n");
			goto fail;
		}
		...
	}

	return r;
}

On an XGMI hive, all pdds share hive->reset_domain->sem, so before this
patch every pdd called execute_queues_cpsch() and returned -EIO during a
reset.  Now, if an earlier pdd with active queues returns -EIO and a later
pdd has no active queues, the later call returns 0 and clobbers r.

As a result, kfd_process_evict_queues() reports success, causing
evict_process_worker() to signal the eviction fence and allow TTM migration
while active queues on the earlier pdd failed to evict.  Preserving -EIO in
a separate variable in kfd_process_evict_queues() would avoid losing it.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209070318.2313=
48-1-perry.yuan@amd.com?part=3D1
