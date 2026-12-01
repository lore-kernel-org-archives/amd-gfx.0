Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 577C1606A339
	for <amd-gfx@archiver.kernel.org>; Wed,  2 Dec 2026 10:49:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=L282wCmI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C41661120D4;
	Wed,  2 Dec 2026 10:49:02 +0000 (UTC)
Received: from mout-p-102.mailbox.org (mout-p-102.mailbox.org [80.241.56.152])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B43E410F946;
 Tue,  1 Dec 2026 14:19:02 +0000 (UTC)
Received: from smtp1.mailbox.org (smtp1.mailbox.org
 [IPv6:2001:67c:2050:b231:465::1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-p-102.mailbox.org (Postfix) with ESMTPS id 4jf30g45tvzKsk5;
 Tue, 01 Dec 2026 15:18:59 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org;
 s=mail20150812; 
 t=1796134739; h=from:from:reply-to:reply-to:subject:subject:date:date:
 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
 content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=YcNydu4y5L4CuAKYzzJ1CYYqpnDWj1zDEhtVGf4Hm4Q=;
 b=L282wCmIi3dLX4vGCM2/nnryYgtQxES5zv6zEmiN8EGrtwrCUvOAT+11J57b2aWcUAnAuj
 B7lr/54ikyClR/0n5mMP4HN9PveAmm3V6Aq7bAnoez1P/Az5ZYMlEsty0Whk+vYgygo4b1
 GOhDGPhTNP9dy+g9Fg5seb8mhSCB9acJbmnsD4tubIuES79Y/wNW7feHrUVhfJyPQ0nbsk
 JGLXhJgJbVHRsnvoVCUw1YDTj0eQFsNeNQ32+MX5GOnjHWilX91KUQQbxMCxYB9jOjKDTl
 ouzuVkWKDNKG9GGhc1BT1Q3bQ1Km0rgWQli8KJQFPlPcNJI8s6zHlG19+eeO4g==
Message-ID: <8707fa1a4a42139cf0e0e1d6b7d02ace68c824d8.camel@mailbox.org>
Subject: Re: [PATCH v2 3/3] drm/amdgpu: Fix timestamp misordering
From: Philipp Stanner <phasta@mailbox.org>
To: Christian =?ISO-8859-1?Q?K=F6nig?= <christian.koenig@amd.com>, Philipp
 Stanner <phasta@kernel.org>, Sumit Semwal <sumit.semwal@linaro.org>, Alex
 Deucher	 <alexander.deucher@amd.com>, David Airlie <airlied@gmail.com>,
 Simona Vetter	 <simona@ffwll.ch>, Matthew Brost <matthew.brost@intel.com>,
 Danilo Krummrich	 <dakr@kernel.org>, Maarten Lankhorst
 <maarten.lankhorst@linux.intel.com>,  Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, Tvrtko Ursulin	
 <tvrtko.ursulin@igalia.com>, Pierre-Eric Pelloux-Prayer	
 <pierre-eric.pelloux-prayer@amd.com>, Shahyan Soltani
 <shahyan.soltani@amd.com>,  Ruslan Vagner <rusya92266@gmail.com>, "Mario
 Limonciello (AMD)" <superm1@kernel.org>, Gustavo Padovan	
 <gustavo.padovan@collabora.com>, Chris Wilson <chris@chris-wilson.co.uk>
Cc: linux-media@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, amd-gfx@lists.freedesktop.org, 
 stable@vger.kernel.org
Date: Tue, 01 Dec 2026 15:18:54 +0100
In-Reply-To: <64705913-aeb2-40e0-9ebd-5a22da974ce8@amd.com>
References: <20261201091712.716354-2-phasta@kernel.org>
 <20261201091712.716354-5-phasta@kernel.org>
 <64705913-aeb2-40e0-9ebd-5a22da974ce8@amd.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.60.2 (3.60.2-3.fc44) 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MBO-RS-META: 11zbgd6dkzx6u1xdjxrt8sfcr1yc4pqc
X-MBO-RS-ID: 07862edb557d390d8ec
X-Mailman-Approved-At: Wed, 02 Dec 2026 10:49:01 +0000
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

On Tue, 2026-12-01 at 15:10 +0100, Christian K=C3=B6nig wrote:
> On 12/1/26 10:17, Philipp Stanner wrote:
> >=20

[=E2=80=A6]

> > =C2=A0
> > =C2=A0	/* When the fence is not even scheduled it can't have spend time=
 */
> > =C2=A0	s_fence =3D to_drm_sched_fence(fence);
> > -	if (!test_bit(DMA_FENCE_FLAG_TIMESTAMP_BIT, &s_fence->scheduled.flags=
))
> > +	if (!test_bit_acquire(DMA_FENCE_FLAG_TIMESTAMP_BIT, &s_fence->schedul=
ed.flags))
>=20
> That one looks unnecessary to me because we don't really care about the t=
imestamp value.

You do care, you read it at the end of the function. It's just that
coincidentally another memory barrier is in between which should do the
ordering.

I suggest we do this formally correct here.
Originally btw I wrote it like that because the entire code can be made
more readable with two helper variables. So this code here could then
use the new dma_fence_timestamp().

But ultimately your choice, since it's your user whose bypassing the
API here.


P.
