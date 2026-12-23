Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01BBE606A31A
	for <amd-gfx@archiver.kernel.org>; Wed, 23 Dec 2026 23:40:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=malachi.au header.i=@malachi.au header.a=rsa-sha256 header.s=sig1 header.b=cJZL0cx5
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9A93810E581;
	Wed, 23 Dec 2026 23:39:55 +0000 (UTC)
X-Greylist: delayed 2322 seconds by postgrey-1.36 at gabe;
 Wed, 23 Dec 2026 23:39:49 UTC
Received: from outbound.mr.icloud.com (mr-2001k-snip4-2.eps.apple.com
 [57.103.68.25])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5C3DC10E581
 for <amd-gfx@lists.freedesktop.org>; Wed, 23 Dec 2026 23:39:49 +0000 (UTC)
Received: from outbound.mr.icloud.com (unknown [127.0.0.2])
 by p00-icloudmta-asmtp-us-west-2a-100-percent-8 (Postfix) with ESMTPS id
 E51E91800270; Wed, 23 Dec 2026 23:01:05 +0000 (UTC)
X-ICL-RepId: 01a2a523-06cb-7c63-bb24-823aa7334d0a
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=malachi.au; s=sig1;
 t=1798066866; x=1829602866; bh=eVGq+2kKnqFPOccg3d8uB53BE0jo6pD9q/wZiSQis1Q=;
 h=Message-ID:Date:MIME-Version:From:Subject:To:Content-Type:x-icloud-hme;
 b=cJZL0cx5roIm02MSRUmF8x1RAEEBpVp/7SACu1hyMHU2FAdRJrizwXYF3EKWW/ajohzxfJVBiYgu13iljHi2svr+W2rqhzOLdqHb270WJmwFBtbGdHFt8LFwx+j8HA+xbVLLnhD9lEv4Y6AzsyJPltq+RJJKv5nLR2gy3wrxmzMiYdUQNX78duV8bBEbpmhyR0fVagete98lgUP1oRiSegb01ikfVcoiCWRVZZAndBj9APRZ2K4IHJ4J5SrAO+GE+hViQKke6v3KVjmo2QAVwO3XxF9qomGOkALb4FQME9Vpg+ua6kAMppXekoQgLIOa/C8OWGPqJF3oVmF27jNptA==
mail-alias-created-date: 1774139523779
Received: from [192.168.8.105] (unknown [17.156.200.36])
 by p00-icloudmta-asmtp-us-west-2a-100-percent-8 (Postfix) with ESMTPSA id
 50A0D180022F; Wed, 23 Dec 2026 23:01:05 +0000 (UTC)
Message-ID: <fffeb0fe-e3ec-4468-844f-3684e16dbd8e@malachi.au>
Date: Wed, 23 Dec 2026 18:01:03 -0500
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Malachi Capela <dev@malachi.au>
Subject: Re: [PATCH] drm/amdgpu/nv: reset dGPU on resume if it is still running
To: sashiko-reviews@lists.linux.dev
Cc: amd-gfx@lists.freedesktop.org
References: <20261222231708.11941-1-dev@malachi.au>
 <sashiko-outbox-285144@kernel.org>
Content-Language: en-US
In-Reply-To: <sashiko-outbox-285144@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Info-Out: v=2.4 cv=crQOAF4i c=1 sm=1 tr=0 ts=6b2c52b2
 cx=c_apl:c_pps:t_out a=9mRn2PO/+PIrVdEbaIuMPg==:117
 a=9mRn2PO/+PIrVdEbaIuMPg==:17 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=fajnDIswKVxD1YtQT70F:22 a=x1C4zziCqCbxjpHT2gcQ:22
 a=VwQbUJbxAAAA:8 a=ann60eCkBDElDQ-eif4A:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDA4OSBTYWx0ZWRfX9xqJ1AMljygc
 TPkhtEV26ErbYIvhDr17a7mTdG+jhcizcR+3vRgGtvt0wQ6ar4GmBXTidLQNM49gJ81lRv/Ay+G
 MvDFHNXrnCKXjw8vs1Z3C6rGV56Uif0=
X-Proofpoint-GUID: 7zho3_5Lx1SbZtYT_-jAmWIDZ6b-RQ_j
X-Proofpoint-ORIG-GUID: 7zho3_5Lx1SbZtYT_-jAmWIDZ6b-RQ_j
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDA4OSBTYWx0ZWRfX6m8tw6yGiEGJ
 RUSqBRrzPOJfW2SRODJxZw5Um9Ezp1v3fN8xogWZivCuR+yY7y6C/bT8EaXVWWLCtBKFQAfX5l9
 PI38EEduuXGtE+W/R+9HYpxvblzGCwHHJuexD9+/rKCUHeDm4xmIItK2Py0me4dZofxIeaG3VNs
 TGswL4Oa9AOy0AA5Hyvcu3wqw6WOI4J1K6lsifFpgP6Ox6DSYyPPMkNSrTk3ETaoDj23YeJtT87
 nJja8BtR3CEnxR+4X/mnITL/raMSrPJbkVy3DfMK/Kbcm4Osl628RtcmMwyIRmuXhdomOB05FiP
 6Wx5OJTg7taoNEmzWEuUIsKHh4HwVAqxsLsk/X5J+8uYjngxw+aLpzPiNOmH8Y=
