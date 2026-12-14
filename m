Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AAF7606A6B6
	for <amd-gfx@archiver.kernel.org>; Mon, 14 Dec 2026 08:22:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SmgGd4/B
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1376D10F337;
	Mon, 14 Dec 2026 08:22:52 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A452710F337
 for <amd-gfx@lists.freedesktop.org>; Mon, 14 Dec 2026 08:22:45 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 52F9744713;
 Mon, 14 Dec 2026 08:22:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 23FAE1F01573;
 Mon, 14 Dec 2026 08:22:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797236565;
 bh=3OL24eeYLBzv61+FhcDvoh+xUPZ+K6RigBGQ+pG56Xw=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=SmgGd4/B4RY3JdODtTB8MuBA4iYgeklJo8GU4gdhTXytly7KQtFlIoZONZ6PV8pu2
 1zzUEbEGRwj8nQPYlDhgR4H1yC+Jdp7MtDPHAehEstZETmiSVTiKxgKGObfP9dHZQh
 aqpR8i+St4jrUcofWovty8hvV9SZq57k5rykd8SDj/olDgb848lNeUlf+PAhZQw/P5
 HZfdEJgXHjWhL0eqbG2K5QNICsqdva3hDOQPO4H9gxI+HOtvSSBgegLkKGzsaTHHW0
 4QwSGHFobGcDXkkqWpI7tMa5bOSnqGwpfs9UX5snC0dLarBEQR1WZdyYSPyiJ8sWR7
 +ZUsZO5Yew3gw==
Message-ID: <sashiko-outbox-268087@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/amdkfd: check the return value when loading the HIQ
 MQD
To: "Perry Yuan" <perry.yuan@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261214081359.3946684-1-perry.yuan@amd.com>
References: <20261214081359.3946684-1-perry.yuan@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 08:22:44 +0000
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/amdkfd: partial HIQ load leaves XCC HQDs mapped on
  kq_initialize() failure
- [Low] drm/amdkfd: missing Fixes trailer for unchecked load_mqd() in
  kq_initialize()
--

commit dbc320e9a2f38b0637838c1057a77ca9a5804579
Author: Perry Yuan <perry.yuan@amd.com>

> drm/amdkfd: check the return value when loading the HIQ MQD
>
> kq_initialize() ignores the return value of mqd_mgr->load_mqd() when it
> assigns the HIQ to its HQD. If loading the MQD fails, kq_initialize()
> still reports success and the packet manager goes on to use an HIQ that
> was never mapped.
>
> Check the return value and free the MQD memory object on failure.
>
> Signed-off-by: Perry Yuan <perry.yuan@amd.com>

[Severity: Low]
This fixes the unchecked load_mqd() call in kq_initialize().  Should
this include:

  Fixes: ed6e6a3487bd ("amdkfd: Add kernel queue module")

> diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_kernel_queue.c b/drivers/gpu/=
drm/amd/amdkfd/kfd_kernel_queue.c
> index 3ffa081daaec1..232c2eab09a1f 100644
> --- a/drivers/gpu/drm/amd/amdkfd/kfd_kernel_queue.c
> +++ b/drivers/gpu/drm/amd/amdkfd/kfd_kernel_queue.c
> @@ -143,14 +143,22 @@ static bool kq_initialize(struct kernel_queue *kq, =
struct kfd_node *dev,
>  		pr_debug("Assigning hiq to hqd\n");
>  		kq->queue->pipe =3D KFD_CIK_HIQ_PIPE;
>  		kq->queue->queue =3D KFD_CIK_HIQ_QUEUE;
> -		kq->mqd_mgr->load_mqd(kq->mqd_mgr, kq->queue->mqd,
> +		retval =3D kq->mqd_mgr->load_mqd(kq->mqd_mgr, kq->queue->mqd,
>  				kq->queue->pipe, kq->queue->queue,
>  				&kq->queue->properties, NULL);
> +		if (retval) {
> +			dev_err(dev->adev->dev, "Failed to load HIQ MQD (%d)\n",
> +				retval);
> +			goto err_load_mqd;
> +		}
>  	}
> =20
>  	print_queue(kq->queue);
> =20
>  	return true;
> +err_load_mqd:
> +	kq->mqd_mgr->free_mqd(kq->mqd_mgr, kq->queue->mqd,
> +			      kq->queue->mqd_mem_obj);
>  err_allocate_mqd:
>  	uninit_queue(kq->queue);
>  err_init_queue:

[Severity: Medium]
Can this free the HIQ DMA buffers and doorbell while earlier XCCs still
have active HIQ HQDs mapped?

On multi-XCC GFX9 devices, hiq_load_mqd_kiq_v9_4_3() loops over xcc_mask
and breaks on error without unmapping earlier XCCs.  If a later XCC's
KIQ ring allocation fails, err_load_mqd frees the GTT buffers and
doorbell while earlier XCCs remain mapped in hardware.

Because kq_initialize() fails with dqm->sched_running still false,
stop_cpsch() never calls destroy_mqd() (and node init failure also frees
dqm->hiq_sdma_mqd), leaving live HIQ HQDs pointing at freed and reusable
DMA memory and doorbell slots.

hiq_load_mqd_kiq_v9_4_3() should unmap any previously loaded XCCs via
amdgpu_amdkfd_unmap_hiq() before returning an error.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214081359.3946=
684-1-perry.yuan@amd.com?part=3D1
