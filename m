Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED6B1606A31A
	for <amd-gfx@archiver.kernel.org>; Sun, 13 Dec 2026 02:08:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R3m88AoF
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8169410E6D3;
	Sun, 13 Dec 2026 02:08:28 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B698710E6D3
 for <amd-gfx@lists.freedesktop.org>; Sun, 13 Dec 2026 02:08:22 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id B70A7601E1;
 Sun, 13 Dec 2026 02:08:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5ABE41F01563;
 Sun, 13 Dec 2026 02:08:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797127701;
 bh=57CYYfe37FuBRLmFKgK3Iy/+RB233vkY6A+6HoNa7xM=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=R3m88AoFq6Xx3aB0mzY4fOMwvCLwF9xyEQArDY4wWIu705woc8hucibdEl+HOEB40
 EM3AJnvQN2SxbKaqNZmnuor8ygHyxwMqq7Daf762HKy1XmaXfHRPi/VV+O41wgmW0a
 Mgn+ZY/viJ17oN3242hDFz864S47CA+xvyRlL3LZsycg70a3K2Pm1hm9o/IX0VFE6Z
 4dTJ39iNxjOfBoGjF/gcKww9MYNTgedO+2j8DNQDG32xMfbXsHPun6SfGa7ZIMW80u
 4OeeNd507iRTRaoKKXMzi84OI5HqwAzunKAzCOPRPdYGocR05WmDsS+JnqbhE1I+0K
 mSkmOgu+i5vaQ==
Message-ID: <sashiko-outbox-266206@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/5] drm/amdkfd: reject devices without a VM in the
 map and unmap ioctls
To: =?utf-8?b?VmFsbGVtLCBQcmFuZWV0aA==?= <Praneeth.Vallem@amd.com>,
 =?utf-8?b?YW1kLWdmeEBsaXN0cy5mcmVlZGVza3RvcC5vcmc=?=
 <amd-gfx@lists.freedesktop.org>
In-Reply-To: <37ab82617ed6d856b3130997f7aab1861062f01f.1797115442.git.praneeth.vallem@amd.com>
References: <cover.1797115442.git.praneeth.vallem@amd.com>
 <37ab82617ed6d856b3130997f7aab1861062f01f.1797115442.git.praneeth.vallem@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 02:08:21 +0000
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
- [High] drm/amdkfd: in-loop VM check aborts map/unmap after mutating
  earlier GPUs
--

commit 847715d0c0df40a7e196b5927728c021f4ddf0ee
Author: Vallem, Praneeth <Praneeth.Vallem@amd.com>

drm/amdkfd: reject devices without a VM in the map and unmap ioctls

This commit checks peer_pdd->drm_priv inside the per-device loops of
kfd_ioctl_map_memory_to_gpu() and kfd_ioctl_unmap_memory_from_gpu(),
returning -ENODEV when any device in the array has no acquired VM.

> diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_chardev.c b/drivers/gpu/drm/a=
md/amdkfd/kfd_chardev.c
> index df42404361f60..64194cbf1cd0b 100644
> --- a/drivers/gpu/drm/amd/amdkfd/kfd_chardev.c
> +++ b/drivers/gpu/drm/amd/amdkfd/kfd_chardev.c
> @@ -1387,6 +1387,13 @@ static int kfd_ioctl_map_memory_to_gpu(struct file=
 *filep,
>  			err =3D -EINVAL;
>  			goto get_mem_obj_from_handle_failed;
>  		}
> +		/* The TLB flush below uses the VM of every device */
> +		if (!peer_pdd->drm_priv) {
> +			pr_debug("GPU 0x%x has no VM acquired\n",
> +				 devices_arr[i]);
> +			err =3D -ENODEV;
> +			goto get_mem_obj_from_handle_failed;
> +		}
>  		/*
>  		 * The TLB flush below walks the whole array, so every ID is
>  		 * checked. The first n_success were mapped by an earlier call.
> @@ -1493,6 +1500,13 @@ static int kfd_ioctl_unmap_memory_from_gpu(struct =
file *filep,
>  			err =3D -EINVAL;
>  			goto get_mem_obj_from_handle_failed;
>  		}
> +		/* The flush loop below uses the VM of every device */
> +		if (!peer_pdd->drm_priv) {
> +			pr_debug("GPU 0x%x has no VM acquired\n",
> +				 devices_arr[i]);
> +			err =3D -ENODEV;
> +			goto get_mem_obj_from_handle_failed;
> +		}
>  		/*
>  		 * The TLB flush below walks the whole array, so every ID is
>  		 * checked. The first n_success were unmapped by an earlier

[Severity: High]
Can checking peer_pdd->drm_priv inside the mutating loop abort mid-array
and leave earlier GPUs without a sync, TLB flush, or DMA unmap?

With devices_arr =3D [gpu0, gpu1] (gpu0 mapped, gpu1 without a VM),
iteration 0 unmaps gpu0 and decrements mem->mapped_to_gpu_memory.
Iteration 1 then returns -ENODEV and skips syncing mem->sync, flushing
gpu0's TLB, and calling amdgpu_amdkfd_gpuvm_dmaunmap_mem().

Once mem->mapped_to_gpu_memory reaches 0, AMDKFD_IOC_FREE_MEMORY_OF_GPU
passes the mapped check in amdgpu_amdkfd_gpuvm_free_memory_of_gpu() and
DMA-unmaps and frees the BO without syncing mem->sync or flushing
gpu0's TLB, risking an IO_PAGE_FAULT or GPU DMA to freed pages.

kfd_ioctl_map_memory_to_gpu() has the same partial-update issue, leaving
earlier GPUs mapped with unsynced page tables and unflushed TLBs.
Validating every entry of devices_arr (both peer_pdd and drm_priv) in a
separate pass before mutating any device would avoid partial state.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797115442.gi=
t.praneeth.vallem@amd.com?part=3D2
