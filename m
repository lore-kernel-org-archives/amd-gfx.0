Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 676A9606A31D
	for <amd-gfx@archiver.kernel.org>; Thu, 17 Dec 2026 19:12:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gbxwloUc
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 044F510E107;
	Thu, 17 Dec 2026 19:12:41 +0000 (UTC)
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com
 [209.85.128.46])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F02DF10E5FE
 for <amd-gfx@lists.freedesktop.org>; Thu, 17 Dec 2026 19:12:34 +0000 (UTC)
Received: by mail-wm1-f46.google.com with SMTP id
 5b1f17b1804b1-4bd999df950so9068365e9.3
 for <amd-gfx@lists.freedesktop.org>; Thu, 17 Dec 2026 11:12:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797534753; cv=none;
 d=google.com; s=arc-20260327;
 b=iYrPBEm3wsvP1ZsSItjT4oY6Byal0Z8MxlDtOKN6573mLob0e2szkxjYwJGt4kFuFQ
 g9ttpdsT6T1+98M9v+4rFahxi94fJDudKfFPYnRbuLGyyyJvgG7+UVtlF7Jm0rFq+bEx
 8XLot5WmLEIJWP3l7JaKF52Tb3shJUQQw7BCsg/YpaB6arLtD3lc1wMP77SYuZbcvmFQ
 jKHPs2qnsfPVS9ejE+UQG5JBoi2v2aAIhFuSGzDbRSIVtOL0+wOImiuWGbS63cLV85Of
 +GyNAjiPsS+GhQOyw45Xr6MKjGSbqa3FIkjRiM7wNxtiQQLTXJOcS56ogOB1MAYnCtkU
 2gOA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=T9cWmq64Ia6SGcdA+iZ6CUVkHgH1b7/1Mq85m2wR4gw=;
 fh=akxNSg0YW2ue3bzpdqcW8jokUN95LntiSHNKHtp6D98=;
 b=Qsbhwj9BTbZO8AxoOOo+YVpd/dmy4X7oKOMqxa/jR/Hjm7ZqlazReWI3AVJSp6yf22
 WTvSetkndkrL8f0GGD/hdZy9ErWhzpoY8EnADcD9y4k8Rnlm/QoMABt2FcfbWWL0VzLN
 E+MBOfMfd4M6SkXc/gx6GDp/wMvkxwxCpAj/rSjV9UjbJFsBjyXXem4J70AYw5Jcw8bR
 3Fi/Wf1xPi25JTxbdQodp65BYbpgT4Jg1QZhpRH0ZWEZo5mQuMsAmYIJHikEKrUBl7iU
 Txv6ATQCPqYO+Fi9TcvIUcqSJv/bxqPiRMeL6WHuZen0amtjywEFbSxtvlSo+Z0n+TDl
 7zDg==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797534753; x=1798139553; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=T9cWmq64Ia6SGcdA+iZ6CUVkHgH1b7/1Mq85m2wR4gw=;
 b=gbxwloUcSP5Ld1PbTHnSeYq3pSbTPXhQdVdtBeCSsrJfeWXsCMfw+bok9Kqnb95smS
 Kyg3rJrYOC/HOhMYJK+txF07OLvTdAFhGQY575zg6WkTHDCYYrKyOG2hwI2E33pfJRMg
 qjht/xyfUQZ4DQl++ql+0Gku4NMs4fe1k/+OWctT31lSg07vbJXx7k+7TcT8xCPveV8f
 3AlFjZcM9Gy4TchjBKeiZvhvjPFvCKtyaLZC64cWfpkLJmuxxCcA65W68zkeE6Fl25Xd
 q7/eKAyGlp1twCeS+QFPW0HlkIBxkp9yZHqdovFqVpiFPGieqzu9UgN8K4atrOSzMjwj
 8hXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797534753; x=1798139553;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=T9cWmq64Ia6SGcdA+iZ6CUVkHgH1b7/1Mq85m2wR4gw=;
 b=PX2obhK5sVapluLG6D4q0Qud4GRWAngXXYZ0snFRGZMqG9wtDz5Spi7/4uNYGb8O1y
 lTHp8UJaIZG/QDE9MBn6ZAk2BrvlKMhEnISLpTUGt89phcguR+yRghAD18Ruhryyh9nM
 4umwsbUnX1bv9dtxlPomrAVZKUjkeYKz+H65OYJEMO+ljrtBr7K0HA/R+QtFpv6fOHjz
 CRuD4W0LhGM0O1OoSe58Ug4Q+H/OhkrmiBjZLHiLCLn1XuzMqlGEy0e87i8Vf9hepNkk
 Xw8Pr9AFiJCe20TlqRrhJX6WR4kTVDjmfhqsTBDxk8xyRlwPfDeCfCajtzWEhr+XSa3d
 biNg==
