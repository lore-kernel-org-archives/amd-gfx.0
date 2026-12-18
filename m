Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF888606A32D
	for <amd-gfx@archiver.kernel.org>; Fri, 18 Dec 2026 08:53:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l6Qj1qNy
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 61CC610E1D9;
	Fri, 18 Dec 2026 08:53:22 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 213F710E1D9;
 Fri, 18 Dec 2026 08:53:16 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id C90AB44414;
 Fri, 18 Dec 2026 08:53:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 907FB1F000D9;
 Fri, 18 Dec 2026 08:53:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797583995;
 bh=YcWFucyQBdVWwuGs1OnCp3eyLXqdq42LbcUdWnKWlck=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=l6Qj1qNy6mxkoA/7VCDWU+wGC0TqtybEAkN3vMcR+JFXPUnOgAY3Y75OPveO6oryZ
 IBRmoL90s1G0rWcHXnM3bamuxKoT+ej+piC8ZOZMNf4Zt4ujjl01iY0ROl4VaoFF/2
 NXGDUwBSC/wd+4vQxn2eGeAuw2z4iBZdLSq+5X2jJOCugqNoilJbm1zLu/k5BJmi2T
 zxp9n942ZxklqqsKu9JHYBNweXvX86UTsQE6HeMq6i2MYZEyZS4MLUBvpgI4WA82wL
 xp50U6pIx19vQsUY0NJHr5rdP+Wfzfk3KMyZ14fiP74lvXKbboBVg51+L7ZIPGJjFG
 7+7sGdguhjlYA==
Message-ID: <sashiko-outbox-277057@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/amd/display: Don't overwrite verified link caps on
 forced connectors
To: "Justin Frodsham" <justin.frodsham@protonmail.com>
Cc: =?utf-8?b?YW1kLWdmeEBsaXN0cy5mcmVlZGVza3RvcC5vcmc=?=
 <amd-gfx@lists.freedesktop.org>, 
 =?utf-8?b?ZHJpLWRldmVsQGxpc3RzLmZyZWVkZXNrdG9wLm9yZw==?=
 <dri-devel@lists.freedesktop.org>
In-Reply-To: <pkBzET-qrRbN4kl0_fXQtywarwnvAPE4HNq-mbWF5cBJx6mMlzGJyhEiZcujLGmu1YzwcXVi6-nz17spmz1vRJSRbXniiki4nvQUX7lnxi0=@protonmail.com>
References: <pkBzET-qrRbN4kl0_fXQtywarwnvAPE4HNq-mbWF5cBJx6mMlzGJyhEiZcujLGmu1YzwcXVi6-nz17spmz1vRJSRbXniiki4nvQUX7lnxi0=@protonmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 08:53:15 +0000
X-BeenThere: amd-gfx@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Discussion list for AMD gfx <amd-gfx.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/amd-gfx>
List-Post: <mailto:amd-gfx@lists.freedesktop.org>
List-Help: <mailto:amd-gfx-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/amd-gfx>,
 <mailto:amd-gfx-request@lists.freedesktop.org?subject=subscribe>
Reply-To: sashiko-reviews@lists.linux.dev
Sender: "amd-gfx" <amd-gfx-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/amd/display: unlocked link cap race in handle_edid_mgmt()
- [Low] drm/amd/display: missing Fixes trailer for handle_edid_mgmt()
  bug fix
--

commit a6c84367f6a95370e8557996ee399e4a2f715097
Author: Justin Frodsham <justin.frodsham@protonmail.com>

> drm/amd/display: Don't overwrite verified link caps on forced connectors
>
> [Why]
> A connector forced on with drm.edid_firmware and video=3D<conn>:...e has
> handle_edid_mgmt() seed verified_link_cap with a 4 lane HBR2 placeholder
> on the first mode_valid call. This runs after the boot-time
> dc_link_detect() and replaces the link caps that detection verified.
> On a USB-C DP alt mode link limited to 2 lanes, the first modeset then
> trains at 4 lanes HBR2, fails four times with CR fail on lanes 2/3, and
> the display stays black until a re-detect (for example a KVM flip).
>
> [How]
> Seed the placeholder only when no sink has been detected, i.e.
> link->type =3D=3D dc_connection_none, which is what detection and
> amdgpu_dm_emulated_link_detect() leave for an absent sink. Headless
> forced connectors keep the placeholder, and a detected link keeps its
> verified caps. A later real detection (HPD when the sink returns)
> re-verifies the caps through verify_link_capability().
>
> Signed-off-by: Justin Frodsham <justin.frodsham@protonmail.com>

[Severity: Low]
This fixes a bug where handle_edid_mgmt() overwrites verified_link_cap on
forced connectors, originally introduced by commit 4562236b3bc0
("drm/amd/dc: Add dc display driver (v2)").  Should this include:

  Fixes: 4562236b3bc0 ("drm/amd/dc: Add dc display driver (v2)")

> diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c =
b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c
> index c0ff0e1788ffa..6ffb71f8f59d2 100644
> --- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c
> +++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c
> @@ -2242,7 +2242,8 @@ STATIC_IFN_KUNIT void handle_edid_mgmt(struct amdgp=
u_dm_connector *aconnector)
>  	 * In case of headless boot with force on for DP managed connector
>  	 * Those settings have to be !=3D 0 to get initial modeset
>  	 */
> -	if (link->connector_signal =3D=3D SIGNAL_TYPE_DISPLAY_PORT) {
> +	if (link->connector_signal =3D=3D SIGNAL_TYPE_DISPLAY_PORT &&
> +	    link->type =3D=3D dc_connection_none) {
>  		link->verified_link_cap.lane_count =3D LANE_COUNT_FOUR;
>  		link->verified_link_cap.link_rate =3D LINK_RATE_HIGH2;
>  	}

[Severity: Medium]
Can handle_edid_mgmt() race with HPD detection when reading link->type
and writing link->verified_link_cap?

amdgpu_dm_connector_mode_valid() calls handle_edid_mgmt() under
dev->mode_config.mutex and connection_mutex.  Meanwhile
handle_hpd_irq_helper() runs dc_link_detect() under aconnector->hpd_lock
and adev->dm.dc_lock without mode_config.mutex, sharing no locks:

CPU0                                 CPU1
amdgpu_dm_connector_mode_valid()
  handle_edid_mgmt()
    link->type =3D=3D dc_connection_none
                                     handle_hpd_irq_helper()
                                       dc_link_detect()
                                         link->type =3D dc_connection_single
                                         dp_verify_link_cap_with_retries()
                                           verified_link_cap =3D 2 lanes
    verified_link_cap =3D 4 lanes HBR2 <-- overwrites verified caps

This TOCTOU defeats the link->type check and leaves a 2-lane link with
4-lane HBR2 caps, so link training fails and the display stays black.
Concurrent stores to lane_count and link_rate can also tear
verified_link_cap against dp_verify_link_cap_with_retries().

Note that taking aconnector->hpd_lock directly in handle_edid_mgmt() would
invert lock order with handle_hpd_irq_helper(), which takes hpd_lock
outside dev->mode_config.mutex.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/pkBzET-qrRbN4kl0_fX=
QtywarwnvAPE4HNq-mbWF5cBJx6mMlzGJyhEiZcujLGmu1YzwcXVi6-nz17spmz1vRJSRbXniik=
i4nvQUX7lnxi0=3D@protonmail.com?part=3D1
