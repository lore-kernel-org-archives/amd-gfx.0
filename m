Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F067606A31D
	for <amd-gfx@archiver.kernel.org>; Tue,  8 Dec 2026 21:19:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KATMbiZP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BFA4A10E32B;
	Tue,  8 Dec 2026 21:19:49 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B5B9F10E32B
 for <amd-gfx@lists.freedesktop.org>; Tue,  8 Dec 2026 21:19:43 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 20248435B3;
 Tue,  8 Dec 2026 21:19:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E96DC1F00A07;
 Tue,  8 Dec 2026 21:19:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796764783;
 bh=UpMYXADoOIkXShHm1fns1PKHXsqE5CvfusQ+I+zN2lY=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=KATMbiZPbzvKBF08fPHxHluX8XVQxmkhkHw4WpgPr6hqdPxSyIv8iwXc+cQiScFce
 UTrvzs93/TalCp82LBfEK1v3Tcqx5xAYly1GP4CR+pE1GlSLl5I3/A0IuvG1Q+EYBO
 GDHL5RBogNuodMWzANu5Clz4NynfB39i7gtRHMtijRo+E7Sec5oYWQB6GzolELqRlM
 N5Nd6sqMVoXb2gXXtVpUBHGrYvJb/zbW3wBWzRGZWJoIKkfbsQpiyPSzVOY1wr8JeU
 pV1bk2c+YJfrMEVv+6UxQCk1ngUN7WEKnBSdYnh4tbWK8XtjrzDkrhv/iszNVBbM1c
 vqtWOuTLnGLFQ==
Message-ID: <sashiko-outbox-257494@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] Revert "drm/amdgpu: Abort guest trn during ras reset"
To: will.aitken@amd.com, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261208210357.14118-1-will.aitken@amd.com>
References: <20261208210357.14118-1-will.aitken@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 21:19:42 +0000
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
X-Spam-Status: No, score=-16.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] drm/amdgpu: unbounded ACK-clear loop in
  xgpu_nv_mailbox_trans_msg() hangs
- [Low] drm/amdgpu: revert cites non-ancestor SHA and omits Fixes
  trailer
--

commit 612b926c26cf6fc15950a962406d6029c9227003
Author: Will Aitken <will.aitken@amd.com>

> Revert "drm/amdgpu: Abort guest trn during ras reset"
>
> This reverts commit ca2f4ac0fd0532a3309122ecdcd06a649ca2f955.
>
> There is a race condition where on a host initiated reset, sometimes the
> guest is waiting longer than it takes for NV_MAILBOX_POLL_FLR_TIMEDOUT.
> After timing out, the guest currently unconditionally proceeds to do the
> following IDH_REQ_GPU_INIT_ACCESS, sees that the mailbox is down,
> assumes there's a ras recovery underway and drops the request for full
> access.  Programming registers via the rlcg fails after that and the
> guest cannot recover. Reverting until a safer solution is found.
>
> Signed-off-by: Will Aitken <will.aitken@amd.com>

[Severity: Low]
The revert line cites a commit SHA that is not in this branch's history.
The ancestor commit that introduced these changes is c583970634d8
("drm/amdgpu: Abort guest trn during ras reset").

Since this reverts a regression, should the revert line reference that
commit and include a Fixes tag?

  Fixes: c583970634d8 ("drm/amdgpu: Abort guest trn during ras reset")

[ ... ]

> diff --git a/drivers/gpu/drm/amd/amdgpu/mxgpu_nv.c b/drivers/gpu/drm/amd/=
amdgpu/mxgpu_nv.c
> index f6e99b07c0746..711b68dee577d 100644
> --- a/drivers/gpu/drm/amd/amdgpu/mxgpu_nv.c
> +++ b/drivers/gpu/drm/amd/amdgpu/mxgpu_nv.c

[ ... ]

> @@ -164,9 +154,6 @@ static int xgpu_nv_mailbox_trans_msg(struct amdgpu_de=
vice *adev,
>  	 * will return immediatly
>  	 */
>  	do {
> -		if (xgpu_nv_rcvd_ras_intr(adev))
> -			return -EBUSY;
> -
>  		xgpu_nv_mailbox_set_valid(adev, false);
>  		trn =3D xgpu_nv_peek_ack(adev);
>  		if (trn) {

[Severity: High]
Can this loop hang forever when the BAR becomes inaccessible?

Removing the xgpu_nv_rcvd_ras_intr() bailout leaves the loop in
xgpu_nv_mailbox_trans_msg() with no timeout or disconnect check.

During surprise hot-unplug, amdgpu_pci_remove() ->
amdgpu_driver_unload_kms() -> amdgpu_device_fini_hw() calls
amdgpu_virt_request_full_gpu(adev, false) before adev->no_hw_access is
set or pci_dev_is_disconnected(adev->pdev) is checked.

On a disconnected device, xgpu_nv_peek_ack() reads 0xFF and returns 2 on
every iteration, so the loop sleeps forever while holding
virt->access_req_mutex.  That permanently hangs device teardown and
deadlocks other mailbox callers.

The same unbounded loop exists in xgpu_ai_mailbox_trans_msg().  Adding a
timeout or a pci_dev_is_disconnected() check would avoid the hang without
reintroducing the early -EBUSY drop.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208210357.1411=
8-1-will.aitken@amd.com?part=3D1
