Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16E0B606A327
	for <amd-gfx@archiver.kernel.org>; Tue,  1 Dec 2026 08:00:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=packett.cool header.i=@packett.cool header.a=rsa-sha256 header.s=key1 header.b=CtVU89S6
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 64B4510F549;
	Tue,  1 Dec 2026 08:00:00 +0000 (UTC)
X-Greylist: delayed 365 seconds by postgrey-1.36 at gabe;
 Tue, 01 Dec 2026 04:30:50 UTC
Received: from mta1.migadu.com (out-62.mta1.migadu.com [95.215.58.62])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 94CCA10E193
 for <amd-gfx@lists.freedesktop.org>; Tue,  1 Dec 2026 04:30:50 +0000 (UTC)
X-Envelope-To: amd-gfx@lists.freedesktop.org
DKIM-Signature: a=rsa-sha256; bh=ay3dQY67HBIuqYgGcsNLc7Y3roI821cS+7qMZN8Aoqo=; 
 c=simple/simple; d=packett.cool;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796099447; v=1; x=1796704247;
 b=CtVU89S6yp6pY5E3WksipHqypWump1Ehk02jwzZo4JLW5LITIubMjVwWogbT3VPpDNTnX98O
 FSXX8szIYxM83itiAa2IPU1jsn09vQJ32se4Dj9NbACHyrGnd58HwUW+Vn0MUW29YVTEBeRqmIM
 pKDmCjJ+Hlke+u+JGC8va+8hLAl/OvxdThQjU4JHQUmXmEcId8ZtgWPC4CmeTbIXjM4h4ZN5l1J
 9eo5M+OBa4Z/7e+SMxJRSCJURb8hzUDakXpGR5CBQ14Xym7WjLhr6Nn+kug11DhNjztFGTFADIh
 F4SEqU7WLSXlC1YACtuw5XhYBH5QetTRMSzcyDm/a9vjQ==
X-Envelope-To: amd-gfx@lists.freedesktop.org
Received: by smtp.migadu.com with ESMTPS id edeb6332601ff7c6;
 Tue, 01 Dec 2026 04:24:43 +0000
X-Mizu-Trace-ID: edeb6332601ff7c6
X-Migadu-Flow: FLOW_OUT
Message-ID: <38780ac6-37cc-4387-913c-8b66bb1b550d@packett.cool>
Date: Tue, 1 Dec 2026 01:24:37 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 3/7] Revert "drm/amdgpu: take the A+A VF GMC aperture from
 SRAT"
To: Zhigang Luo <Zhigang.Luo@amd.com>, amd-gfx@lists.freedesktop.org
Cc: alexander.deucher@amd.com, christian.koenig@amd.com,
 Hawking.Zhang@amd.com, Lijo.Lazar@amd.com
References: <20261113145702.323968-1-Zhigang.Luo@amd.com>
 <20261113145702.323968-3-Zhigang.Luo@amd.com>
Content-Language: en-US
From: Val Packett <val@packett.cool>
In-Reply-To: <20261113145702.323968-3-Zhigang.Luo@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Tue, 01 Dec 2026 07:59:58 +0000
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
X-Spam-Status: No, score=-15.1 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On 11/13/26 11:56 AM, Zhigang Luo wrote:
> This reverts commit ea7147d613a0.
>
> The aperture was copied into vram_base_offset and node_segment_size.
> Those values are the sources, and the aperture is filled from them.
> The last patch reads the SRAT address as the FB offset and the SRAT
> length as the segment size. mc_init already copies that offset into
> aper_base for a device connected to the CPU.
>
> Signed-off-by: Zhigang Luo <zhigang.luo@amd.com>
> ---
>   drivers/gpu/drm/amd/amdgpu/gmc_v12_0.c    | 57 +++++------------------
>   drivers/gpu/drm/amd/amdgpu/mmhub_v4_2_0.c |  5 +-
>   2 files changed, 13 insertions(+), 49 deletions(-)
>
> diff --git a/drivers/gpu/drm/amd/amdgpu/gmc_v12_0.c b/drivers/gpu/drm/amd/amdgpu/gmc_v12_0.c
> index cd276a138e10..7e0b83b1015f 100644
> --- a/drivers/gpu/drm/amd/amdgpu/gmc_v12_0.c
> +++ b/drivers/gpu/drm/amd/amdgpu/gmc_v12_0.c
> [..]
> @@ -769,28 +747,17 @@ static int gmc_v12_0_mc_init(struct amdgpu_device *adev)
>   			return r;
>   	}
>   
> +	adev->gmc.aper_base = pci_resource_start(adev->pdev, 0);
> +	adev->gmc.aper_size = pci_resource_len(adev->pdev, 0);
> +
>   #ifdef CONFIG_X86_64
> -	/*
> -	 * SPM-backed devices resolve the aperture from SRAT during early_init.
> -	 * For native A+A (non-VF) or APU, override aper_base using mmhub
> -	 * offset. Otherwise derive the aperture from BAR 0.
> -	 */
> [..]

The original commit broke this hw on non-x86_64, BTW. Other 
architectures were left with 0/0 base/size because those fallbacks were 
moved into the ifdef, and boom.

I've hit this yesterday while bringing up eGPU on my Arm laptop (and of 
course I have exactly a v12_0 gpu)…

This revert would fix it, because hoisting the 
...=pci_resource_(start|len) lines out of the ifdef fixes it.


Acked-by: Val Packett <val@packett.cool>


Thanks,
~val

