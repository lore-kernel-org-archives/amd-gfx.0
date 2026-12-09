Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE293606A31A
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 21:22:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dIi4g/TH
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 81AC710E2AC;
	Wed,  9 Dec 2026 21:21:58 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id ED7D810E186
 for <amd-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 21:21:50 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id D517140AD5;
 Wed,  9 Dec 2026 21:21:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9A5001F0092B;
 Wed,  9 Dec 2026 21:21:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796851310;
 bh=xJTTP7W1nRHnX8gNpBpv3otlY0u90iudhJ6KCvl8ccM=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=dIi4g/THg79DKOxIsJwj6fdaC/K/EfOA3xtfy1xSLfujAKBxqVdlmeTf7CmFcS2UC
 uHvmtsxUybFT/C1+2C2gX/yjf53OicHPfVHcUDonpWhy0/UYgXRWN+rjNKW0bqLJGh
 b6DsMYkm+k83B0PhZsMPbxDLOMFu1ROQtXV8Ee70fHhPvxeWuVToOV2vOQ2+2Lv7nQ
 lFp5MQnCPrZPINA/tapCWogBNqud8tAucekqA+qAlFVQE9Kx0DzTpF+8Wm6gOQffhO
 y2g40zphKJRkzcec6yJQBq6pujP4CzaFGfjjm7L5lePjPAcnESP0FhQJaRadkvFYKv
 5mD+CKJ0OVQRg==
Message-ID: <sashiko-outbox-259710@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 7/9] drm/amdgpu: wire NVE into IP discovery
To: "Ruijing Dong" <ruijing.dong@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261209210007.564033-8-ruijing.dong@amd.com>
References: <20261209210007.564033-1-ruijing.dong@amd.com>
 <20261209210007.564033-8-ruijing.dong@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 21:21:50 +0000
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

Thank you for your contribution! Sashiko AI review found 10 potential
issues to consider:
- [High] drm/amdgpu: NULL dereference in nve_psp_post_load() for non-PSP
  load_type
- [Medium] drm/amdgpu: unchecked NVE instance shift in
  amdgpu_discovery_reg_base_init()
- [Medium] drm/amdgpu: missing NVE harvest handling leaves nve.inst_mask
  unused
- [Medium] drm/amdgpu: nve_v0_5_sw_init() leaks pinned BOs, rings, and
  firmware on error
- [Medium] drm/amdgpu: amdgpu_nve_early_init() leaks firmware on
  validation or init failure
- [Medium] drm/amdgpu: unvalidated fw-shared log offsets cause OOB read
  in nve fwlog
- [Medium] drm/amdgpu: missing read_lock between nve fwlog read and
  nve_v0_5_cold_init()
- [Medium] drm/amdgpu: premature fence put before amdgpu_ib_free() in
  NVE DSS IB test
- [Medium] drm/amdgpu: missing release/acquire ordering for NVE gated
  and cur_state
- [Medium] drm/amdgpu: nve_v0_5_reset_instance() races with debugfs IB
  tests
--

commit 9ce6f340a87652db90f0a93e4608758a938e53c2
Author: Ruijing Dong <ruijing.dong@amd.com>

drm/amdgpu: wire NVE into IP discovery

This commit maps NVE_HWID and NVE_HWIP in IP discovery, counts NVE
instances and builds the instance mask during register base
initialization, and registers the NVE v0.5.0 and v0.5.1 IP blocks.

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_discovery.c b/drivers/gpu/=
drm/amd/amdgpu/amdgpu_discovery.c
> index 495a4e966d229..5b551bb091180 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_discovery.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_discovery.c

[ ... ]

> @@ -1874,6 +1877,7 @@ static int amdgpu_discovery_reg_base_init(struct am=
dgpu_device *adev)
>  	adev->jpeg.inst_mask =3D 0;
>  	adev->mmhub.inst_mask =3D 0;
>  	adev->lsdma.inst_mask =3D 0;
> +	adev->nve.inst_mask =3D 0;
>  	r =3D amdgpu_discovery_get_table_info(adev, &info, IP_DISCOVERY);
>  	if (r)
>  		return r;

[Severity: Medium]
Is adev->nve.inst_mask missing harvest handling?

