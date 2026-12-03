Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8061606A322
	for <amd-gfx@archiver.kernel.org>; Thu,  3 Dec 2026 14:04:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=RV80iU/M
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AFDA21128FC;
	Thu,  3 Dec 2026 14:04:02 +0000 (UTC)
Received: from mout-p-201.mailbox.org (mout-p-201.mailbox.org [80.241.56.171])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0631010E556;
 Thu,  3 Dec 2026 10:09:20 +0000 (UTC)
Received: from smtp202.mailbox.org (smtp202.mailbox.org
 [IPv6:2001:67c:2050:b231:465::202])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-p-201.mailbox.org (Postfix) with ESMTPS id 4jg9Md56WrzMlmv;
 Thu, 03 Dec 2026 11:09:17 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org;
 s=mail20150812; 
 t=1796292557; h=from:from:reply-to:reply-to:subject:subject:date:date:
 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
 content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=yUukD4GzgRxJedTQMUNTCikHhvYKpATIIiLMRx6pnSY=;
 b=RV80iU/MYME0MXoolqjxnv0NZl55sidqJxTHGJou6C3r2/gP+4rZ2+w+Bar9YI8xhLRt0g
 HGE4A31hfjsiWlYsgWxCj2RvBW3uWQE/cyv4ZaW6aCFNXgtE4t5y94GOP1N3zuhghyccpC
 GFQEdGR79wikt0EoqaJyNERLYcUeIBhmm80P5MVbVnsZm97oqbOLy0M5E1DRcWRHwplLkd
 dtJRaxIdRTj60pQMBKir+vpNFJjRKWwpo2MC9NSnqePse0NmYU4nFxpTwcjtjtcnsWvwYS
 lFr+HnA5n8esBpd8sLw69w2en/Pia8EE/iQD+WfrYKD4q5q+uUScTwpQs+PFQA==
Message-ID: <944048822422e000f5af5abbb04797dd3159e763.camel@mailbox.org>
Subject: Re: [PATCH v2 0/3] dma-fence: Properly order timestamps
From: Philipp Stanner <phasta@mailbox.org>
To: Philipp Stanner <phasta@kernel.org>, Sumit Semwal
 <sumit.semwal@linaro.org>,  Christian =?ISO-8859-1?Q?K=F6nig?=	
 <christian.koenig@amd.com>, Alex Deucher <alexander.deucher@amd.com>, David
 Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, Matthew Brost	
 <matthew.brost@intel.com>, Danilo Krummrich <dakr@kernel.org>, Maarten
 Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard
 <mripard@kernel.org>, Thomas Zimmermann	 <tzimmermann@suse.de>, Tvrtko
 Ursulin <tvrtko.ursulin@igalia.com>,  Pierre-Eric Pelloux-Prayer
 <pierre-eric.pelloux-prayer@amd.com>, Shahyan Soltani
 <shahyan.soltani@amd.com>, Ruslan Vagner	 <rusya92266@gmail.com>, "Mario
 Limonciello (AMD)" <superm1@kernel.org>,  Gustavo Padovan
 <gustavo.padovan@collabora.com>, Chris Wilson <chris@chris-wilson.co.uk>
Cc: linux-media@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, amd-gfx@lists.freedesktop.org
Date: Thu, 03 Dec 2026 11:09:14 +0100
In-Reply-To: <20261201091712.716354-2-phasta@kernel.org>
References: <20261201091712.716354-2-phasta@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.60.2 (3.60.2-3.fc44) 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MBO-RS-ID: 46c27bc70423857f83d
X-MBO-RS-META: e8i64qkpjgep7nxzqrqr6jmedc5m8ces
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 2026-12-01 at 10:17 +0100, Philipp Stanner wrote:
> Changes in v2:
> =C2=A0 - Expand commit messages. (Tvrtko)
> =C2=A0 - Avoid "hotfix" rhetoric. (Danilo)
>=20
> I propose stuffing these hotfixes into the stable kernel / misc-fixes
> while we move on on misc-next with a more proper solution. I'll post a
> series for that soonish, too.
>=20
> P.
>=20
> Philipp Stanner (3):
> =C2=A0 dma-buf: dma-fence: Fix timestamp misordering
> =C2=A0 drm/sched: Prevent overwrite of non-existing timestamp
> =C2=A0 drm/amdgpu: Fix timestamp misordering
>=20
> =C2=A0drivers/dma-buf/dma-fence.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 |=C2=A0 9 +++++++++
> =C2=A0drivers/gpu/drm/amd/amdgpu/amdgpu_ctx.c |=C2=A0 4 ++--
> =C2=A0drivers/gpu/drm/scheduler/sched_main.c=C2=A0 | 15 +++++++++++++--
> =C2=A0include/linux/dma-fence.h=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 |=C2=A0 6 +++++-
> =C2=A04 files changed, 29 insertions(+), 5 deletions(-)


Applied to drm-misc-fixes

Thx guys
P.
