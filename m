Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3754606A320
	for <amd-gfx@archiver.kernel.org>; Mon, 30 Nov 2026 19:56:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SHDclfta
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B099A10F404;
	Mon, 30 Nov 2026 19:56:30 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E6EBB10F403;
 Mon, 30 Nov 2026 19:56:23 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id AFB1344E2E;
 Mon, 30 Nov 2026 19:56:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AF8111F0089F;
 Mon, 30 Nov 2026 19:56:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796068583;
 bh=PAqt7CeL/AWFt/cV313V3J8oVEk2M/w0AIpRZVBMsYU=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=SHDclftaG08EVef2m3HssWfMTVEOf+9efNXLD/w8hhkFwfd/n+X8U1x7Url0NIhyN
 1s9F1ppC8IQugh2Jz3b8rZ5MD7Plr+T9cVCectkCLZEbhMHZ/EqpUc6P1QkCot9i89
 4PtISYWrxjH8j1dElr0JfRCqiIYcAI8d2A2VwewgL7RViziz/XnWoztItpSmvxK43P
 XFpKCd8CgjDplkTQ/RQXfCpkvqHd6UtiNwmNNHX+jlbTy4VYJuoHq5LPcUa5Aktpgc
 osV9tH7bruq0Vwjpg8+OtYs5UcU8mpPO0dqO17cJNk7fwVgsEmNde9iIIdne8I7pAO
 d/6or1YlrPGHA==
Date: Mon, 30 Nov 2026 12:56:18 -0700
From: Nathan Chancellor <nathan@kernel.org>
To: Alex Deucher <alexdeucher@gmail.com>
Cc: Alex Deucher <alexander.deucher@amd.com>,
 Christian =?iso-8859-1?Q?K=F6nig?= <christian.koenig@amd.com>,
 Hawking Zhang <Hawking.Zhang@amd.com>,
 Frank Min <Frank.Min@amd.com>, Likun Gao <Likun.Gao@amd.com>,
 amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 llvm@lists.linux.dev
Subject: Re: [PATCH] drm/amdgpu: Initialize data to NULL in
 imu_v13_0_program_rlc_ram()
Message-ID: <20261130195618.GA1098533@ax162>
References: <20261128-amdgpu-uninitialized-data-imu_v13_0-v1-1-e2c0ddb75ee7@kernel.org>
 <CADnq5_OZ=hEgN19jW92i8mQtNHPE0vGHPwDkKONNioOgqyaVLQ@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CADnq5_OZ=hEgN19jW92i8mQtNHPE0vGHPwDkKONNioOgqyaVLQ@mail.gmail.com>
X-BeenThere: amd-gfx@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Discussion list for AMD gfx <amd-gfx.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/amd-gfx>
List-Post: <mailto:amd-gfx@lists.freedesktop.org>
List-Help: <mailto:amd-gfx-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/amd-gfx>,
 <mailto:amd-gfx-request@lists.freedesktop.org?subject=subscribe>
Sender: "amd-gfx" <amd-gfx-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 11:58:38AM -0500, Alex Deucher wrote:
> On Sat, Nov 28, 2026 at 11:26 AM Nathan Chancellor <nathan@kernel.org> wrote:
> >
> > Clang warns (or errors with CONFIG_WERROR=y / W=e):
> >
> >   drivers/gpu/drm/amd/amdgpu/imu_v13_0.c:264:30: error: variable 'data' is uninitialized when used here [-Werror,-Wuninitialized]
> >     264 |                         program_imu_rlc_ram(adev, data, (const u32)size);
> >         |                                                   ^~~~
> >
> > It is not wrong that data is passed to program_imu_rlc_ram()
> > uninitialized but since this warning happens early in clang's frontend,
> > it cannot see program_imu_rlc_ram() is meber called due to r being
> > -EINVAL and even if it were, data would not be dereferenced because size
> > is 0, so it is never actually used uninitialized.
> >
> > It is bad form to pass uninitialized values to functions even if they
> > are not used, so just initialize data to NULL to silence the warning, as
> > it will need to be properly set up when support for calling
> > program_imu_rlc_ram() is added.
> >
> > Fixes: 9caddf5f7de7 ("drm/amdgpu: Add imu v13 ip block v2")
> > Signed-off-by: Nathan Chancellor <nathan@kernel.org>
> 
> I already squashed the identical change into the original patch last week.

Ah, my apologies. I used the tree that -next pulls in as a base (the
drm-next branch of your agd5f/linux.git) but I see now that the
drm-amdgpu-next branch of drm/amdgpu/kernel has the correction. Sorry
for the noise. I assume a sync will happen at some point to make this go
away for -next?

-- 
Cheers,
Nathan
