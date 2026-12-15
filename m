Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF1A0606A31D
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 16:57:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ldvDpjPP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 810481120D5;
	Tue, 15 Dec 2026 16:57:29 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7ECF21120E6
 for <amd-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 16:57:23 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 81F7D60224;
 Tue, 15 Dec 2026 16:57:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A87F31F01564;
 Tue, 15 Dec 2026 16:57:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797353842;
 bh=VI2dy13f7mjk+/M7jIqkvrC+TnCx3EDzEoJFK/BLmCc=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To;
 b=ldvDpjPPk/Q1euh/sy370l4wCN6wICFX4HXV3p/UPxXqtBQNJ67dq3yER4/BLoSuR
 ez1S1JXHhr+e8bWrAsViP7Agy5D6SuEXHbvuuZwKKz6yfvvNBX0xycG0gf/bEXtxo4
 2e8hZW/wPruO93E7GXDrrmHZDQxan2ekJnUlCW6jauEiTgrVbFnQGZBh5a9VfH61bH
 6aOQbnk4AnLsUvxnFQx0SHhFbLfl84niweUXS6UJJfZge75zkgZt8xtt2agefO7lHy
 zzt89GhmJP7lOAFg2/tXIHpLjT8YF1UgcjBKMDQNXhAXZnubpoUwRDSkuyzOVOx9Im
 NmqILySjXoQPQ==
Message-ID: <a946bc58-e984-48ac-8b6f-0b83cc3ab775@kernel.org>
Date: Tue, 15 Dec 2026 10:57:20 -0600
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] Revert "drm/amd/display: Clean up FreeSync capability
 detection"
Content-Language: en-US
To: Alex Hung <alex.hung@amd.com>, amd-gfx@lists.freedesktop.org,
 alexander.deucher@amd.com, Haoming.Qi@amd.com, harry.wentland@amd.com,
 sunpeng.li@amd.com
Cc: Alex Huang <Alex.Huang2@amd.com>
References: <20261214225148.554179-1-alex.hung@amd.com>
 <212568fa-3078-44bc-be43-9bf7c7d14d45@kernel.org>
 <634f4fad-c723-4f8c-909c-4c03fffc70be@amd.com>
From: Mario Limonciello <superm1@kernel.org>
In-Reply-To: <634f4fad-c723-4f8c-909c-4c03fffc70be@amd.com>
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/15/26 10:55, Alex Hung wrote:
> 
> 
> On 12/15/26 10:18, Mario Limonciello wrote:
>> On 12/14/26 16:51, Alex Hung wrote:
>>> This reverts commit ee28f3446dde3049c23ff647fcdab2f9c4944876.
>>>
>>> Pulling get_amd_vsdb() and applying the AMD VSDB refresh range globally
>>> in amdgpu_dm_update_freesync_caps() introduces several regressions:
>>>
>>> - DP and eDP sinks report the AMD VSDB refresh range instead of the
>>>    base EDID Display Range Limits, breaking
>>>    igt@amdgpu/amd_vrr_range@freesync-parsing when the ranges differ.
>>> - Sinks with an AMD VSDB where freesync_supported is false skip the
>>>    monitor_range fallback, leaving min_vfreq/max_vfreq zero or stale.
>>> - DP sinks without allow_invalid_MSA_timing_param still populate
>>>    min_vfreq/max_vfreq.
>>> - The PCON path applies the VSDB range even when amd_vsdb_version is 0.
>>>
>>> Revert to per-signal AMD VSDB lookup and refresh rate range handling.
>>>
>>> Fixes: ee28f3446dde ("drm/amd/display: Clean up FreeSync capability 
>>> detection")
>>> Cc: Alex Huang <Alex.Huang2@amd.com>
>>> Cc: Mario Limonciello <superm1@kernel.org>
>>> Signed-off-by: Alex Hung <alex.hung@amd.com>
>>> ---
>>
>> This is one of those cases that went through drm-misc-next because it 
>> was part of a larger series.
>>
>> Can we make sure that the failure happens on drm-next before reverting 
>> in ASDN?  If it doesn't happen on ASDN we probably need to rebase ASDN 
>> or bring more back from drm-next.
> 
> Thanks for reminders. The issue can be (was) reproduced in a branch 
> contains all four patches in the series:
> 
> drm/amd/display: Remove unused DMCU/DMUB EDID CEA parser
> drm/amd/display: Clean up FreeSync capability detection
> drm/amd/display: Use HDMI FreeSync range from common EDID parser
> drm/edid: Parse AMD VSDB for FreeSync refresh range

Thanks, no concern on the revert then.

Reviewed-by: Mario Limonciello (AMD) <superm1@kernel.org>
