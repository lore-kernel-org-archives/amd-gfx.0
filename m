Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA71D606A334
	for <amd-gfx@archiver.kernel.org>; Wed, 23 Dec 2026 19:37:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=j+bxpuaD
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 459EF10E22F;
	Wed, 23 Dec 2026 19:37:37 +0000 (UTC)
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B977210E0C8;
 Wed, 23 Dec 2026 19:37:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com; 
 s=20170329;
 h=Content-Transfer-Encoding:Content-Type:Message-ID:Subject:Cc:To
 :From:Date:MIME-Version:From:Reply-To;
 bh=QZLEvjPlTBS9aePd9iv+9BRbc1drKGmIZERfvzlz4A0=; t=1798054651; x=2113414651; 
 b=j+bxpuaDTe04sP4i/IIAN+3vp/ezbm6qn3mn3UdMDrnVgJWrt/g6KhGjxKAKVSlvAegF65VB+iA
 KppxvNbz2Hg25XKyXM1o6LovvU4KZKEwjWtg3PyICaifMnPZnEnfH3Ywv82+f49FTh5l7RP/sZlZu
 O9aIuV0vuxJG4AwIRNMGlBz51erPeWa9+lf3MHQs0QLdxvoCso5E5gdpQD64E0KFwKeGMW/ne/eiv
 o+7vae7CBvSaU5ztuhZjJ5Vs0s5Qzm/sqiM5goiulsOKA3SXA0ZlSoSJO1lgdDZlrrZDxyKOav43w
 Mg3/IrVexccdXqqtB65LSqSlwHxubjyrLaHw==;
Received: from maestria.local.igalia.com ([192.168.10.14] helo=mail.igalia.com)
 by fanzine2.igalia.com with esmtps 
 (Cipher TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
 (envelope-from <mwen@igalia.com>) id 1xgS9D-00000009aGd-2eRA;
 Wed, 23 Dec 2026 20:37:15 +0100
Received: from webmail.service.igalia.com ([192.168.21.45])
 by mail.igalia.com with esmtp (Exim) id 1xgS9C-00000005Mfp-0vwJ;
 Wed, 23 Dec 2026 20:37:15 +0100
Received: from [127.0.0.1] (helo=webmail.igalia.com)
 by webmail.service.igalia.com with esmtp (Exim 4.98.2)
 (envelope-from <mwen@igalia.com>) id 1xgS9C-00000006CJo-0IDo;
 Wed, 23 Dec 2026 20:37:14 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 18:37:14 -0100
From: Melissa Wen <mwen@igalia.com>
To: Gil Dekel <gildekel@google.com>
Cc: dri-devel@lists.freedesktop.org, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org, amd-gfx@lists.freedesktop.org, Uma Shankar
 <uma.shankar@intel.com>, Chaitanya Kumar Borah
 <chaitanya.kumar.borah@intel.com>, Sean Paul <sean@poorly.run>,
 airlied@gmail.com, simona@ffwll.ch, mripard@kernel.org, tzimmermann@suse.de,
 maarten.lankhorst@linux.intel.com, alexander.deucher@amd.com,
 alex.hung@amd.com, aurabindo.pillai@amd.com, christian.koenig@amd.com,
 harry.wentland@amd.com, sunpeng.li@amd.com, contact@emersion.fr,
 daniels@collabora.com, sebastian.wick@redhat.com, siqueira@igalia.com, Xaver
 Hugl <xaver.hugl@gmail.com>, Pekka Paalanen <pekka.paalanen@collabora.com>,
 Matthew Schwartz <matthew.schwartz@linux.dev>, kernel-dev@igalia.com, Rob
 Clark <robin.clark@oss.qualcomm.com>, Dmitry Baryshkov <lumag@kernel.org>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 linux-arm-msm@vger.kernel.org, freedreno@lists.freedesktop.org,
 louis.chauvet@bootlin.com, John Harrison <John.Harrison@igalia.com>
Subject: Re: [PATCH v5 07/15] drm/atomic: duplicate state of all colorops
In-Reply-To: <20261204234234.2131912-1-gildekel@google.com>
References: <20261111160814.21326-1-mwen@igalia.com>
 <20261111160814.21326-8-mwen@igalia.com>
 <20261204234234.2131912-1-gildekel@google.com>
Message-ID: <192b0d800ea0f17710675d4835edfecc@igalia.com>
X-Sender: mwen@igalia.com
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Spam-Score: -48
X-Spam-Bar: ----
X-Rspamd-Score: -3.0
X-Rspamd-Action: no action
X-Rspamd-Bar: --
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 04-12-2026 22:42, Gil Dekel wrote:
> Hi Melissa,
> 
> Checked this against i915/xe suspend/resume paths
> (__intel_display_driver_pm_suspend() / intel_display_reset_prepare()).
> This helps i915/xe as well, since drm_mode_config_reset() resets all
> colorops on resume while i915/xe planes keep their color_pipeline, with
> no regressions or blob ref leaks spotted.
> 
>> Depends on skipping drm_atomic_colorop_check() for duplicated state
>> done in previous commit.
> 
> Note on Sashiko's suggestion to add a Fixes tag for the earlier colorop
> duplication patch [1]: if tagged for stable, this depends on 06/15's
> state->duplicated skip (and by inspection likely 05/15 on AMD as well,
> though I have not tested AMD).

Dependencies within this series is right.

So, my reason to not add a Fixes tag here was similar to the one I
mentioned in patch 03/15 ("drm/atomic: only add states of active or
transient active colorops"): before this series, inactive colorop
settings persisting wasn't part of the contract, so it wasn't a promised
behavior. So I see it as a new guarantee rather than a fix for something
that wasn't mentioned as expected.

Melissa

> 
> [1] https://lore.kernel.org/dri-devel/20260318163629.300627-1-mwen@igalia.com/
> 
> Assisted-by: Gemini
> Assisted-by: Claude:claude-fable-5.2
> Reviewed-by: Gil Dekel <gildekel@google.com>
> 
> Thanks,
> Gil
