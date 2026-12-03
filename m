Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4AC7606A691
	for <amd-gfx@archiver.kernel.org>; Thu,  3 Dec 2026 19:29:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=sv+J/uVA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B6AB1112B2A;
	Thu,  3 Dec 2026 19:29:16 +0000 (UTC)
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9918E112B2A;
 Thu,  3 Dec 2026 19:29:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com; 
 s=20170329;
 h=Content-Transfer-Encoding:Content-Type:From:Cc:To:Subject:
 MIME-Version:Date:Message-ID:From:Reply-To;
 bh=nEsXnho0pS4ZwPYip2U45ZjNNv5HoatDk35Ke5LrIX0=; t=1796326150; x=2111686150; 
 b=sv+J/uVARpsw5jOvEqovFRlr4+rDzArDzQ+IBsIc5VfXqgavyvwMACsSjmNnUWIYTjbKTVeD/v0
 hgkbQe1O2laCDHd6ud/7WOAKEa22sTccrOdXNQAPcIhUAF4fLORV9zqwfOCoeM1kaU7uS8BWq7keo
 KLYqIpEyO75+uVUI+VAzv16s6m59LUAjawud/zM2530UcLHwhdsP+bNXZkd2Wc8IIFdi5/91bBaTA
 r1qEk685+RtreHnfYZf8pj9EDBxqolf8+jsub2UWLrfwlyp2e44TUM8UtM3pGoLidT5FcamLvmU2p
 fDDSol98mLlk8m4eQ2LHzogmlMFYd3Abg5sQ==;
Received: from [179.105.94.163] (helo=[192.168.0.6])
 by fanzine2.igalia.com with esmtpsa 
 (Cipher TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_128_GCM:128) (Exim)
 (envelope-from <mcanal@igalia.com>) id 1xZCUM-00000001mdd-3PyD;
 Thu, 03 Dec 2026 20:29:07 +0100
Message-ID: <a0744d15-47da-4db7-9fbf-fcc6c6d93a78@igalia.com>
Date: Thu, 3 Dec 2026 16:29:00 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 00/10] drm/sched: Entity handling cleanups
To: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>, dri-devel@lists.freedesktop.org
Cc: kernel-dev@igalia.com, =?UTF-8?Q?Christian_K=C3=B6nig?=
 <christian.koenig@amd.com>, Danilo Krummrich <dakr@kernel.org>,
 Matthew Brost <matthew.brost@intel.com>, Philipp Stanner
 <phasta@kernel.org>, Lucas Stach <l.stach@pengutronix.de>,
 Russell King <linux+etnaviv@armlinux.org.uk>,
 Christian Gmeiner <christian.gmeiner@gmail.com>,
 Rob Clark <robin.clark@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org,
 freedreno@lists.freedesktop.org, etnaviv@lists.freedesktop.org,
 amd-gfx@lists.freedesktop.org
References: <20261203140128.6813-1-tvrtko.ursulin@igalia.com>
From: =?UTF-8?Q?Ma=C3=ADra_Canal?= <mcanal@igalia.com>
Content-Language: en-US
Autocrypt: addr=mcanal@igalia.com; keydata=
 xsBNBGcCwywBCADgTji02Sv9zjHo26LXKdCaumcSWglfnJ93rwOCNkHfPIBll85LL9G0J7H8
 /PmEL9y0LPo9/B3fhIpbD8VhSy9Sqz8qVl1oeqSe/rh3M+GceZbFUPpMSk5pNY9wr5raZ63d
 gJc1cs8XBhuj1EzeE8qbP6JAmsL+NMEmtkkNPfjhX14yqzHDVSqmAFEsh4Vmw6oaTMXvwQ40
 SkFjtl3sr20y07cJMDe++tFet2fsfKqQNxwiGBZJsjEMO2T+mW7DuV2pKHr9aifWjABY5EPw
 G7qbrh+hXgfT+njAVg5+BcLz7w9Ju/7iwDMiIY1hx64Ogrpwykj9bXav35GKobicCAwHABEB
 AAHNIE1hw61yYSBDYW5hbCA8bWNhbmFsQGlnYWxpYS5jb20+wsCRBBMBCAA7FiEE+ORdfQEW
 dwcppnfRP/MOinaI+qoFAmcCwywCGwMFCwkIBwICIgIGFQoJCAsCBBYCAwECHgcCF4AACgkQ
 P/MOinaI+qoUBQgAqz2gzUP7K3EBI24+a5FwFlruQGtim85GAJZXToBtzsfGLLVUSCL3aF/5
 O335Bh6ViSBgxmowIwVJlS/e+L95CkTGzIIMHgyUZfNefR2L3aZA6cgc9z8cfow62Wu8eXnq
 GM/+WWvrFQb/dBKKuohfBlpThqDWXxhozazCcJYYHradIuOM8zyMtCLDYwPW7Vqmewa+w994
 7Lo4CgOhUXVI2jJSBq3sgHEPxiUBOGxvOt1YBg7H9C37BeZYZxFmU8vh7fbOsvhx7Aqu5xV7
 FG+1ZMfDkv+PixCuGtR5yPPaqU2XdjDC/9mlRWWQTPzg74RLEw5sz/tIHQPPm6ROCACFls7A
 TQRnAsMsAQgAxTU8dnqzK6vgODTCW2A6SAzcvKztxae4YjRwN1SuGhJR2isJgQHoOH6oCItW
 Xc1CGAWnci6doh1DJvbbB7uvkQlbeNxeIz0OzHSiB+pb1ssuT31Hz6QZFbX4q+crregPIhr+
 0xeDi6Mtu+paYprI7USGFFjDUvJUf36kK0yuF2XUOBlF0beCQ7Jhc+UoI9Akmvl4sHUrZJzX
 LMeajARnSBXTcig6h6/NFVkr1mi1uuZfIRNCkxCE8QRYebZLSWxBVr3h7dtOUkq2CzL2kRCK
 T2rKkmYrvBJTqSvfK3Ba7QrDg3szEe+fENpL3gHtH6h/XQF92EOulm5S5o0I+ceREwARAQAB
 wsB2BBgBCAAgFiEE+ORdfQEWdwcppnfRP/MOinaI+qoFAmcCwywCGwwACgkQP/MOinaI+qpI
 zQf+NAcNDBXWHGA3lgvYvOU31+ik9bb30xZ7IqK9MIi6TpZqL7cxNwZ+FAK2GbUWhy+/gPkX
 it2gCAJsjo/QEKJi7Zh8IgHN+jfim942QZOkU+p/YEcvqBvXa0zqW0sYfyAxkrf/OZfTnNNE
 Tr+uBKNaQGO2vkn5AX5l8zMl9LCH3/Ieaboni35qEhoD/aM0Kpf93PhCvJGbD4n1DnRhrxm1
 uEdQ6HUjWghEjC+Jh9xUvJco2tUTepw4OwuPxOvtuPTUa1kgixYyG1Jck/67reJzMigeuYFt
 raV3P8t/6cmtawVjurhnCDuURyhUrjpRhgFp+lW8OGr6pepHol/WFIOQEg==
