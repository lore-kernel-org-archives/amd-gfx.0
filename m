Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07E53606A32D
	for <amd-gfx@archiver.kernel.org>; Thu,  3 Dec 2026 14:04:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=DsPAw2U1
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 424EE1128CF;
	Thu,  3 Dec 2026 14:04:02 +0000 (UTC)
Received: from mout-p-103.mailbox.org (mout-p-103.mailbox.org [80.241.56.161])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 222FD10E41B
 for <amd-gfx@lists.freedesktop.org>; Thu,  3 Dec 2026 09:30:20 +0000 (UTC)
Received: from smtp102.mailbox.org (smtp102.mailbox.org
 [IPv6:2001:67c:2050:b231:465::102])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-p-103.mailbox.org (Postfix) with ESMTPS id 4jg8Vd09sBzKmTb;
 Thu, 03 Dec 2026 10:30:17 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org;
 s=mail20150812; 
 t=1796290217; h=from:from:reply-to:reply-to:subject:subject:date:date:
 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
 content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=T9SN/IAwbTXZ4jsDrOBTzT+G2YxcVRJTMdQATt1g5vw=;
 b=DsPAw2U1cGBxK+wvtYTz8pAyDnnrQJlaEh3qNjUaMDGnClckBoNutyocp4lIIk2AbrLJ9X
 vVT/1vZVyVD1V6usIUXvlI9gJobUsQUnf8Syp0yvwtVS4i6We8pFRt5u6VxX3e/4wVIW82
 Thf2cDiFTRaqdqcfNrmcoB9z9nYb5LLol9r6KbsTagAH4tFc3ZCTTMIfKGVk01+g6eqwtg
 c/9nyN5ZyQQ1u0+jzvtYjqIm/Zae8SC6uIfRPWGE5WtBQmG3XiOoWV2k/71DS/sngRCnSU
 V23yA/fIaPlYriRfCNh8H40xmNmSat1cEWsExeshiMFvPFz0wHjLBjbrqfnILQ==
Message-ID: <89ecac3282f4f196dbce86e895b9a7137458edae.camel@mailbox.org>
Subject: Re: [PATCH] drm/amdgpu: switch vm->tlb_seq to dma_fence_chain
 handling v4
From: Philipp Stanner <phasta@mailbox.org>
To: christian.koenig@amd.com, Chong.Li@amd.com, timur.kristof@gmail.com, 
 phasta@kernel.org
Cc: amd-gfx@lists.freedesktop.org
Date: Thu, 03 Dec 2026 10:30:15 +0100
In-Reply-To: <20261202154329.9182-1-christian.koenig@amd.com>
References: <20261202154329.9182-1-christian.koenig@amd.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.60.2 (3.60.2-3.fc44) 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MBO-RS-META: rh341sunsmqw6cpbdq4445qksq7ptokn
X-MBO-RS-ID: fc03a8e83e54038c614
X-Mailman-Approved-At: Thu, 03 Dec 2026 14:04:01 +0000
X-BeenThere: amd-gfx@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Discussion list for AMD gfx <amd-gfx.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/amd-gfx>
List-Post: <mailto:amd-gfx@lists.freedesktop.org>
List-Help: <mailto:amd-gfx-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/amd-gfx>,
 <mailto:amd-gfx-request@lists.freedesktop.org?subject=subscribe>
Reply-To: phasta@kernel.org
Sender: "amd-gfx" <amd-gfx-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 2026-12-02 at 16:43 +0100, Christian K=C3=B6nig wrote:
> The vm->tlb_seq handling for per VMID based TLB invalidation was always
> rather fragile and relied on grabbing the dma_fence spinlock to make sure
> that callbacks executed in the right order. Otherwise it could happen tha=
t
> different callbacks raced with each other (e.g. callback 1 starting
> worker while callback 2 incremented the sequence which is read by
> worker).
>=20
> Alan now pointed out that even this doesn't work correctly because
> different PTDE/PTE updates might use different locks and their signaling
> is not necessarily in the same order and on the same GPU.
>=20
> Ditch the whole approach and drop the callback, instead use a
> dma_fence_chain to track all PDE/PTE updates and just iterate over them
> to get the last completed one when asked. Also make sure that PDE updates
> use the same path as PTE updates for consistency.

Yo Christian,

So "use the last completed one when asked" is the mechanism that
replaces the lock-cycle on the fence lock. So in other words, you now
use multiple fences instead of multiple callbacks, correct?

>=20

[=E2=80=A6]

> +uint64_t amdgpu_vm_tlb_seq(struct amdgpu_vm *vm)
> +{
> +	struct dma_fence *fence;
> +	u64 tlb_seq =3D 0;
> +
> +	rcu_read_lock();
> +	fence =3D dma_fence_get_rcu_safe(&vm->last_seq_flush);
> +	rcu_read_unlock();

btw, since we recently talked about this, why can't amdgpu_vm hold its
own reference to that fence? Whoever sets vm->last_seq_flush() could
increment the refcount, and who clears it could decrement it, no?


[=E2=80=A6]

> =C2=A0	dma_fence_init64(&f->base, &amdgpu_tlb_fence_ops, &f->lock,
> -			 vm->tlb_fence_context, atomic64_read(&vm->tlb_seq));
> +			 vm->tlb_fence_context, vm->tlb_seq);

What branch is this based on? I recently removed dma_fence_init64(), so
it doesn't exist in drm-misc-next anymore.


P.
