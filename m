Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59C1E606A31D
	for <amd-gfx@archiver.kernel.org>; Thu, 17 Dec 2026 15:10:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L4+QYxBA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A75F1113162;
	Thu, 17 Dec 2026 15:10:43 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B531D113153;
 Thu, 17 Dec 2026 15:10:36 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 558F1467E7;
 Thu, 17 Dec 2026 15:10:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 45BC71F00AFB;
 Thu, 17 Dec 2026 15:10:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797520221;
 bh=VFyhZyQ69Mx6FodXmsu6Ymmi5/7llCxRNNfI9BkenfY=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=L4+QYxBAH8yJGld3dAh+tapSbiWISWXdfDftksszBkpq+iSezH1MGi7f1CN/saMq3
 AsDr7NC6saDRYMTX5RaoAh2PY9tZG497flxQSyGVv4fanX0SB2HfVzxVcekMnMzaV2
 EdcuHaZ0oTf1pBxFBk5U6nQv3X8Z6Swfl4nhtXDQAI65gJ58d9sA7zEXo54VfDLWQr
 OXK1V6sV1LPafN1Ljm2rGSkPtWgLl6tMptb6BbC12oe8IG+TFWieEFoSfEEl7ppQ0I
 34xnQSUB2dYNMxvnnpBiz8UdXiHuqlQgr+o/pQGXRbfPhWGopSYjyflLt+I8wNZCcK
 QYmDIuQPnehvw==
Message-ID: <sashiko-outbox-275525@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/amdgpu: fix list walk race in
 amdgpu_vm_lock_individual()
To: "Li Sheng" <wirsbf@gmail.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261217144831.848999-1-wirsbf@gmail.com>
References: <20261217144831.848999-1-wirsbf@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 15:10:20 +0000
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/amdgpu: Fixes tag cites refactoring commit instead of
  introducing commit
--

commit cbacaa070997d2317102490859db1feae0a75880
Author: Li Sheng <wirsbf@gmail.com>

> drm/amdgpu: fix list walk race in amdgpu_vm_lock_individual()
>
> amdgpu_vm_lock_individual() tracks a list cursor (prev) across
> spin_unlock(&vm->individual_lock) while calling drm_exec_prepare_obj().
> While vm->individual_lock is dropped, a concurrent
> amdgpu_vm_bo_invalidate() (e.g., from a TTM move/eviction on a shared BO
> or an MMU notifier callback) can move prev or prev->next from
> vm->individual.idle to vm->individual.needs_update.
>
> Advancing prev =3D prev->next after reacquiring vm->individual_lock can
> then skip subsequent BOs on vm->individual.idle, or follow prev onto
> vm->individual.needs_update where !list_is_head(prev->next,
> &vm->individual.idle) never matches and casts &vm->individual.needs_update
> as struct amdgpu_bo_va.
>
> Move each entry from vm->individual.idle to a local list before dropping
> vm->individual_lock, and splice the remaining entries back onto
> vm->individual.idle before returning, including on error. Callers hold
> the root PD reservation lock so entries cannot be removed concurrently,
> while concurrent amdgpu_vm_bo_invalidate() calls safely unlink entries
> from the local list under vm->individual_lock via list_move().
>
> Fixes: 4cdbba5a16aa ("drm/amdgpu: restructure VM state machine v4")
> Signed-off-by: Li Sheng <wirsbf@gmail.com>

[Severity: Low]
Should the Fixes tag point to 39203f5e6dcf ("drm/amdgpu: fix userq VM
validation v4") instead?

Commit 4cdbba5a16aa ("drm/amdgpu: restructure VM state machine v4") only
renamed amdgpu_vm_lock_done_list(), vm->done, and vm->status_lock.  The
prev->next walk across spin_unlock() was introduced in the earlier commit,
so stable backport tracking would miss affected kernels before the rename:

  Fixes: 39203f5e6dcf ("drm/amdgpu: fix userq VM validation v4")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217144831.8489=
99-1-wirsbf@gmail.com?part=3D1
