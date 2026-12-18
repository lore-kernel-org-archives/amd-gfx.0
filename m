Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A6D2606A32D
	for <amd-gfx@archiver.kernel.org>; Fri, 18 Dec 2026 09:20:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l0Pp0AcJ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B325311351F;
	Fri, 18 Dec 2026 09:20:12 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A402411351F
 for <amd-gfx@lists.freedesktop.org>; Fri, 18 Dec 2026 09:20:06 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 6E77C40920;
 Fri, 18 Dec 2026 09:20:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3E1331F000DA;
 Fri, 18 Dec 2026 09:20:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797585606;
 bh=ooLT/WIwK3eK/AJmjLbBBR+NeBMCAy81wehm+FNsSdc=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=l0Pp0AcJcmcuIAAusNem9i1FhZybzOts+bgKfMLH3jN/PYnKIvQJbdN8M9QQe/Lnd
 fdYFwheJH03fbhdBnlM/qpkdOTg5aJ9AKdu6dc5uIpjuwY1SD7WOeEFqI8U0qVVtTY
 7Pv44s2bvG7FFV7LRfKHWa7EY7UItdUmYOMjI291+l4iB8+3tU6Wh1fMMgUVd56iY0
 bLlrDtUJMGQDz6JEzUVmueOqdrqmubTi0rJVR2EbZMjHLkko0Zsj0d600eNvXvFHwz
 hbmXOImBqtKm3ZOA3JIbzo9as6mR4erLJCV/FDOmKTNBo5al+PNA/b0GWrQL5FVwDb
 n0vb31gJqvyaQ==
Message-ID: <sashiko-outbox-277145@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] drm/amdgpu/gfx11: increase RLC_PG_DELAY_3 on GC
 11.5/11.7
To: "Gregory Pappas" <gregorypappas@thundermail.com>,
 amd-gfx@lists.freedesktop.org
In-Reply-To: <20261217215411.84438-1-gregorypappas@thundermail.com>
References: <20261217215411.84438-1-gregorypappas@thundermail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 09:20:05 +0000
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/amdgpu: unreachable GC 11.7.2 case in
  gfx_v11_cntl_power_gating()
--

commit 2e60eb2edeb376826981e2001e413eeb8530a7b9
Author: Gregory Pappas <gregorypappas@thundermail.com>

drm/amdgpu/gfx11: increase RLC_PG_DELAY_3 on GC 11.5/11.7

This commit updates RLC_PG_DELAY_3 programming in
gfx_v11_cntl_power_gating() to use 0xffffffff for GC 11.5.0-11.5.3 and
11.5.6, and 0x1c20 for GC 11.5.4 and GC 11.7.0-11.7.2.

> diff --git a/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c b/drivers/gpu/drm/amd=
/amdgpu/gfx_v11_0.c
> index 8a63c68e445ae..72c26095e29a7 100644
> --- a/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c
> +++ b/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c

[ ... ]

> @@ -5708,15 +5710,20 @@ static void gfx_v11_cntl_power_gating(struct amdg=
pu_device *adev, bool enable)
>  		switch (amdgpu_ip_version(adev, GC_HWIP, 0)) {
>  		case IP_VERSION(11, 0, 1):
>  		case IP_VERSION(11, 0, 4):
> +			WREG32_SOC15(GC, 0, regRLC_PG_DELAY_3, RLC_PG_DELAY_3_DEFAULT_GC_11_0=
_1);
> +			break;
>  		case IP_VERSION(11, 5, 0):
>  		case IP_VERSION(11, 5, 1):
>  		case IP_VERSION(11, 5, 2):
>  		case IP_VERSION(11, 5, 3):
> -	        case IP_VERSION(11, 5, 4):
>  		case IP_VERSION(11, 5, 6):
> +			WREG32_SOC15(GC, 0, regRLC_PG_DELAY_3, RLC_PG_DELAY_3_DEFAULT_GC_11_5=
_0);
> +			break;
> +		case IP_VERSION(11, 5, 4):
>  		case IP_VERSION(11, 7, 0):
>  		case IP_VERSION(11, 7, 1):
> -			WREG32_SOC15(GC, 0, regRLC_PG_DELAY_3, RLC_PG_DELAY_3_DEFAULT_GC_11_0=
_1);
> +		case IP_VERSION(11, 7, 2):
> +			WREG32_SOC15(GC, 0, regRLC_PG_DELAY_3, RLC_PG_DELAY_3_DEFAULT_GC_11_5=
_4);
>  			break;

[Severity: Low]
Can the IP_VERSION(11, 7, 2) case ever be reached?

This is the only occurrence of IP_VERSION(11, 7, 2) in drivers/gpu/drm/amd/.
gfx_v11_0_set_powergating_state() stops at IP_VERSION(11, 7, 1), and
amdgpu_discovery_set_common_ip_blocks() does not recognize GC 11.7.2.

As a result, this branch is dead code and the commit message inaccurately
claims GC 11.7.2 is configured.  Should IP_VERSION(11, 7, 2) be dropped
here and from the commit message until GC 11.7.2 support is added?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217215411.8443=
8-1-gregorypappas@thundermail.com?part=3D1