X-Gm-Message-State: AB4q+uENwsQjwSRPx4CFkKozQHz7fxQYmfypW/eYzjxxQjgpNBeNX5jE
 4Uj2swujecVTJiI8sgOx00sI5x2RZ3wl6fav26WhTOcet6pjtPWD6EdGkutvOfwbE1s+CYW0tTs
 ix2y6NQqDm4DlfouFt254Qh1ljCLnqNU+4P2Ky/g=
X-Gm-Gg: AZFdTZfPhe14P0MMqo1AHGBfp2YEXl9HLZz+YOiPDk2xQAFPVwxgIfk3Hnfv2mBt6uO
 8UdjwLgFPaPXc84j3pjhQbwK6f9GFzcz8ZAFw4ku+Ib3IzpIkbw/tIWTN5dL620oFQUMGrUsPJC
 7PjuTKUkLiFgczbQVbkGpdweeLlZ/OtT30OdocCLWLgn4ikgexYsr1v2GRGFILOP0aKcXkK/kkY
 rTwu6uoWx4khkq60wv90tBc/QxvcOFtXRqRRqvZa8rBdOdH+JR6Sokn+kPyA5ZVvfWS0STadTac
 gmHX/Mz+RQ820lJZuV/h3P7fJxMNNyshdvqc7d7VgZWZ0sZZ1M1Ox15cHdJABvcCYzpv3P/+Sy6
 bJduvXCM1Q5HOd2Nb2cf0ZCwl+okeyHz7fzDigwZXZo+iLqs7i5aLykHIbTc=
X-Received: by 2002:a05:600c:3b09:b0:4bc:8888:bee6 with SMTP id
 5b1f17b1804b1-4bd9e0dc47dmr55124905e9.30.1797534753205; Thu, 17 Dec 2026
 11:12:33 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261214150952.418796-1-tribbin@gmail.com>
In-Reply-To: <20261214150952.418796-1-tribbin@gmail.com>
From: Robin van Westrenen <tribbin@gmail.com>
Date: Thu, 17 Dec 2026 20:12:20 +0100
X-Gm-Features: Aa3M54od8-VZ-JOCHe5wX2VCMyTd9Lem1yiggBUH5Gd_u-YV5O2ro3zIYSggBas
Message-ID: <CAF2PE3ZA18fnBQyXqmiuhmNoxTShLcZVJi0ZXoBQiFkT7AxzTQ@mail.gmail.com>
Subject: Re: [PATCH v5] drm/amd/display: keep the lowest UCLK unused when a
 debug bit is set
To: amd-gfx@lists.freedesktop.org
Cc: harry.wentland@amd.com, sunpeng.li@amd.com, siqueira@igalia.com, 
 alexander.deucher@amd.com
Content-Type: multipart/alternative; boundary="0000000000006fb27e0662d92c8c"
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
X-Spam-Status: No, score=-10.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--0000000000006fb27e0662d92c8c
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hello,

Gentle ping on this series, posted a few days ago. Any thoughts, or
anything you would like changed?

Status for the record: the v5 automated review by sashiko came back
clean (zero findings). The change is opt-in behind the dcdebugmask
bit, so nothing moves on systems that do not set it. I run the stack
with this patch as my daily work driver on Debian 7.3.4 backports:
idle holds 456 MHz at 165 Hz, and suspend/resume cycles are clean.

Happy to re-test on my hardware (RX 6950 XT / Navi 21) if that helps.

Thank you,
Robin van Westrenen

On Mon, Dec 14, 2026 at 4:09=E2=80=AFPM Robin van Westrenen <tribbin@gmail.=
com>
wrote:

