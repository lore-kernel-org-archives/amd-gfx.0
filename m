Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 015C3606A31C
	for <amd-gfx@archiver.kernel.org>; Mon, 30 Nov 2026 16:41:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SuHu6NCl
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8820310E9A3;
	Mon, 30 Nov 2026 16:41:31 +0000 (UTC)
Received: from mail-ot1-f49.google.com (mail-ot1-f49.google.com
 [209.85.210.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B961310E5F2
 for <amd-gfx@lists.freedesktop.org>; Mon, 30 Nov 2026 16:41:25 +0000 (UTC)
Received: by mail-ot1-f49.google.com with SMTP id
 46e09a7af769-861967d1845so1243982a34.2
 for <amd-gfx@lists.freedesktop.org>; Mon, 30 Nov 2026 08:41:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796056885; cv=none;
 d=google.com; s=arc-20260327;
 b=G4hfb5hrKtUxlmAxCdIPQ7TmHjEWkMdRCxGphU29fe/9Muig5Ir1NQhiuClife+gjE
 kuzXdnbtMD6FVlyfsBa4qU86TqFNmMgNmBIhjkEzk4zMpEyfJGrZsir28jGElCyYsmvv
 EFL9h03jXUAnCMfTfcFuy3fF7Pa4GbCUM08bkReCbtnkw2h6C3JNbt8uku9o6tvivxJc
 7Uv9mSsXUVCiDHJKK2u49JzI1pIQahcFGdYd1mWDGd0WwjteWCOBsrB53vj/myFPzhdn
 86pePY1zG6LHa4m2Xcr2FGu7g2L5KLDl+4amAxLbZEEkGRlShvbMyVZnEzVBArpcaBM+
 YXTw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=mAYaU4LlNxNJFJvwypCiJcV8Ecps0yNI+S/NO3m2YRE=;
 fh=BTy8pAXF2/Nzuo+xlUDmJxqd+WxGTcoGmWtl7koF6/4=;
 b=n22B75WWW4OKQ4gb+39yvrrFtn0zVhVEALRb/ONgZTbQ2K3wxNP4oFHOf1fqy/r4vv
 NlbEf1RBviQEaAA3xo2PX7fYsRd0LxM/NYS6x90f1lCFHu8MGHAPISFQG7s/kNbHA/pJ
 BL9SOr0zx7mxRdfzguP6ZZvJumvtOxmkIL5hxqK3OacVZHesnW5qwtweRzKNh/MmomCW
 ZX+wSBPPDpLPwZgP9C8tvcrdAIAGex6+muuzB4sAg7D1EFhgvFo8arGoVu78/OdAdC8A
 RTRauwlEF1sc89n2ianK1X9gYr+5dykslCmq6sZ18qUcZfXys1C1I9SKVymPUYlh5xIB
 wFZA==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796056885; x=1796661685; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=mAYaU4LlNxNJFJvwypCiJcV8Ecps0yNI+S/NO3m2YRE=;
 b=SuHu6NClWpVCFcziuaTddzJbAuevsT/vLoVXgP2UWXV4sxVPicNE8tQKvx/wyGOEDC
 P7qZjpeJ1WSU77Oxg/tMpThTEO1w0U3Z23a8T6EDneCIzuQ/90vsi3QtTsabJrQfwC5G
 YZP2CMeqsr72pG4TnldxSxRU+Szm4ce+K2H+L6h5CvJjaOkF3mR6DQlUQ8uCYMY6ptXP
 +NbI7d0AqVl8vIX4iwTx9r/xa0av7pXZJm299IF6Rbw9qR8gAy91vB6u1ewIu4bd2Gb9
 MY7D9B86fiT8Bp16dmjmO0DX9/7Cdx91jZHLyM8dGcFTYAzvLcjl9GNR0mv6GUwUepXE
 uEtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796056885; x=1796661685;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=mAYaU4LlNxNJFJvwypCiJcV8Ecps0yNI+S/NO3m2YRE=;
 b=rmjIBHTqe8sXzQPjEor1fYE/zbvMIMabJHy6Y0ZGDlLAK9KgqPCOOFxEWmiM0GPMdS
 pcJG+0qrv8cRmhXxRLn+wqwi+5YXRsaJz2EVDB6tRzXWdBuTkAIExOVgwo1ppxdzaq+8
 jL7Eo0oTMVR7xZxRV3gvrnidnBpDBqouOatG9wSioACdSv2TBjO90qmK9/uESK/0FU2U
 6OnqT9VkMVFY4OS83OUR5P6kHeOC65UXmeIc9VrK1BvKO0w549XESNKLllHKPqOEWSCL
 JzKIQeJg585xGJBnoyjQt0PCNQzO7Y/6/ZLBJ3FmxO4cw/LNUo6KNl7CuxB/GvwZ8qq3
 Gipw==
X-Gm-Message-State: APuU4Z8ANUqSqRe1BeILrfstYTCVzDF5E8/AhCNF6gE/bOgRihyNzLwp
 Ztw47EFLeTgzec5CH27LA4aQf8DeNKqTgVYzMSbZJVKeExme2hq9eQXiyaizeqgm8OogFd0cPiu
 ufdroro1+K0wZAsptNpdAN3F2SAPytMQ=
X-Gm-Gg: AZFdTZeYfbR2zHh9X4Z4lXICkwg3dZe7IAkTT9/XLdOpCsisQ/yMePqFMj0pz+z/3l7
 MeflkWkd4lcQg/X9tpO60GFn2OYm8n2S2akowMoGk/Q767L1oAkOaAsBkPHR/TwZmx4270JhFCy
 +JAdIeBORR9o4TmrhQ5qZ+7NLFQ7NqI/v+rG8ucz88PTK8F2bbzucW0BW7F283Gi/8nFrFdMGs/
 Bm02mm0ObYBkfernCbkc08BSQlqmNHTUHtU1Vtzifr9CtPi3hHq6/c/LpVXzZrQHa8m8m7PvjbZ
 AWGHm84KHrK+atY8vLwAvqEHon2yx3IUFhY47dDJtsKt4yy8V3pl2u0cZ7C6Rr1Wgp2N6PefJtz
 MphtQWJdL9IPVRBfiofa8r6YHfAWb3HmM+xBQsx3klsLnFlbn6Az9lRtWjx9Gh00U5dzY/Ohu6E
 D1a9ksfq4xhzFZ2meBkfSSksWcHgyMVfACTlcLpgez+N3x9oGy6tBWwkZx4iQ=
X-Received: by 2002:a05:6820:a781:20b0:71a:ed80:f0 with SMTP id
 006d021491bc7-71b393836f1mr29988570eaf.2.1796056884521; Mon, 30 Nov 2026
 08:41:24 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <e6531502-2a60-48bb-b15c-a442b083fa62@gmail.com>
In-Reply-To: <e6531502-2a60-48bb-b15c-a442b083fa62@gmail.com>
From: Alex Deucher <alexdeucher@gmail.com>
Date: Mon, 30 Nov 2026 11:41:12 -0500
X-Gm-Features: Aa3M54p5G28oDqw1NG66NwtK_A8BZ5LR3Tyc0fK4ltN7MmSDEiZwVPozJEUab2k
Message-ID: <CADnq5_NPt_0zPPvDcp4xzTojc7CF2cz263hHbaZg1UMdwC6Gkw@mail.gmail.com>
Subject: Re: [PATCH v5 2/3] drm/amd/display: unlock secondary tile on Apple
 4K/5K iMac panels
To: Richard Lane <richardlanedev@gmail.com>
Cc: "amd-gfx@lists.freedesktop.org" <amd-gfx@lists.freedesktop.org>,
 Alex Deucher <alexander.deucher@amd.com>, 
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>, 
 Rodrigo Siqueira <siqueira@igalia.com>,
 Mario Limonciello <mario.limonciello@amd.com>, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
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
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Acked and applied.  Thanks!

Alex

On Mon, Nov 30, 2026 at 8:44=E2=80=AFAM Richard Lane <richardlanedev@gmail.=
com> wrote:
>
> Apple 21.5" 4K (iMac18,2, iMac19,2) and 27" 5K (iMac15,1, iMac17,1,
> iMac18,3, Polaris-based iMac19,1) Retina iMacs expose their internal
> panel as a 2x1 tiled display over an eDP root link and a secondary DP
> link. At boot, the panel TCON operates in single-pipe mode and holds the
> secondary DP link's HPD line low until unlocked via DPCD registers.
>
> Enable native tiled detection and link training for DCE < 12 Apple 4K/5K
> Retina iMac panels:
> - Latch the root eDP link via DPCD 0x4F1 prior to reading its EDID in
>   dm_helpers_read_local_edid() on Apple hardware (DCE < 12) so the
>   TCON exposes its full DisplayID tile properties even when Apple and
>   OpenCore Legacy Patcher (OCLP) EFI folders are absent.
> - Point the secondary DP dc_link to the root eDP dc_link
>   (apple_imac_peer) during EDID quirk matching on DCE < 12 iMac15,1
>   (AE01/02), iMac17,1 (AE05/06), iMac18,3 (AE11/12), iMac18,2/19,2
>   (AE19/1A), and Polaris-based iMac19,1 (AE25/26). Match both single
>   and tiled IDs while checking connector_signal =3D=3D SIGNAL_TYPE_EDP so
>   only the root link sets the peer. DCE >=3D 12 support for Vega-based
>   iMac19,1/19,2, iMacPro1,1, and iMac20,x is documented as TODO.
> - Latch the secondary tile via DPCD 0x4F1  on the root eDP link when
>   probing the secondary link, allowing the secondary link to read its
>   EDID and populate DRM's DisplayID tile properties (has_tile,
>   tile_group, and tile_is_single_monitor).
> - Write the 3-byte Boot Camp source table (0x04, 0x1d, 0x03) to DPCD
>   0x310 in dpcd_set_source_specific_data() to unlock the secondary tile.
> - Unlatch both tiles (0x4F1) and clear DP_SOURCE_TABLE_REVISION (0x310)
>   and DP_EDP_CONFIGURATION_SET (0x10A) in amdgpu_dm_apple_imac_unlatch()
>   during dm_suspend() so the TCON returns to single-pipe mode for the
>   EFI boot screen across reboots.
>
> Signed-off-by: Richard Lane <richardlanedev@gmail.com>
> ---
>  .../gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c | 19 ++++++++++
>  .../amd/display/amdgpu_dm/amdgpu_dm_helpers.c | 35 +++++++++++++++++++
>  drivers/gpu/drm/amd/display/dc/dc.h           |  1 +
>  .../drm/amd/display/dc/link/link_detection.c  |  5 +++
>  .../dc/link/protocols/link_dp_capability.c    |  4 +++
>  5 files changed, 64 insertions(+)
>
> diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c b/drivers/=
gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
> index 3d2201285888..6275a585593c 100644
> --- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
> +++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
> @@ -1610,6 +1610,23 @@ STATIC_IFN_KUNIT void dm_destroy_cached_state(stru=
ct amdgpu_device *adev)
>  }
>  EXPORT_IF_KUNIT(dm_destroy_cached_state);
>
> +static void amdgpu_dm_apple_imac_unlatch(struct dc *dc)
> +{
> +       const u8 zeros[3] =3D { 0 };
> +
> +       for (int i =3D 0; i < dc->link_count; i++) {
> +               struct dc_link *link =3D dc->links[i];
> +
> +               if (link->apple_imac_peer) {
> +                       core_link_write_dpcd(link, DP_SOURCE_TABLE_REVISI=
ON, zeros, 3);
> +                       core_link_write_dpcd(link, DP_EDP_CONFIGURATION_S=
ET, zeros, 1);
> +                       core_link_write_dpcd(link, 0x4F1, zeros, 1);
> +                       core_link_write_dpcd(link->apple_imac_peer, 0x4F1=
, zeros, 1);
> +                       break;
> +               }
> +       }
> +}
> +
>  static int dm_suspend(struct amdgpu_ip_block *ip_block)
>  {
>         struct amdgpu_device *adev =3D ip_block->adev;
> @@ -1677,6 +1694,8 @@ static int dm_suspend(struct amdgpu_ip_block *ip_bl=
ock)
>
>         amdgpu_dm_hpd_rx_irq_work_suspend(dm);
>
> +       amdgpu_dm_apple_imac_unlatch(dm->dc);
> +
>         dc_set_power_state(dm->dc, DC_ACPI_CM_POWER_STATE_D3);
>
>         if (dm->dc->caps.ips_support && adev->in_s0ix)
> diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_helpers.c b/=
drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_helpers.c
> index 6192c0f6086d..0863628c9d67 100644
> --- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_helpers.c
> +++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_helpers.c
> @@ -29,6 +29,7 @@
>  #include <linux/string.h>
>  #include <linux/acpi.h>
>  #include <linux/i2c.h>
> +#include <linux/dmi.h>
>
>  #include <drm/drm_atomic.h>
>  #include <drm/drm_probe_helper.h>
> @@ -173,6 +174,31 @@ STATIC_IFN_KUNIT void apply_edid_quirks(struct dc_li=
nk *link, struct edid *edid,
>                 drm_dbg_driver(dev, "Force FreeSync min to 60 Hz on panel=
 id %X\n", panel_id);
>                 edid_caps->panel_patch.force_freesync_min_hz =3D 60;
>                 break;
> +       /*
> +        * Workaround for Apple 21.5" 4K and 27" 5K iMac 2x1 tiled panels
> +        * (eDP root + secondary DP). Point secondary->apple_imac_peer to=
 root
> +        * so detection/suspend can latch/unlatch the TCON via DPCD; matc=
h both
> +        * single/tiled IDs and gate on eDP so only root sets the peer.
> +        * IDs (Single/Tiled): iMac15,1 (AE01/02), iMac17,1 (AE05/06),
> +        * iMac18,3 (AE11/12), iMac18,2/19,2 (AE19/1A), iMac19,1 (AE25/26=
);
> +        * TODO (DCE >=3D 12): iMac19,1/19,2 Vega, iMacPro1,1 (AE1D/1E),
> +        * iMac20,x (AE31/32, AE35/36).
> +        */
> +       case drm_edid_encode_panel_id('A', 'P', 'P', 0xAE01):
> +       case drm_edid_encode_panel_id('A', 'P', 'P', 0xAE02):
> +       case drm_edid_encode_panel_id('A', 'P', 'P', 0xAE05):
> +       case drm_edid_encode_panel_id('A', 'P', 'P', 0xAE06):
> +       case drm_edid_encode_panel_id('A', 'P', 'P', 0xAE11):
> +       case drm_edid_encode_panel_id('A', 'P', 'P', 0xAE12):
> +       case drm_edid_encode_panel_id('A', 'P', 'P', 0xAE19):
> +       case drm_edid_encode_panel_id('A', 'P', 'P', 0xAE1A):
> +       case drm_edid_encode_panel_id('A', 'P', 'P', 0xAE25):
> +       case drm_edid_encode_panel_id('A', 'P', 'P', 0xAE26):
> +               if (link->connector_signal =3D=3D SIGNAL_TYPE_EDP &&
> +                   link->ctx->dce_version < DCE_VERSION_12_0 &&
> +                   (link->link_index ^ 1) < link->dc->link_count)
> +                       link->dc->links[link->link_index ^ 1]->apple_imac=
_peer =3D link;
> +               break;
>         default:
>                 return;
>         }
> @@ -1299,6 +1325,15 @@ enum dc_edid_status dm_helpers_read_local_edid(
>         if (link->dc->hwss.prepare_ddc)
>                 link->dc->hwss.prepare_ddc(link);
>
> +       if (link->connector_signal =3D=3D SIGNAL_TYPE_EDP &&
> +           link->ctx->dce_version < DCE_VERSION_12_0 &&
> +           dmi_match(DMI_SYS_VENDOR, "Apple Inc.")) {
> +               const char *product =3D dmi_get_system_info(DMI_PRODUCT_N=
AME);
> +
> +               if (product && str_has_prefix(product, "iMac"))
> +                       dm_helpers_dp_write_dpcd(ctx, link, 0x4F1, &(cons=
t uint8_t){1}, 1);
> +       }
> +
>         dm_helpers_wait_for_edid_ready(link, ddc);
>
>         /* some dongles read edid incorrectly the first time,
> diff --git a/drivers/gpu/drm/amd/display/dc/dc.h b/drivers/gpu/drm/amd/di=
splay/dc/dc.h
> index 8471dcfe24fd..bd3857267331 100644
> --- a/drivers/gpu/drm/amd/display/dc/dc.h
> +++ b/drivers/gpu/drm/amd/display/dc/dc.h
> @@ -2018,6 +2018,7 @@ struct dc_scratch_space {
>         bool skip_implict_edp_power_control;
>         bool forced_psr_active;
>         enum backlight_control_type backlight_control_type;
> +       struct dc_link *apple_imac_peer;
>  };
>
>  struct dc {
> diff --git a/drivers/gpu/drm/amd/display/dc/link/link_detection.c b/drive=
rs/gpu/drm/amd/display/dc/link/link_detection.c
> index 5b257f003f13..e89664b97419 100644
> --- a/drivers/gpu/drm/amd/display/dc/link/link_detection.c
> +++ b/drivers/gpu/drm/amd/display/dc/link/link_detection.c
> @@ -1651,6 +1651,11 @@ bool link_detect_connection_type(struct dc_link *l=
ink, enum dc_connection_type *
>                 }
>         }
>
> +       if (*type =3D=3D dc_connection_none && link->apple_imac_peer) {
> +               core_link_write_dpcd(link->apple_imac_peer, 0x4F1, &(cons=
t uint8_t){1}, 1);
> +               *type =3D dc_connection_single;
> +       }
> +
>         return true;
>  }
>
> diff --git a/drivers/gpu/drm/amd/display/dc/link/protocols/link_dp_capabi=
lity.c b/drivers/gpu/drm/amd/display/dc/link/protocols/link_dp_capability.c
> index c487c5b87dfd..74954702c5a9 100644
> --- a/drivers/gpu/drm/amd/display/dc/link/protocols/link_dp_capability.c
> +++ b/drivers/gpu/drm/amd/display/dc/link/protocols/link_dp_capability.c
> @@ -1496,6 +1496,10 @@ void dpcd_set_source_specific_data(struct dc_link =
*link)
>                                 link->dc->vendor_signature.data.raw,
>                                 sizeof(link->dc->vendor_signature.data.ra=
w));
>         }
> +
> +       if (link->apple_imac_peer)
> +               core_link_write_dpcd(link, DP_SOURCE_TABLE_REVISION,
> +                                    (const uint8_t[]){0x04, 0x1d, 0x03},=
 3);
>  }
>
>  void dpcd_write_cable_id_to_dprx(struct dc_link *link)
> --
> 2.55.0
