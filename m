Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75BC0606A32C
	for <amd-gfx@archiver.kernel.org>; Fri,  4 Dec 2026 15:37:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=mgJbS+ol
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 17257113019;
	Fri,  4 Dec 2026 15:37:01 +0000 (UTC)
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9DF71113019
 for <amd-gfx@lists.freedesktop.org>; Fri,  4 Dec 2026 15:36:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com; 
 s=20170329;
 h=Content-Transfer-Encoding:Content-Type:From:Cc:To:Subject:
 MIME-Version:Date:Message-ID:From:Reply-To;
 bh=JTwf3VQ7nzBnd6zBsO3XVdVJTJ8K3whNPg+K0t06JTI=; t=1796398614; x=2111758614; 
 b=mgJbS+oltr2wghhkyIAqqf8KVc6vEimNyPQLXUVQq8TG+t/+o4KOfRzFAxGfY4xyM507IUei/RZ
 FhN7IXMQfRrvY43xHLcU+9+1X+UREbBK0BB3U94mR12J5DSQ4kAC2+Xb6uvOmRpeJa68lnu0MN10H
 SnJ7kvOEkc2q9AXIdDFkhDT3ZUCn09gfHKqeCD2Txzayu82SbHJC4tR5GElqJxSp0xtQEMmoySOiK
 NisQgpAUW3tJ7kIfssrHPXWYsm7AfxHzAFHwxgMxETnCK8b1lUBgmdeer1ai//qUxUlXBtwOppZPE
 NWkabj50tQshdWWeGhFwrb+sU7pyNb0yXlfg==;
Received: from [81.79.79.1] (helo=[192.168.0.116])
 by fanzine2.igalia.com with esmtpsa 
 (Cipher TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_128_GCM:128) (Exim)
 (envelope-from <tvrtko.ursulin@igalia.com>)
 id 1xZVLA-000000028KU-3gfz; Fri, 04 Dec 2026 16:36:52 +0100
Message-ID: <257877aa-e3c9-45bf-95d1-1be005ba0409@igalia.com>
Date: Fri, 4 Dec 2026 15:36:52 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 0/2] amdgpu display debugfs handling fix and refactor
To: amd-gfx@lists.freedesktop.org
Cc: kernel-dev@igalia.com, Harry Wentland <harry.wentland@amd.com>,
 Leo Li <sunpeng.li@amd.com>, =?UTF-8?Q?Timur_Krist=C3=B3f?=
 <timur.kristof@gmail.com>, Alex Hung <alex.hung@amd.com>
References: <20261104120332.34405-1-tvrtko.ursulin@igalia.com>
Content-Language: en-GB
From: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
In-Reply-To: <20261104120332.34405-1-tvrtko.ursulin@igalia.com>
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
X-Spam-Status: No, score=-11.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,HK_RANDOM_FROM,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


Hi folks,

Gentle reminder - a month or so back I understood there was interest to 
merge this fix plus a simplification but then I haven't heard anything 
since. I've rebased it to catch up with amdgpu branch changes since. Not 
sure if by now it is stale yet again. A final verdict would be good so I 
know if I should forget about this, or try again?

Thanks,

Tvrtko

On 04/11/2026 12:03, Tvrtko Ursulin wrote:
> I had some patches in this area ages ago so I re-visited them, tweaked and
> decided to re-post.
> 
> First is a clear fix while second is a serious refactor which needs a lot of
> scrutiny. Mostly closing in on the desired semantics and thinking whether
> changing any of the existing (incosistent) semantics is likely to break any
> (hypothetical) scripts used for debugfs configuration. In it probably desirable
> in principle since it removes a lot of redundant and somewhat questionable code.
> 
> Cc: Harry Wentland <harry.wentland@amd.com>
> Cc: Leo Li <sunpeng.li@amd.com>
> Cc: Timur Kristóf <timur.kristof@gmail.com>
> Cc: Alex Hung <alex.hung@amd.com>
> 
> Tvrtko Ursulin (2):
>    drm/amd/display: Use memdup_user_nul in debugfs code
>    drm/amd/display: Simplify debugfs token parsing
> 
>   .../amd/display/amdgpu_dm/amdgpu_dm_debugfs.c | 564 ++++--------------
>   1 file changed, 121 insertions(+), 443 deletions(-)
> 