In-Reply-To: <20261203140128.6813-1-tvrtko.ursulin@igalia.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Tvrtko,

On 03/12/26 11:01, Tvrtko Ursulin wrote:
> Stricter rules around entity initialization, removing the single scheduler
> special case which fixes the priority override for amdgpu single IP instance
> entities and addressing of fence_seq FIXME by pulling the entity->lock up from
> drm_sched_entity_select_rq().
> 
> In the last round sashiko complained about the first patch breaking legacy v3d
> but Maíra has confirmed that is an unused path so no problem to make it
> stricter. Lets see what sashiko finds in this round.

Just to let you know, I already submitted a series to remove V3D < 4.2
[1]. I'm just waiting for DT maintainers feedback.

Thank you for the series!

[1] 
https://lore.kernel.org/dri-devel/20261122-v3d-remove-33-41-v1-0-52152b454ad8@igalia.com/T/

Best regards,
- Maíra

> 
> v2:
>   * New patches in the series:
>     * Fix amdgpu VCN potential usage of un-initialized schedulers.
>     * Make entaviv and msm check drm_sched_entity_init return value.
>     * Mark drm_sched_entity_init as __must_check.
>     * Clamp priority levels against all schedulers in drm_sched_entity_init().
> 
> Cc: Christian König <christian.koenig@amd.com>
> Cc: Danilo Krummrich <dakr@kernel.org>
> Cc: Matthew Brost <matthew.brost@intel.com>
> Cc: Philipp Stanner <phasta@kernel.org>
> Cc: Maíra Canal <mcanal@igalia.com>
> Cc: Lucas Stach <l.stach@pengutronix.de>
> Cc: Russell King <linux+etnaviv@armlinux.org.uk>
> Cc: Christian Gmeiner <christian.gmeiner@gmail.com>
> Cc: Rob Clark <robin.clark@oss.qualcomm.com>
> Cc: Dmitry Baryshkov <lumag@kernel.org
> Cc: linux-arm-msm@vger.kernel.org
> Cc: freedreno@lists.freedesktop.org
> Cc: etnaviv@lists.freedesktop.org
> Cc: amd-gfx@lists.freedesktop.org
> 
> Tvrtko Ursulin (10):
>    drm/amdgpu/vcn3: Fail job submission if VCN0 decode is disabled under
>      SR-IOV
>    drm/etnaviv: Release context id on failure
>    drm/etnaviv: Check drm_sched_entity_init() return value
>    drm/msm: Check drm_sched_entity_init() return value
>    drm/sched: Mark drm_sched_entity_init() as __must_check
>    drm/sched: Disallow initializing entities with un-initialized
>      schedulers
>    drm/sched: Clamp priority againsts all provided schedulers
>    drm/sched: Ignore stopped entity attempt to change its run-queue
>    drm/sched: Remove the single scheduler special case
>    drm/sched: Address the fence_seq fixme
> 
>   drivers/gpu/drm/amd/amdgpu/vcn_v3_0.c    |  4 ++
>   drivers/gpu/drm/etnaviv/etnaviv_drv.c    | 26 ++++---
>   drivers/gpu/drm/msm/msm_submitqueue.c    |  9 ++-
>   drivers/gpu/drm/scheduler/sched_entity.c | 89 +++++++++++++++---------
>   drivers/gpu/drm/scheduler/sched_fence.c  |  6 +-
>   drivers/gpu/drm/scheduler/sched_main.c   |  7 +-
>   include/drm/gpu_scheduler.h              | 59 +++++++++-------
>   7 files changed, 129 insertions(+), 71 deletions(-)
> 