> A short blank cannot finish the full DRAM clock change required to enter
> or leave the lowest UCLK level.
>
> When the blank is too short, natural p-state validation fails and the
> driver falls back to firmware based vblank stretching. The dummy p-state
> table gives that fallback a 38 us latency entry that fits the blank, and
> dcn20_calculate_dlg_params() sets p_state_change_support whenever
> firmware switching is active, so the stock driver still sends the low
> request. This patch does not touch the dummy table, the fallback, or
> that flag. It changes only the number sent to the SMU.
>
> On one Navi 21 with one 3440x1440 panel, the 165 Hz blank is about
> 168 us. The full DRAM watermark was 412.7 us and does not fit. The dummy
> entry in use was 38 us and does fit, so the stock driver also runs this
> mode at 96 MHz. While UCLK was idle at 1124 MHz and about 38 W, the live
> state still had dramclk_khz at 96000 and both p-state support flags
> clear. With those flags clear, the stock function sends the top of the
> table.
>
> DC_DISABLE_LOWEST_UCLK (amdgpu.dcdebugmask=3D0x400000) raises every UCLK
> hard-min below clock-table entry 1 to that entry. It does not look at
> the blank. Entry 0 is the full DRAM change and the table is in DPM
> order. A request already at or above entry 1 is sent unchanged,
> including the path that pins UCLK at the top. The bit is clear by
> default, and with it clear the number sent is unchanged. The clamp
> lives in the DCN 3.0 clock manager; other clock managers ignore the
> bit.
>
> With the bit clear, idle still uses 96 MHz at about 16 W, and a GPU load
> reaches 1124 MHz and returns to 96 MHz. With the bit set, at 165 Hz,
> idle stays at 456 MHz and about 23 W, and a load reaches 1124 MHz and
> returns to 456 MHz.
>
> Signed-off-by: Robin van Westrenen <tribbin@gmail.com>
> ---
> Changes in v5:
> - Correct the DCN scope wording in the kernel-doc and commit message per
>   review: the clamp lives in the DCN 3.0 clock manager, which also
>   serves Dimgrey Cavefish and Beige Goby (3.0.2/3.0.3); Van Gogh
>   (3.0.1) uses a separate clock manager. No logic change; a
>   DCN_VERSION_3_0 check was not added because it would disable the
>   floor on 3.0.2/3.0.3 without benefit.
>  .../gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c |  3 +
>  .../display/dc/clk_mgr/dcn30/dcn30_clk_mgr.c  | 58 ++++++++++++++-----
>  drivers/gpu/drm/amd/display/dc/dc.h           |  1 +
>  drivers/gpu/drm/amd/include/amd_shared.h      |  7 +++
>  4 files changed, 55 insertions(+), 14 deletions(-)
>
> diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
> b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
> index f3fe64288..47d9e4b60 100644
> --- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
> +++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
> @@ -793,6 +793,9 @@ static int amdgpu_dm_init(struct amdgpu_device *adev)
>         if (amdgpu_dc_debug_mask & DC_SKIP_DETECTION_LT)
>                 adev->dm.dc->debug.skip_detection_link_training =3D true;
>
> +       if (amdgpu_dc_debug_mask & DC_DISABLE_LOWEST_UCLK)
> +               adev->dm.dc->debug.disable_lowest_uclk =3D true;
> +
>         adev->dm.dc->debug.visual_confirm =3D amdgpu_dc_visual_confirm;
>
>         /* TODO: Remove after DP2 receiver gets proper support of Cable I=
D
> feature */
> diff --git a/drivers/gpu/drm/amd/display/dc/clk_mgr/dcn30/dcn30_clk_mgr.c
> b/drivers/gpu/drm/amd/display/dc/clk_mgr/dcn30/dcn30_clk_mgr.c
> index 80bdaf762..b43091125 100644
> --- a/drivers/gpu/drm/amd/display/dc/clk_mgr/dcn30/dcn30_clk_mgr.c
> +++ b/drivers/gpu/drm/amd/display/dc/clk_mgr/dcn30/dcn30_clk_mgr.c
> @@ -190,6 +190,35 @@ static int dcn30_get_vco_frequency_from_reg(struct
> clk_mgr_internal *clk_mgr)
>         return dc_fixpt_floor(pll_req);
>  }
>
> +static unsigned int dcn3_uclk_min_mhz(struct clk_mgr *clk_mgr_base,
> +                       unsigned int requested_mhz)
> +{
> +       struct dc *dc =3D clk_mgr_base->ctx->dc;
> +       struct clk_bw_params *bw =3D clk_mgr_base->bw_params;
> +       unsigned int floor;
> +
> +       if (!dc || !dc->debug.disable_lowest_uclk)
> +               return requested_mhz;
> +
> +       if (!bw || bw->clk_table.num_entries < 2)
> +               return requested_mhz;
> +
> +       /* the floor is the next level up; the table is in DPM order */
> +       floor =3D bw->clk_table.entries[1].memclk_mhz;
> +       if (!floor || requested_mhz >=3D floor)
> +               return requested_mhz;
> +
> +       return floor;
> +}
> +
> +static void dcn3_send_uclk_hard_min(struct clk_mgr *clk_mgr_base,
> +                       struct clk_mgr_internal *clk_mgr, unsigned int
> requested_mhz)
> +{
> +       uint16_t mhz =3D (uint16_t)dcn3_uclk_min_mhz(clk_mgr_base,
> requested_mhz);
> +
> +       dcn30_smu_set_hard_min_by_freq(clk_mgr, PPCLK_UCLK, mhz);
> +}
> +
>  static void dcn3_update_clocks(struct clk_mgr *clk_mgr_base,
>                         struct dc_state *context,
>                         bool safe_to_lower)
> @@ -269,12 +298,12 @@ static void dcn3_update_clocks(struct clk_mgr
> *clk_mgr_base,
>                 if (!clk_mgr_base->clks.p_state_change_support) {
>                         if (dc->clk_mgr->dc_mode_softmax_enabled &&
>                                 new_clocks->dramclk_khz <=3D
> (int)(dc->clk_mgr->bw_params->dc_mode_softmax_memclk * 1000))
> -                               dcn30_smu_set_hard_min_by_freq(clk_mgr,
> PPCLK_UCLK,
> -
>  (uint16_t)dc->clk_mgr->bw_params->dc_mode_softmax_memclk);
> +                               dcn3_send_uclk_hard_min(clk_mgr_base,
> clk_mgr,
> +
>  dc->clk_mgr->bw_params->dc_mode_softmax_memclk);
>                         else
> -                               dcn30_smu_set_hard_min_by_freq(clk_mgr,
> PPCLK_UCLK,
> -
>  (uint16_t)clk_mgr_base->bw_params->clk_table.entries[
> -
>  clk_mgr_base->bw_params->clk_table.num_entries - 1].memclk_mhz);
> +                               dcn3_send_uclk_hard_min(clk_mgr_base,
> clk_mgr,
> +
>  clk_mgr_base->bw_params->clk_table.entries[
> +
>  clk_mgr_base->bw_params->clk_table.num_entries - 1].memclk_mhz);
>                 }
>         }
>
> @@ -287,7 +316,8 @@ static void dcn3_update_clocks(struct clk_mgr
> *clk_mgr_base,
>         /* set UCLK to requested value if P-State switching is supported,
> or to re-enable P-State switching */
>         if (clk_mgr_base->clks.p_state_change_support &&
>                         (update_uclk ||
> !clk_mgr_base->clks.prev_p_state_change_support))
> -               dcn30_smu_set_hard_min_by_freq(clk_mgr, PPCLK_UCLK,
> (uint16_t)khz_to_mhz_ceil(clk_mgr_base->clks.dramclk_khz));
> +               dcn3_send_uclk_hard_min(clk_mgr_base, clk_mgr,
> +
>  khz_to_mhz_ceil(clk_mgr_base->clks.dramclk_khz));
>
>         if (should_set_clock(safe_to_lower, new_clocks->dppclk_khz,
> clk_mgr_base->clks.dppclk_khz)) {
>                 if (clk_mgr_base->clks.dppclk_khz > new_clocks->dppclk_kh=
z)
> @@ -368,15 +398,15 @@ static void dcn3_set_hard_min_memclk(struct clk_mgr
> *clk_mgr_base, bool current_
>
>         if (current_mode) {
>                 if (clk_mgr_base->clks.p_state_change_support)
> -                       dcn30_smu_set_hard_min_by_freq(clk_mgr, PPCLK_UCL=
K,
> -
>  (uint16_t)khz_to_mhz_ceil(clk_mgr_base->clks.dramclk_khz));
> +                       dcn3_send_uclk_hard_min(clk_mgr_base, clk_mgr,
> +
>  khz_to_mhz_ceil(clk_mgr_base->clks.dramclk_khz));
>                 else
> -                       dcn30_smu_set_hard_min_by_freq(clk_mgr, PPCLK_UCL=
K,
> -
>  (uint16_t)clk_mgr_base->bw_params->clk_table.entries[
> -
>  clk_mgr_base->bw_params->clk_table.num_entries - 1].memclk_mhz);
> +                       dcn3_send_uclk_hard_min(clk_mgr_base, clk_mgr,
> +
>  clk_mgr_base->bw_params->clk_table.entries[
> +
>  clk_mgr_base->bw_params->clk_table.num_entries - 1].memclk_mhz);
>         } else {
> -               dcn30_smu_set_hard_min_by_freq(clk_mgr, PPCLK_UCLK,
> -
>  (uint16_t)clk_mgr_base->bw_params->clk_table.entries[0].memclk_mhz);
> +               dcn3_send_uclk_hard_min(clk_mgr_base, clk_mgr,
> +
>  clk_mgr_base->bw_params->clk_table.entries[0].memclk_mhz);
>         }
>  }
>
> @@ -408,7 +438,7 @@ static void dcn3_set_min_memclk(struct clk_mgr
> *clk_mgr_base, unsigned int memcl
>
>         if (!clk_mgr->smu_present)
>                 return;
> -       dcn30_smu_set_hard_min_by_freq(clk_mgr, PPCLK_UCLK,
> (uint16_t)memclk_mhz);
> +       dcn3_send_uclk_hard_min(clk_mgr_base, clk_mgr, memclk_mhz);
>  }
>
>  /* Get current memclk states, update bounding box */
> diff --git a/drivers/gpu/drm/amd/display/dc/dc.h
> b/drivers/gpu/drm/amd/display/dc/dc.h
> index d30cb747d..385fcd4a2 100644
> --- a/drivers/gpu/drm/amd/display/dc/dc.h
> +++ b/drivers/gpu/drm/amd/display/dc/dc.h
> @@ -1247,6 +1247,7 @@ struct dc_debug_options {
>         uint32_t fixed_vs_aux_delay_config_wa;
>         bool force_disable_subvp;
>         bool force_subvp_mclk_switch;
> +       bool disable_lowest_uclk;
>         bool allow_sw_cursor_fallback;
>         unsigned int force_subvp_num_ways;
>         unsigned int force_mall_ss_num_ways;
> diff --git a/drivers/gpu/drm/amd/include/amd_shared.h
> b/drivers/gpu/drm/amd/include/amd_shared.h
> index db24bacb8..792c8b4f2 100644
> --- a/drivers/gpu/drm/amd/include/amd_shared.h
> +++ b/drivers/gpu/drm/amd/include/amd_shared.h
> @@ -418,6 +418,13 @@ enum DC_DEBUG_MASK {
>          * @DC_SKIP_DETECTION_LT: (0x200000) If set, skip detection link
> training
>          */
>         DC_SKIP_DETECTION_LT =3D 0x200000,
> +
> +       /**
> +        * @DC_DISABLE_LOWEST_UCLK: (0x400000) If set, do not use the
> lowest
> +        * UCLK level. Implemented in the DCN 3.0 clock manager; other
> clock
> +        * managers ignore the bit.
> +        */
> +       DC_DISABLE_LOWEST_UCLK =3D 0x400000,
>  };
>
>  enum amd_dpm_forced_level;
> --
> 2.47.3
>
>

--0000000000006fb27e0662d92c8c
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Hello,<br><br>Gentle ping on this series, posted a few day=
s ago. Any thoughts, or<br>anything you would like changed?<br><br>Status f=
or the record: the v5 automated review by sashiko came back<br>clean (zero =
findings). The change is opt-in behind the dcdebugmask<br>bit, so nothing m=
oves on systems that do not set it. I run the stack<br>with this patch as m=
y daily work driver on Debian 7.3.4 backports:<br>idle holds 456 MHz at 165=
 Hz, and suspend/resume cycles are clean.<br><br>Happy to re-test on my har=
dware (RX 6950 XT / Navi 21) if that helps.<br><br>Thank you,<br>Robin van =
Westrenen</div><br><div class=3D"gmail_quote gmail_quote_container"><div di=
r=3D"ltr" class=3D"gmail_attr">On Mon, Dec 14, 2026 at 4:09=E2=80=AFPM Robi=
n van Westrenen &lt;<a href=3D"mailto:tribbin@gmail.com">tribbin@gmail.com<=
/a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0=
px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);padding-left:1ex">A=
 short blank cannot finish the full DRAM clock change required to enter<br>
or leave the lowest UCLK level.<br>
<br>
When the blank is too short, natural p-state validation fails and the<br>
driver falls back to firmware based vblank stretching. The dummy p-state<br=
>
table gives that fallback a 38 us latency entry that fits the blank, and<br=
>
dcn20_calculate_dlg_params() sets p_state_change_support whenever<br>
firmware switching is active, so the stock driver still sends the low<br>
request. This patch does not touch the dummy table, the fallback, or<br>
that flag. It changes only the number sent to the SMU.<br>
<br>
On one Navi 21 with one 3440x1440 panel, the 165 Hz blank is about<br>
168 us. The full DRAM watermark was 412.7 us and does not fit. The dummy<br=
>
entry in use was 38 us and does fit, so the stock driver also runs this<br>
mode at 96 MHz. While UCLK was idle at 1124 MHz and about 38 W, the live<br=
>
state still had dramclk_khz at 96000 and both p-state support flags<br>
clear. With those flags clear, the stock function sends the top of the<br>
table.<br>
<br>
DC_DISABLE_LOWEST_UCLK (amdgpu.dcdebugmask=3D0x400000) raises every UCLK<br=
>
hard-min below clock-table entry 1 to that entry. It does not look at<br>
the blank. Entry 0 is the full DRAM change and the table is in DPM<br>
order. A request already at or above entry 1 is sent unchanged,<br>
including the path that pins UCLK at the top. The bit is clear by<br>
default, and with it clear the number sent is unchanged. The clamp<br>
lives in the DCN 3.0 clock manager; other clock managers ignore the<br>
bit.<br>
<br>
With the bit clear, idle still uses 96 MHz at about 16 W, and a GPU load<br=
>
reaches 1124 MHz and returns to 96 MHz. With the bit set, at 165 Hz,<br>
idle stays at 456 MHz and about 23 W, and a load reaches 1124 MHz and<br>
returns to 456 MHz.<br>
<br>
Signed-off-by: Robin van Westrenen &lt;<a href=3D"mailto:tribbin@gmail.com"=
 target=3D"_blank">tribbin@gmail.com</a>&gt;<br>
---<br>
Changes in v5:<br>
- Correct the DCN scope wording in the kernel-doc and commit message per<br=
>
=C2=A0 review: the clamp lives in the DCN 3.0 clock manager, which also<br>
=C2=A0 serves Dimgrey Cavefish and Beige Goby (3.0.2/3.0.3); Van Gogh<br>
=C2=A0 (3.0.1) uses a separate clock manager. No logic change; a<br>
=C2=A0 DCN_VERSION_3_0 check was not added because it would disable the<br>
=C2=A0 floor on 3.0.2/3.0.3 without benefit.<br>
=C2=A0.../gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c |=C2=A0 3 +<br>
=C2=A0.../display/dc/clk_mgr/dcn30/dcn30_clk_mgr.c=C2=A0 | 58 +++++++++++++=
+-----<br>
=C2=A0drivers/gpu/drm/amd/display/dc/dc.h=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0|=C2=A0 1 +<br>
=C2=A0drivers/gpu/drm/amd/include/amd_shared.h=C2=A0 =C2=A0 =C2=A0 |=C2=A0 =
7 +++<br>
=C2=A04 files changed, 55 insertions(+), 14 deletions(-)<br>
<br>
diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c b/drivers/gp=
u/drm/amd/display/amdgpu_dm/amdgpu_dm.c<br>
index f3fe64288..47d9e4b60 100644<br>
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c<br>
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c<br>
@@ -793,6 +793,9 @@ static int amdgpu_dm_init(struct amdgpu_device *adev)<b=
r>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 if (amdgpu_dc_debug_mask &amp; DC_SKIP_DETECTIO=
N_LT)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 adev-&gt;dm.dc-&gt;=
debug.skip_detection_link_training =3D true;<br>
<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0if (amdgpu_dc_debug_mask &amp; DC_DISABLE_LOWES=
T_UCLK)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0adev-&gt;dm.dc-&gt;=
debug.disable_lowest_uclk =3D true;<br>
+<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 adev-&gt;dm.dc-&gt;debug.visual_confirm =3D amd=
gpu_dc_visual_confirm;<br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 /* TODO: Remove after DP2 receiver gets proper =
support of Cable ID feature */<br>
diff --git a/drivers/gpu/drm/amd/display/dc/clk_mgr/dcn30/dcn30_clk_mgr.c b=
/drivers/gpu/drm/amd/display/dc/clk_mgr/dcn30/dcn30_clk_mgr.c<br>
index 80bdaf762..b43091125 100644<br>
--- a/drivers/gpu/drm/amd/display/dc/clk_mgr/dcn30/dcn30_clk_mgr.c<br>
+++ b/drivers/gpu/drm/amd/display/dc/clk_mgr/dcn30/dcn30_clk_mgr.c<br>
@@ -190,6 +190,35 @@ static int dcn30_get_vco_frequency_from_reg(struct clk=
_mgr_internal *clk_mgr)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 return dc_fixpt_floor(pll_req);<br>
=C2=A0}<br>
<br>
+static unsigned int dcn3_uclk_min_mhz(struct clk_mgr *clk_mgr_base,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0unsigned int requested_mhz)<br>
+{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0struct dc *dc =3D clk_mgr_base-&gt;ctx-&gt;dc;<=
br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0struct clk_bw_params *bw =3D clk_mgr_base-&gt;b=
w_params;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0unsigned int floor;<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0if (!dc || !dc-&gt;debug.disable_lowest_uclk)<b=
r>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return requested_mh=
z;<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0if (!bw || bw-&gt;clk_table.num_entries &lt; 2)=
<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return requested_mh=
z;<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0/* the floor is the next level up; the table is=
 in DPM order */<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0floor =3D bw-&gt;clk_table.entries[1].memclk_mh=
z;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0if (!floor || requested_mhz &gt;=3D floor)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return requested_mh=
z;<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0return floor;<br>
+}<br>
+<br>
+static void dcn3_send_uclk_hard_min(struct clk_mgr *clk_mgr_base,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0struct clk_mgr_internal *clk_mgr, unsigned int requested_mhz)<br>
+{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0uint16_t mhz =3D (uint16_t)dcn3_uclk_min_mhz(cl=
k_mgr_base, requested_mhz);<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0dcn30_smu_set_hard_min_by_freq(clk_mgr, PPCLK_U=
CLK, mhz);<br>
+}<br>
+<br>
=C2=A0static void dcn3_update_clocks(struct clk_mgr *clk_mgr_base,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 struct dc_state *context,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 bool safe_to_lower)<br>
@@ -269,12 +298,12 @@ static void dcn3_update_clocks(struct clk_mgr *clk_mg=
r_base,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if (!clk_mgr_base-&=
gt;clks.p_state_change_support) {<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 if (dc-&gt;clk_mgr-&gt;dc_mode_softmax_enabled &amp;&amp;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 new_clocks-&gt;dramclk_khz &lt;=3D (=
int)(dc-&gt;clk_mgr-&gt;bw_params-&gt;dc_mode_softmax_memclk * 1000))<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0dcn30_smu_set_hard_min_by_freq(clk_mg=
r, PPCLK_UCLK,<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0(uint16_t=
)dc-&gt;clk_mgr-&gt;bw_params-&gt;dc_mode_softmax_memclk);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0dcn3_send_uclk_hard_min(clk_mgr_base,=
 clk_mgr,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0dc-&gt;clk_mgr-&gt;bw_params-&gt;dc_mode_softmax_memclk=
);<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 else<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0dcn30_smu_set_hard_min_by_freq(clk_mg=
r, PPCLK_UCLK,<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0(uint16_t=
)clk_mgr_base-&gt;bw_params-&gt;clk_table.entries[<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0clk_mgr_base-&gt;bw_params-&gt;clk_table.num_entries - =
1].memclk_mhz);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0dcn3_send_uclk_hard_min(clk_mgr_base,=
 clk_mgr,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0clk_mgr_base-&gt;bw_params-&gt;clk_table.entries[<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0clk_mgr_base-&gt;bw_params-=
&gt;clk_table.num_entries - 1].memclk_mhz);<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
<br>
@@ -287,7 +316,8 @@ static void dcn3_update_clocks(struct clk_mgr *clk_mgr_=
base,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 /* set UCLK to requested value if P-State switc=
hing is supported, or to re-enable P-State switching */<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 if (clk_mgr_base-&gt;clks.p_state_change_suppor=
t &amp;&amp;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 (update_uclk || !clk_mgr_base-&gt;clks.prev_p_state_change_suppo=
rt))<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0dcn30_smu_set_hard_=
min_by_freq(clk_mgr, PPCLK_UCLK, (uint16_t)khz_to_mhz_ceil(clk_mgr_base-&gt=
;clks.dramclk_khz));<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0dcn3_send_uclk_hard=
_min(clk_mgr_base, clk_mgr,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0khz_to_mhz_ceil(clk_mgr_base-&gt;clks=
.dramclk_khz));<br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 if (should_set_clock(safe_to_lower, new_clocks-=
&gt;dppclk_khz, clk_mgr_base-&gt;clks.dppclk_khz)) {<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if (clk_mgr_base-&g=
t;clks.dppclk_khz &gt; new_clocks-&gt;dppclk_khz)<br>
@@ -368,15 +398,15 @@ static void dcn3_set_hard_min_memclk(struct clk_mgr *=
clk_mgr_base, bool current_<br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 if (current_mode) {<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if (clk_mgr_base-&g=
t;clks.p_state_change_support)<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0dcn30_smu_set_hard_min_by_freq(clk_mgr, PPCLK_UCLK,<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0(uint16_t=
)khz_to_mhz_ceil(clk_mgr_base-&gt;clks.dramclk_khz));<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0dcn3_send_uclk_hard_min(clk_mgr_base, clk_mgr,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0khz_to_mh=
z_ceil(clk_mgr_base-&gt;clks.dramclk_khz));<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 else<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0dcn30_smu_set_hard_min_by_freq(clk_mgr, PPCLK_UCLK,<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0(uint16_t=
)clk_mgr_base-&gt;bw_params-&gt;clk_table.entries[<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0clk_mgr_base-&gt;bw_params-=
&gt;clk_table.num_entries - 1].memclk_mhz);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0dcn3_send_uclk_hard_min(clk_mgr_base, clk_mgr,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0clk_mgr_b=
ase-&gt;bw_params-&gt;clk_table.entries[<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0clk_mgr_base-&gt;bw_params-&gt;clk_table.num_entries - =
1].memclk_mhz);<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 } else {<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0dcn30_smu_set_hard_=
min_by_freq(clk_mgr, PPCLK_UCLK,<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0(uint16_t)clk_mgr_base-&gt;bw_params-=
&gt;clk_table.entries[0].memclk_mhz);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0dcn3_send_uclk_hard=
_min(clk_mgr_base, clk_mgr,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0clk_mgr_base-&gt;bw_params-&gt;clk_ta=
ble.entries[0].memclk_mhz);<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
=C2=A0}<br>
<br>
@@ -408,7 +438,7 @@ static void dcn3_set_min_memclk(struct clk_mgr *clk_mgr=
_base, unsigned int memcl<br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 if (!clk_mgr-&gt;smu_present)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 return;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0dcn30_smu_set_hard_min_by_freq(clk_mgr, PPCLK_U=
CLK, (uint16_t)memclk_mhz);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0dcn3_send_uclk_hard_min(clk_mgr_base, clk_mgr, =
memclk_mhz);<br>
=C2=A0}<br>
<br>
=C2=A0/* Get current memclk states, update bounding box */<br>
diff --git a/drivers/gpu/drm/amd/display/dc/dc.h b/drivers/gpu/drm/amd/disp=
lay/dc/dc.h<br>
index d30cb747d..385fcd4a2 100644<br>
--- a/drivers/gpu/drm/amd/display/dc/dc.h<br>
+++ b/drivers/gpu/drm/amd/display/dc/dc.h<br>
@@ -1247,6 +1247,7 @@ struct dc_debug_options {<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 uint32_t fixed_vs_aux_delay_config_wa;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 bool force_disable_subvp;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 bool force_subvp_mclk_switch;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0bool disable_lowest_uclk;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 bool allow_sw_cursor_fallback;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 unsigned int force_subvp_num_ways;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 unsigned int force_mall_ss_num_ways;<br>
diff --git a/drivers/gpu/drm/amd/include/amd_shared.h b/drivers/gpu/drm/amd=
/include/amd_shared.h<br>
index db24bacb8..792c8b4f2 100644<br>
--- a/drivers/gpu/drm/amd/include/amd_shared.h<br>
+++ b/drivers/gpu/drm/amd/include/amd_shared.h<br>
@@ -418,6 +418,13 @@ enum DC_DEBUG_MASK {<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0* @DC_SKIP_DETECTION_LT: (0x200000) If se=
t, skip detection link training<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0*/<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 DC_SKIP_DETECTION_LT =3D 0x200000,<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0/**<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 * @DC_DISABLE_LOWEST_UCLK: (0x400000) If set, =
do not use the lowest<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 * UCLK level. Implemented in the DCN 3.0 clock=
 manager; other clock<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 * managers ignore the bit.<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 */<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0DC_DISABLE_LOWEST_UCLK =3D 0x400000,<br>
=C2=A0};<br>
<br>
=C2=A0enum amd_dpm_forced_level;<br>
-- <br>
2.47.3<br>
<br>
</blockquote></div>

--0000000000006fb27e0662d92c8c--
