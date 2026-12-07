Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AB17606A31D
	for <amd-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 17:42:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Puidno95
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 23C6910F514;
	Mon,  7 Dec 2026 17:41:57 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 22A3010E29F
 for <amd-gfx@lists.freedesktop.org>; Mon,  7 Dec 2026 17:41:51 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 51B67601D9;
 Mon,  7 Dec 2026 17:41:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F018D1F0093B;
 Mon,  7 Dec 2026 17:41:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796665310;
 bh=hNBHZf1mnBV76V3Lk+h9vFLUPjA9g1p8abGinkNgvsQ=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=Puidno95XOUa1TxnbWwg5TJUoO3h8ysdL3RznKnJDYg7eh30DN9eIHIzmpko7udRG
 EPuEWyy4bxIxLaoz5PFv/LFyz3OkffhJtO5D3n22fM6sSyKDQB+QHg1wfqrYX4E4/1
 ng/D6MUEwMfa//x3XftawXF0qgs0RuxlW8lGWauJarlBVadon9uQzioPbWnY3rx1Ek
 iBRzELSOIuBKZCZXY2/jLZoFQPuo83lgzKahslAVHYImNbIGqLPVUBH9/mxUmryKVf
 jryABJuQASMY2oS1SEPyF0OMjGc1HhEBUc4IT7Jr06itmJ2gsPxpGA7Xpx5SR/LnhK
 xbOWbOFlJSz/A==
Message-ID: <sashiko-outbox-254639@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/4] drm/amdkfd: rebuild CWSR TBA/TMA in VRAM after
 system resume
To: "James Zhu" <James.Zhu@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261207160852.4074298-3-James.Zhu@amd.com>
References: <20261201141500.3346608-1-James.Zhu@amd.com>
 <20261207160852.4074298-1-James.Zhu@amd.com>
 <20261207160852.4074298-3-James.Zhu@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 17:41:49 +0000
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
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/amdkfd: unsynchronized amdgpu_device_flush_hdp() races
  with GPU reset
- [Low] drm/amdkfd: hash_for_each_rcu() under SRCU triggers
  PROVE_RCU_LIST warning
--

commit a979a6aff34c8d397a3afb4f500d2c7d419c481f
Author: James Zhu <James.Zhu@amd.com>

drm/amdkfd: rebuild CWSR TBA/TMA in VRAM after system resume

This commit mirrors the first-level TMA fields in struct qcm_process_device
under a new cwsr_lock, rebuilds VRAM-backed CWSR buffers on system resume,
holds a runtime PM reference while a VRAM CWSR buffer exists, and flushes
HDP after writing to VRAM CWSR buffers.

> diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_process.c b/drivers/gpu/drm/a=
md/amdkfd/kfd_process.c
> index 4750a8e5fd916..d63c07460451a 100644
> --- a/drivers/gpu/drm/amd/amdkfd/kfd_process.c
> +++ b/drivers/gpu/drm/amd/amdkfd/kfd_process.c

[ ... ]

> +void kfd_process_restore_cwsr(struct kfd_dev *kfd)
> +{
> +	struct kfd_process *p;
> +	bool rebuilt =3D false;
> +	unsigned int temp;
> +	int i, idx;
> +
> +	mutex_lock(&kfd_processes_mutex);
> +	idx =3D srcu_read_lock(&kfd_processes_srcu);
> +	hash_for_each_rcu(kfd_processes_table, temp, p, kfd_processes) {

[Severity: Low]
Does hash_for_each_rcu() here trigger an RCU_LOCKDEP_WARN splat when
CONFIG_PROVE_RCU_LIST is enabled?

hash_for_each_rcu() expands to hlist_for_each_entry_rcu() without a
lockdep condition, checking rcu_read_lock_any_held().  Neither
srcu_read_lock() nor kfd_processes_mutex satisfies that check, so system
or vga_switcheroo resume warns "RCU-list traversed in non-reader section!".

Since kfd_processes_mutex already serializes mutations to
kfd_processes_table, dropping srcu_read_lock() and using plain
hash_for_each() (as in kfd_cleanup_processes() and
kgd2kfd_teardown_processes()) avoids the warning.

[ ... ]

> @@ -1609,20 +1681,23 @@ static int kfd_process_device_init_cwsr_dgpu(stru=
ct kfd_process_device *pdd)

[ ... ]

> +	mutex_unlock(&qpd->cwsr_lock);
> =20
> -	/* Copy CWSR ISA to buffer using appropriate accessor */
> -	iosys_map_memcpy_to(&qpd->cwsr_map, 0, dev->kfd->cwsr_isa,
> -			    dev->kfd->cwsr_isa_size);
> +	if (qpd->cwsr_map.is_iomem)
> +		amdgpu_device_flush_hdp(dev->adev, NULL);

[Severity: Medium]
Can this amdgpu_device_flush_hdp() call race with a concurrent GPU reset?

kfd_process_device_init_cwsr_dgpu(), kfd_process_set_trap_handler(), and
kfd_process_set_trap_debug_flag() run from ioctl paths without holding
adev->reset_domain->sem.  If a GPU reset holds the write lock,
amdgpu_device_skip_hw_access() hits lockdep_assert_held().

On SR-IOV, amdgpu_kiq_hdp_flush() also submits HDP flush packets to the
KIQ or MES ring during reset, which can desynchronize fence writeback
and cause KIQ polling timeouts; on bare metal, amdgpu_hdp_flush() issues
raw MMIO accesses during the reset.

Guarding each runtime flush with down_read_trylock(&adev->reset_domain->sem)
and up_read(&adev->reset_domain->sem) as in amdgpu_vm_cpu_commit(),
skipping the flush when a reset is in progress, would prevent this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207160852.4074=
298-1-James.Zhu@amd.com?part=3D2
