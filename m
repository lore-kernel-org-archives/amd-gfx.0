Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9F08606A320
	for <amd-gfx@archiver.kernel.org>; Mon, 30 Nov 2026 19:50:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=F/1A1X5S
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 66F9C10E15F;
	Mon, 30 Nov 2026 19:50:43 +0000 (UTC)
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A99BD10E15F
 for <amd-gfx@lists.freedesktop.org>; Mon, 30 Nov 2026 19:50:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com; 
 s=20170329;
 h=Content-Transfer-Encoding:Content-Type:From:Cc:To:Subject:
 MIME-Version:Date:Message-ID:From:Reply-To;
 bh=4C1BN5ZJy+mOijLtiHJSyXiaQOOSZtrqslDGcexFh1I=; t=1796068236; x=2111428236; 
 b=F/1A1X5Sdv3E3ZRN5nIi7Tg1dEZxx4Gs6nK1O8vFFEKwctCZ95ukXe0Ag0tljnlUIW6jqe4ptFH
 88drAx2CC9NfsnZ0McerY8SANxsCjAukfJ9v1EyZC36zLuqj2cmNBRddITUSr/5eGQjKZWO4A9oyQ
 MfWLHE1A5mWwddwX88zsvJISy5nwpOClpMUBFVMejTKVArFPdB8/anzxip2TOarXc4gl2QjpIZd9C
 kver/32v7czP82nmg1bMkgbTNULikaZedMaD5y2PzIhO69VUME8ITE2+WFQN/jn8HjImezjRvM4Ku
 Z0vlg38xIGT5A5v3Jxa1vfmcBg31KnAGlQ8g==;
Received: from [81.79.79.1] (helo=[192.168.0.116])
 by fanzine2.igalia.com with esmtpsa 
 (Cipher TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_128_GCM:128) (Exim)
 id 1xY7OV-00000000JLK-08cK; Mon, 30 Nov 2026 20:50:34 +0100
Message-ID: <23b73fae-5104-440a-a4ad-23122814c6b8@igalia.com>
Date: Mon, 30 Nov 2026 19:50:34 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC 0/4] Use high priority scheduler workqueue for high priority
 rings
To: amd-gfx@lists.freedesktop.org
Cc: kernel-dev@igalia.com, Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
 =?UTF-8?Q?Timur_Krist=C3=B3f?= <timur.kristof@gmail.com>
References: <20261130161016.64542-1-tvrtko.ursulin@igalia.com>
Content-Language: en-GB
From: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
In-Reply-To: <20261130161016.64542-1-tvrtko.ursulin@igalia.com>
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
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,HK_RANDOM_FROM,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 30/11/2026 16:10, Tvrtko Ursulin wrote:
> Last patch is the headline item while three preceding ones are hopefully fixes
> for problems I stumbled upon while adding WQ_HIGHPRI. On those three more eyes
> are definitely required since the init paths can be tricky.
> 
> Smoke tested on the Steam Deck and no explosions.

Okay plenty of sashiko reported blunders. That's the thing in the AI 
world - why bother thinking when it will let you know. Sorry folks, I 
need to respin most of it - stay tuned. Although, what could be useful 
is feedback on the high level.

Tvrtko

> Cc: Alex Deucher <alexander.deucher@amd.com>
> Cc: Christian König <christian.koenig@amd.com>
> Cc: Timur Kristóf <timur.kristof@gmail.com>
> 
> Tvrtko Ursulin (4):
>    drm/amdgpu: Free trail_fence_offs when freeing rings
>    drm/amdgpu: Cleanup on ring failure
>    drm/amdgpu: Unconfuse amdgpu_ring_init()
>    drm/amdgpu: Use high priority scheduler workqueue for high priority
>      rings
> 
>   drivers/gpu/drm/amd/amdgpu/amdgpu_device.c |  1 +
>   drivers/gpu/drm/amd/amdgpu/amdgpu_fence.c  |  4 +-
>   drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c   | 68 +++++++++++++---------
>   drivers/gpu/drm/amd/amdgpu/amdgpu_ring.h   |  1 +
>   4 files changed, 45 insertions(+), 29 deletions(-)
> 