NVE_HWID is absent from amdgpu_discovery_read_from_harvest_table() and
amdgpu_discovery_get_harvest_info(), and nothing in the driver reads
adev->nve.inst_mask.  On an ASIC SKU where NVE is listed in the IP
discovery harvest table, sysfs will report it as unharvested and
amdgpu_discovery_set_nve_ip_blocks() will still register and try to
initialize the harvested block.

[ ... ]

> @@ -1958,6 +1962,19 @@ static int amdgpu_discovery_reg_base_init(struct a=
mdgpu_device *adev)
>  						AMDGPU_MAX_LSDMA_INSTANCES);
>  			}
> =20
> +			if (le16_to_cpu(ip->hw_id) =3D=3D NVE_HWID) {
> +				if (adev->nve.num_inst <
> +				    AMDGPU_MAX_NVE_INSTANCES) {
> +					adev->nve.num_inst++;
> +					adev->nve.inst_mask |=3D
> +						(1U << ip->instance_number);
> +				} else {
> +					dev_err(adev->dev, "Too many NVE instances: %d vs %d\n",
> +						adev->nve.num_inst + 1,
> +						AMDGPU_MAX_NVE_INSTANCES);
> +				}
> +			}
> +
>  			if (le16_to_cpu(ip->hw_id) =3D=3D SDMA0_HWID ||
>  			    le16_to_cpu(ip->hw_id) =3D=3D SDMA1_HWID ||
>  			    le16_to_cpu(ip->hw_id) =3D=3D SDMA2_HWID ||

[Severity: Medium]
Can (1U << ip->instance_number) shift out of bounds or truncate when
parsing a non-conforming IP discovery table?

amdgpu_discovery_validate_ip() permits instance numbers up to
HWIP_MAX_INSTANCE (48), while AMDGPU_MAX_NVE_INSTANCES is 1 and
adev->nve.inst_mask is uint16_t.  Values 32..47 trigger 32-bit shift
undefined behavior, values 16..31 truncate to 0 leaving num_inst =3D=3D 1 w=
ith
inst_mask =3D=3D 0, and a non-zero instance number leaves inst_mask out of
sync with amdgpu_discovery_set_nve_ip_blocks(), which only checks
instance 0.

Guarding on inst < AMDGPU_MAX_NVE_INSTANCES like the MMHUB and LSDMA
checks above, and only incrementing num_inst when BIT(inst) is not
already set, avoids both issues.

[Severity: Medium]
Now that incrementing adev->nve.num_inst activates
amdgpu_debugfs_nve_fwlog_init(), can corrupted firmware-shared log offsets
cause an out-of-bounds read in amdgpu_debugfs_nve_fwlog_read()?

amdgpu_debugfs_nve_fwlog_read() validates depth and entry_size from the
shared header, but adds count_off and data_off directly to ctl without
bounds-checking them against the allocated log buffer size:

drivers/gpu/drm/amd/amdgpu/amdgpu_nve.c:amdgpu_debugfs_nve_fwlog_read() {
	...
	count_off  =3D READ_ONCE(ctl->count_buf_off_from_log_ctrl);
	data_off   =3D READ_ONCE(ctl->data_buf_off_from_log_ctrl);
	...
	counts  =3D (uint16_t *)((char *)ctl + count_off);
	msg_buf =3D (char *)ctl + data_off;
	...
}

With amdgpu.nvefw_log enabled, an out-of-range uint32_t offset in
firmware-shared memory can fault the kernel or copy up to 64 KiB of
out-of-bounds memory to userspace.

[Severity: Medium]
Can amdgpu_debugfs_nve_fwlog_read() race with nve_v0_5_cold_init() on
sub->copy_buf, sub->rptr, and ctl?

CPU0 (debugfs read)                CPU1 (runtime ungate / reset)
amdgpu_debugfs_nve_fwlog_read()    nve_v0_5_cold_init()
  read ctl->count_off, data_off
  lock(&sub->read_lock)
  memcpy(sub->copy_buf, ...)
                                     amdgpu_nve_resume()
                                       memset_io(context.cpu_addr, 0)
                                         <-- zeroes copy_buf & ctl
  copy_to_user(..., sub->copy_buf)
                                     nve_v0_5_init_inst_ctx()
                                       sub->rptr =3D 0;
  sub->rptr =3D read_idx;  <-- rptr > hdr->wptr
  unlock(&sub->read_lock)

nve_v0_5_cold_init() runs on NVE v0.5.1 runtime ungates, instance resets,
and system resume without acquiring sub->read_lock, while
amdgpu_debugfs_nve_fwlog_read() also reads ctl fields before taking
sub->read_lock.  This can zero sub->copy_buf during copy_to_user(), leave
sub->rptr past hdr->wptr so later reads dump stale entries, or produce
torn ctl header reads.

[ ... ]

> @@ -3486,6 +3503,29 @@ static int amdgpu_discovery_set_ualink_ip_blocks(s=
truct amdgpu_device *adev)
>  	return 0;
>  }
> =20
> +static int amdgpu_discovery_set_nve_ip_blocks(struct amdgpu_device *adev)
> +{
> +	u32 ver =3D amdgpu_ip_version(adev, NVE_HWIP, 0);
> +
> +	switch (ver) {
> +	case IP_VERSION(0, 5, 0):
> +		amdgpu_device_ip_block_add(adev, &nve_v0_5_0_ip_block);
> +		break;
> +	case IP_VERSION(0, 5, 1):
> +		amdgpu_device_ip_block_add(adev, &nve_v0_5_1_ip_block);
> +		break;
> +	case 0:
> +		/* NVE not present on this ASIC */
> +		break;
> +	default:
> +		dev_warn(adev->dev,
> +			 "unknown nve ip version 0x%x, skipping\n", ver);
> +		break;
> +	}
> +
> +	return 0;
> +}
> +
>  int amdgpu_discovery_set_ip_blocks(struct amdgpu_device *adev)
>  {
>  	int r;

[Severity: Medium]
Once NVE is registered here, does amdgpu_nve_early_init() leak
adev->nve.fw on firmware validation or early probe failure?

When request_firmware() succeeds but amdgpu_ucode_validate() fails,
amdgpu_ucode_request() leaves *fw allocated and relies on the caller to
call amdgpu_ucode_release(&adev->nve.fw), which amdgpu_nve_early_init()
omits on error.  Even when early_init succeeds, amdgpu_ucode_release()
only runs in amdgpu_nve_sw_fini(), which amdgpu_device_ip_fini() skips if
probe fails before nve_v0_5_sw_init() sets status.sw.

[Severity: Medium]
Does nve_v0_5_sw_init() leak pinned kernel BOs, initialized rings, and
adev->nve.fw if amdgpu_ring_init() fails?

On error, nve_v0_5_sw_init() returns directly without calling
amdgpu_ring_fini() on already-initialized rings or amdgpu_nve_sw_fini()
to free context.vcpu_bo, post_load_mem.vcpu_bo, and adev->nve.fw.
Because amdgpu_device_ip_init() only sets status.sw after sw_init()
returns 0, amdgpu_device_ip_fini() will not invoke nve_v0_5_sw_fini()
during probe teardown.

[Severity: Medium]
Can a timed-out NVE decode or JPEG IB test cause a DMA use-after-free on
session_buf in nve_v0_5_dss_ring_test_ib()?

Both wait paths release and clear fence before reaching amdgpu_ib_free():

drivers/gpu/drm/amd/amdgpu/nve_v0_5.c:nve_v0_5_dss_ring_test_ib() {
	...
	r =3D dma_fence_wait_timeout(fence, false, timeout);
	if (r =3D=3D 0)
		r =3D -ETIMEDOUT;
	else if (r > 0)
		r =3D 0;
	dma_fence_put(fence);
	fence =3D NULL;

error:
	amdgpu_ib_free(&session_buf, fence);
	return r;
}

When either the CREATE or DESTROY submission times out, amdgpu_ib_free()
receives NULL instead of the unsignaled fence, returning session_buf to
AMDGPU_IB_POOL_DIRECT while NVE may still access session_buf.gpu_addr.
Passing the live fence to amdgpu_ib_free() before dma_fence_put(), as
nve_v0_5_enc_ring_test_ib() does, avoids premature reuse.

[Severity: Medium]
Is release/acquire ordering missing between vinst->cur_state and
vinst->gated when waking a gated NVE instance?

CPU0 (DEC waking NVE)             CPU1 (JPEG fast path)
amdgpu_nve_ring_begin_use()
  nve_v0_5_set_pg_state_clk_only()
    WRITE_ONCE(cur_state, UNGATE)
  WRITE_ONCE(gated, false)
                                  amdgpu_nve_ring_begin_use()
                                    amdgpu_nve_queue_ready()
                                      READ_ONCE(gated) -> false
                                  amdgpu_ring_commit()
                                    nve_v0_5_ring_set_wptr()
                                      READ_ONCE(cur_state) -> GATE
                                        <-- skips doorbell

On weakly-ordered SMP architectures, a sibling queue sharing the same
power slices (such as JPEG with DEC on NVE v0.5.0) can take the lockless
fast path after seeing gated =3D=3D false while still reading stale
cur_state =3D=3D AMD_PG_STATE_GATE in nve_v0_5_ring_set_wptr(), silently
skipping the doorbell until TDR timeout.  Pairing
smp_store_release(&vinst->gated, false) with
smp_load_acquire(&vinst->gated) in amdgpu_nve_queue_ready() orders these
accesses.

[Severity: Medium]
Can nve_v0_5_reset_instance() race with amdgpu_debugfs_test_ib_show() and
issue doorbell MMIO writes while NVE is powered off?

CPU0 (NVE TDR reset)              CPU1 (debugfs amdgpu_test_ib)
nve_v0_5_reset_instance()         amdgpu_debugfs_test_ib_show()
  drm_sched_wqueue_stop(...)        down_write(&reset_domain->sem)
  lock(&vinst->reset_mutex)         drm_sched_wqueue_stop(...)
                                    amdgpu_ib_ring_tests()
                                      amdgpu_nve_ring_begin_use()
                                        !gated -> skips reset_mutex
  WRITE_ONCE(vinst->gated, true)
  amdgpu_nve_pg_power_switch_off()
                                      nve_v0_5_ring_set_wptr()
                                        cur_state =3D=3D UNGATE
                                        nve_v0_5_ring_doorbell()
                                          <-- MMIO while powered off

Neither amdgpu_job_timedout()'s per-ring reset path nor
nve_v0_5_reset_instance() acquires adev->reset_domain->sem.  In addition,
nve_v0_5_reset_instance() sets vinst->gated =3D true without smp_mb(),
draining vinst->submit_cnt[], or updating vinst->cur_state to
AMD_PG_STATE_GATE before powering off NVE slices, and clears gated before
force-completing fences and validating queues.  Because
drm_sched_wqueue_stop()/start() are not refcounted, either path can also
unpark ring schedulers while the other is still active.

[ ... ]

> @@ -4162,6 +4202,11 @@ int amdgpu_discovery_set_ip_blocks(struct amdgpu_d=
evice *adev)
>  	r =3D amdgpu_discovery_set_ualink_ip_blocks(adev);
>  	if (r)
>  		return r;
> +
> +	r =3D amdgpu_discovery_set_nve_ip_blocks(adev);
> +	if (r)
> +		return r;
> +
>  	return 0;
>  }

