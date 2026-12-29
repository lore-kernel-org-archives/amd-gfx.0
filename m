Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC7C8606A31F
	for <amd-gfx@archiver.kernel.org>; Tue, 29 Dec 2026 17:08:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UoDVNKLZ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8C83310E87B;
	Tue, 29 Dec 2026 17:08:37 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A54F610E87B;
 Tue, 29 Dec 2026 17:08:31 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id C014B60245;
 Tue, 29 Dec 2026 17:08:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5FC191F000DB;
 Tue, 29 Dec 2026 17:08:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798564110;
 bh=l2zjVNJrfLb/1g/PUU5lnIyXy1RRXNnk4vkPe+IJOTE=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To;
 b=UoDVNKLZxvmjbueP4WjwJFT31Ea8CuxAgBfP10yFn4+dGPoPqOBbR3HRVHAtLuJHp
 bDirNAaVsXsm8eLuBgimSlE4atkad01vLvPUHBclzXum7HY7inY+YPLXbrI/bbJ3Ay
 NpPvEJTsxeICbLZYn3X1SOJV+J1l5dyZpevwDAv3brX/ByOBG3DC/xQrAQdvmCVAuo
 98AENZe9YZGRKw+2IOz9+npgPYetlH/u1uev+J+slQ+6JOJWFuYIrBgam8FJlr5FWx
 2KGFRB/3/p+OF9seMD8n+Prv9YfbgxDWhZfDfd9vCTfeWp2vg+409UZKcQB5IWwhqZ
 xT0IKORuMhF/w==
Message-ID: <c922efe1-900b-4700-a5ec-eeb04dfff9ce@kernel.org>
Date: Tue, 29 Dec 2026 11:08:25 -0600
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/amd/display: Remove phantom streams that have no plane
Content-Language: en-US
To: Cooper Morgan <ext-github@cwooper.dev>, amd-gfx@lists.freedesktop.org
Cc: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Rodrigo Siqueira <siqueira@igalia.com>,
 Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Wayne Lin <wayne.lin@amd.com>,
 Nicholas Kazlauskas <nicholas.kazlauskas@amd.com>, Jun Lei
 <jun.lei@amd.com>, Dillon Varone <dillon.varone@amd.com>,
 Nicolas da Luz Duque <nicolas@daluzduque.be>,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
References: <20261223081613.3010603-1-ext-github@cwooper.dev>
From: Mario Limonciello <superm1@kernel.org>
In-Reply-To: <20261223081613.3010603-1-ext-github@cwooper.dev>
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
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/23/26 02:16, Cooper Morgan wrote:
> When the phantom plane allocation fails in
> dml21_handle_phantom_streams_planes(), the phantom stream has already
> been added to the state and stays there without a plane.
> dc_state_remove_phantom_streams_and_planes() skips pipes that have no
> plane, so it never removes that stream. The next validation maps it as an
> ordinary stream, and dml21_program_dc_pipe() then copies from its phantom
> pipe_regs, which are NULL:
> 
>    amdgpu 0000:03:00.0: [drm] *ERROR* Failed to allocate phantom plane.
>    BUG: kernel NULL pointer dereference, address: 0000000000000000
>    RIP: 0010:memcpy+0xc/0x30
>    Call Trace:
>     dml21_program_dc_pipe+0x1e6/0x300 [amdgpu]
>     dml21_calculate_rq_and_dlg_params.isra.0+0x1f2/0x8e0 [amdgpu]
>     dml21_mode_check_and_programming+0x206/0x270 [amdgpu]
>     dcn401_validate_bandwidth+0xca/0x230 [amdgpu]
> 
> This became common in 7.3.9, where commit 693c2e04e3f1 ("mm: kvmalloc:
> Bail if called with soft or hard IRQs disabled") stops the 336 KiB
> allocation from falling back to vmalloc inside DC_FP_START().
> 
> Drop the plane check, so that phantom streams are removed whether or not
> they have a plane.
> 
> Tested on an RX 9070 XT by splitting every free order-7 block so that the
> allocation fails, then switching the refresh rate. 7.3.9 panics on the
> first switch. With this change it kept running through 24 failed
> allocations in a minute.
> 
> Fixes: 012a04b1d6af ("drm/amd/display: Refactor phantom resource allocation")
> Closes: https://gitlab.freedesktop.org/drm/amd/-/issues/6307
> Suggested-by: Nicolas da Luz Duque <nicolas@daluzduque.be>
> Cc: stable@vger.kernel.org
> Signed-off-by: Cooper Morgan <ext-github@cwooper.dev>
> ---

Reviewed-by: Mario Limonciello (AMD) <superm1@kernel.org>

> 
> Notes:
>      I used Claude to help track this down, and to write the patch and the
>      module that forces the failure. I ran all the tests on my own RX 9070 XT.
>      The module is attached to the issue above if you want to reproduce it.
> 
>   drivers/gpu/drm/amd/display/dc/core/dc_state.c | 2 +-
>   1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/gpu/drm/amd/display/dc/core/dc_state.c b/drivers/gpu/drm/amd/display/dc/core/dc_state.c
> index 7eadf802c3e9..f045667aa7de 100644
> --- a/drivers/gpu/drm/amd/display/dc/core/dc_state.c
> +++ b/drivers/gpu/drm/amd/display/dc/core/dc_state.c
> @@ -1002,7 +1002,7 @@ bool dc_state_remove_phantom_streams_and_planes(
>   	for (i = 0; i < dc->res_pool->pipe_count; i++) {
>   		struct pipe_ctx *pipe = &state->res_ctx.pipe_ctx[i];
>   
> -		if (pipe->plane_state && pipe->stream && dc_state_get_pipe_subvp_type(state, pipe) == SUBVP_PHANTOM) {
> +		if (pipe->stream && dc_state_get_pipe_subvp_type(state, pipe) == SUBVP_PHANTOM) {
>   			phantom_stream = pipe->stream;
>   
>   			dc_state_rem_all_phantom_planes_for_stream(dc, phantom_stream, state, false);

