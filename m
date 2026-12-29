Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46CD8606A683
	for <amd-gfx@archiver.kernel.org>; Tue, 29 Dec 2026 22:46:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ol5shVVc
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D7E6F10EC85;
	Tue, 29 Dec 2026 22:46:02 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3D80010EC7C;
 Tue, 29 Dec 2026 22:45:56 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id EB46341864;
 Tue, 29 Dec 2026 22:45:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 191281F000D9;
 Tue, 29 Dec 2026 22:45:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798584355;
 bh=AQ8qrVlkn786f9ePrHOuaBRDDaIPU7T9AxDdlLHQCn4=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To;
 b=ol5shVVc/D981C3GPTL3JD7q/D9bCnG+nQLmu+nwe0N/HzNRc2p8HU0KBNm+GmD3g
 FoK8WSPbeQwwVTn8pelJu2Y5FgXcXveS3Wj8RMM+yYNXTVpYZzeF+pUjXBQdwWjoh1
 /A5yqEXTzdFn1eIUhxjCPdi/D6Bg/602VrSm/CEZjhxTRNTT1XkWWQPDq0UVN7RoiC
 OOVxR7heZNRryTxvnOJZNGr6IwBUiowKluDeI9E8uWM1ltDtBHdgtfeMO+/od5Adao
 AZvsCMH5CV3lxFYOwKhqwoFvnG4tfWo99QHEz6M2PWTMwDXS+uNikQZZ9tFm8lSgC6
 LGNdxVd7WidXg==
Message-ID: <6a3d8dbb-38ef-4a71-b780-bfdb16c5c60a@kernel.org>
Date: Tue, 29 Dec 2026 16:45:53 -0600
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/amd/display: Scale backlight level for the 8-bit BIOS
 scratch field
Content-Language: en-US
To: Paul Friedrich <paul.friedrich.dev@outlook.com>,
 Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Rodrigo Siqueira <siqueira@igalia.com>,
 Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
References: <DB9PR05MB10328CEAC481E3EB052F0AE02CB21A@DB9PR05MB10328.eurprd05.prod.outlook.com>
From: Mario Limonciello <superm1@kernel.org>
In-Reply-To: <DB9PR05MB10328CEAC481E3EB052F0AE02CB21A@DB9PR05MB10328.eurprd05.prod.outlook.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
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
X-Spam-Status: No, score=-18.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/29/26 16:34, Paul Friedrich wrote:
> Since commit 16dc8bc27c2a ("drm/amd/display: Export full brightness range
> to userspace") the brightness set by userspace goes up to 0xFFFF instead
> of 0xFF. amdgpu_dm_backlight_set_level() still passes it unscaled to
> amdgpu_atombios_scratch_regs_set_backlight_level(), which stores it in an
> 8-bit field (ATOM_S2_CURRENT_BL_LEVEL_MASK). Only the low byte is kept,
> and it is 0 at 50% (0x8000) and 25% (0x4000).
> 
> Some firmware reads this field in its brightness hotkey handlers. On the
> Lenovo IdeaPad 5 15ARE05, the handler for brightness down turns the
> backlight off if the field is 0. Pressing the key at exactly 50% or 25%
> therefore turns the screen black, and the next press of brightness up only
> turns the backlight on again, without raising the level.
> 
> Scale the level to 8 bits before writing it to the scratch register.
> 
> Fixes: 16dc8bc27c2a ("drm/amd/display: Export full brightness range to userspace")
> Closes: https://gitlab.freedesktop.org/drm/amd/-/work_items/6385
> Cc: stable@vger.kernel.org
> Signed-off-by: Paul Friedrich <paul.friedrich.dev@outlook.com>
> ---

Reviewed-by: Mario Limonciello (AMD) <superm1@kernel.org>

Great find.  I'll get this applied to amd-staging-drm-next.

> 
> Notes:
>      Tested on a Lenovo IdeaPad 5 15ARE05 (Ryzen 5 4500U, Renoir, BIOS
>      E7CN51WW) with the distribution kernel 7.3.10 plus this change. Brightness
>      down at exactly 75%, 50% and 25%, and step by step from 100% to 1%: the
>      backlight stays on, and the first press of brightness up raises the level.
>      On amd-staging-drm-next, the changed file was only compiled (W=1, no
>      warnings).
>      
>      Levels below about 0.2% still become 0, as they did before the Fixes
>      commit.
>      
>      Patch 05/13 of "Add support for a DRM backlight capability" (v13) changes
>      the same "if (bl_idx == 0)" line, so one of the two needs a small rebase.
> 
>   .../drm/amd/display/amdgpu_dm/amdgpu_dm_backlight.c | 13 ++++++++++---
>   1 file changed, 10 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_backlight.c b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_backlight.c
> index eabda0174f58..9a09b3484928 100644
> --- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_backlight.c
> +++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_backlight.c
> @@ -244,9 +244,16 @@ void amdgpu_dm_backlight_set_level(struct amdgpu_display_manager *dm,
>   	caps = &dm->backlight_caps[bl_idx];
>   
>   	dm->brightness[bl_idx] = user_brightness;
> -	/* update scratch register */
> -	if (bl_idx == 0)
> -		amdgpu_atombios_scratch_regs_set_backlight_level(dm->adev, dm->brightness[bl_idx]);
> +	/* update scratch register, its backlight field is only 8 bits wide */
> +	if (bl_idx == 0) {
> +		unsigned int min, max;
> +		u32 level;
> +
> +		if (!get_brightness_range(caps, &min, &max))
> +			max = MAX_BACKLIGHT_LEVEL;
> +		level = DIV_ROUND_CLOSEST_ULL((u64)user_brightness * AMDGPU_MAX_BL_LEVEL, max);
> +		amdgpu_atombios_scratch_regs_set_backlight_level(dm->adev, level);
> +	}
>   
>   	link = (struct dc_link *)dm->backlight_link[bl_idx];
>   	stream = dm_find_stream_with_link(dm, link);
> 
> base-commit: e7b61e848adbfe70a19a9505852d853cd9c8ffde