[Severity: High]
Can calling amdgpu_discovery_set_nve_ip_blocks() unconditionally cause a
NULL pointer dereference in nve_psp_post_load() when
adev->firmware.load_type is not AMDGPU_FW_LOAD_PSP?

On bare metal, amdgpu_discovery_set_ip_blocks() skips registering PSP
when amdgpu is loaded with amdgpu.fw_load_type=3D0 (AMDGPU_FW_LOAD_DIRECT)
or 3 (AMDGPU_FW_LOAD_RLC_BACKDOOR_AUTO), and amdgpu_nve_sw_init() leaves
post_load_mem.cpu_addr NULL.  During probe, nve_v0_5_hw_init() ->
nve_v0_5_start() -> nve_v0_5_start_boot_sequence() -> nve_v0_5_start_sss()
-> nve_psp_post_load() then writes through NULL post_load_mem.cpu_addr
and calls psp_execute_ip_fw_load() -> acquire_psp_cmd_buf() on an
uninitialized adev->psp with NULL psp->cmd.

Only registering NVE v0.5 when adev->firmware.load_type =3D=3D
AMDGPU_FW_LOAD_PSP (or handling non-PSP load types in nve_v0_5_hw_init())
would prevent this crash.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209210007.5640=
33-1-ruijing.dong@amd.com?part=3D7