X-JNJ: AAAAAAABExj8ckJ3f/z+QbWqM4qKwmWjEq3i29oOVxXPZnQFK+gzBI2RscLAXuq44D/+Nv
 Scb8J/Uta8PoRWtxGO2gT+VNHVVC/tH7muytdXJXifFyQHxBmZt6NIsrgWODrGahT2KTYd
 vkyldV08CwM4uXdfmBSz3rp35EDd1cwAx9Y6C2BjouLttGpszlZ7twnISWlV19Gga8iIL6
 /2ozr/wjrcbAVVJJYyBBHYtHZjnAZkWYjGPej4OcIuRSyqVV6XLQtEKxc77kk5gp7XIdLt
 HKTKl2T1wmHN5Sx1burJ6jaypba/U8MM4kkhYEukyGS1BLqaNFfiRPYNIDp4lbG10XcYVW
 bbfQtZUGJXwf7dABaNhSMKhuJUbVysH3UcT+/uIAB+dpAgkCo9ZUpHyB96s9DcgBNMFwQP
 1CPJmRbl5sX7cYvrIroGiq/5QcbYiOV5Wh5RIBB9ad4Tm/99mTOYY/hRp0vAWNKJz8aXjP
 84Z9xPbmF/zi9UAbhOxm6qrHzjIEBpzievAda8gYXB2yoDmvgfrm/gZENsEsnhUkGP+Kfb
 86wmlWy+K5uULrk7y9CUuurqSHZO1Da5d/pAk838FpfOTmp6aSDWJLy9/wcQZptLw0Vf3V
 twPFAIT9zSACQKRrgt+rqOR1hzo89qE3Hq6Hn0/fmnnmoL+ffOLGXUO7IXzbq/VV7MZvtB
 9227AbZRP6DA7w+1vRS1Fj4qrdDt1wp/sNpBWDMVY6ufi68gn6w97/ttFAr6go5aOQOPhi
 sUA63lnjJKahzj1Eu5edGgUT+Ums1h1UUzLn6zkzBFHC+2irPqUXCDpN7guU0mUiEJGq/J
 3YovHYZ0XpVBEt0PjrsJBQvMpAZ1hgXlHaz4N3jx3VWON1gCnQgSUbIBPr0jlbQ3Mfx0jo
 kQSxIVPaLThmTohhP4v+D0cUlaBJaVBLw0BdThLs0Y6f/yucRe6NRr4Sz49HnErH8ZGP6n
 FWp7XWBBnId+0v/2No9QjPVQTk3yUWDgrGxVSpG/mMCmaM1DGnMgdk4scpjuufGSjbR/JT
 LhliQqCaUBi7rc1Iq/6hwzgE3X2/2u33WIpJ9H8XaID05sNlEPzwf90Ojpo1/TboCbYWCH
 vdSDbr1jIqOjX9Rvss/QRp4AxCnEWhrB8Yl816UQc0ShJfeOL5REsE0lFGt9OXLEH5jzsH
 j+DyvbuNSyJkueV0wDG9WE3S6r0xjxcnWW8LkspmQ4uoHbgngd
X-BeenThere: amd-gfx@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Discussion list for AMD gfx <amd-gfx.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/amd-gfx>
List-Post: <mailto:amd-gfx@lists.freedesktop.org>
List-Help: <mailto:amd-gfx-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/amd-gfx>,
 <mailto:amd-gfx-request@lists.freedesktop.org?subject=subscribe>
Reply-To: dev@malachi.au
Sender: "amd-gfx" <amd-gfx-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 22/12/26 18:39, sashiko-bot@kernel.org wrote:

I will fix some of these up and send it as a v2, likely before the
new year.

> Should nv_asic_reset() be wrapped in amdgpu_device_lock_reset_domain()
> and amdgpu_device_unlock_reset_domain()?

Didn't hit any timeout in any testing, but this makes sense and I will
adjust.

> Can calling nv_asic_reset() here deadlock or break resume when
> amdgpu.reset_method is overridden?

Ah, I didn't consider that. I'll call amdgpu_device_mode1_reset()
directly, then.

> Does running a MODE1 reset during dpm_resume() perturb sibling PCI
> functions such as HD Audio (00.1) or USB-C without restoring their PCI
> state?

Audio works after both aborted suspends and s2idle. My card doesn't have
USB-C, so I can't test unfortunately.

> Can calling amdgpu_atom_asic_init() directly here cause a NULL pointer
> dereference or return positive 1 to the PM core?

Will fix both.

> Can nv_need_reset_on_init() falsely trigger a reset on a 0xffffffff
> MMIO read or a static non-zero SOL register?

I'd rather leave this one. There was no second reset in 8 of 8 suspends
aborted after the noirq reset, and psp_v11_0_is_sos_alive() uses the
same non-zero check. A 0xffffffff read would need the card to disappear
mid-resume, which is failing at that point anyway. But I may not be
understanding this correctly, this isn't quite my domain.

Best,
Malachi


