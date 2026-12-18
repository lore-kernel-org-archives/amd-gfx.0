Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F80B606A32D
	for <amd-gfx@archiver.kernel.org>; Fri, 18 Dec 2026 18:36:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E3q/XG9i
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 954211139D5;
	Fri, 18 Dec 2026 18:36:35 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C7DDC1139D5
 for <amd-gfx@lists.freedesktop.org>; Fri, 18 Dec 2026 18:36:29 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 4DBC460924;
 Fri, 18 Dec 2026 18:36:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E86121F000DA;
 Fri, 18 Dec 2026 18:36:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797618989;
 bh=xFd6E9Mm22xr3wwni618JlA16564jhQVdTItvgHgriA=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=E3q/XG9i0azyAAPmBeA/IBzMM/YLXR3O6DFiv1BHQNcJNCbMiHMwWZ4aqZ7MgnoxA
 YmmGo8N571vDKy9JokCl8WbujthQpOFXSCELU04ZHrI+iZ/qfby9BpJnBXDldHR5W/
 5fwAZoTYoiVGszhG0e3xJgDkiQw41j4FYFr6xMWqeLokJekLaMd1rjMSq6YVodLgcC
 rmHCKPoagru3QU+jko2O+EdLCO5HPRo2Jr6rjg3GfMDuw2MqW4GboLLdC7cAfgmuZL
 hUNIw+f8miAXHMzMQmzacmQ+curuUXzSXCEYrznaYs+lfO5/ECMns4Z2F8ump1tODR
 L8V54z5mswHGQ==
Message-ID: <sashiko-outbox-278399@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/3] drm/amdgpu: enlarge sdma v8 watchdog command
 timeout count
To: "Alex Deucher" <alexander.deucher@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261218182805.1352177-1-alexander.deucher@amd.com>
References: <20261218182805.1352177-1-alexander.deucher@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 18:36:28 +0000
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
- [Low] drm/amdgpu: dead max() expression for CMD_TIMEOUT_COUNT in
  sdma_v8_0
--

commit afe6d3a430bca9b92d814114b70fac1448319ec7
Author: Frank Min <Frank.Min@amd.com>

drm/amdgpu: enlarge sdma v8 watchdog command timeout count

This commit sets the CMD_TIMEOUT_COUNT field of
SDMA0_SDMA_WATCHDOG_CNTL in sdma_v8_0_gfx_resume_instance() to support
long-running compute workloads.

> diff --git a/drivers/gpu/drm/amd/amdgpu/sdma_v8_0.c b/drivers/gpu/drm/amd=
/amdgpu/sdma_v8_0.c
> index 58b85fbba2ca3..1beacce781c24 100644
> --- a/drivers/gpu/drm/amd/amdgpu/sdma_v8_0.c
> +++ b/drivers/gpu/drm/amd/amdgpu/sdma_v8_0.c
> @@ -583,6 +583,8 @@ static int sdma_v8_0_gfx_resume_instance(struct amdgp=
u_device *adev, int i, bool
>  	/* 100ms per unit */
>  	temp =3D REG_SET_FIELD(temp, SDMA0_SDMA_WATCHDOG_CNTL, QUEUE_HANG_COUNT,
>  			     max(adev->usec_timeout/100000, 1));
> +	temp =3D REG_SET_FIELD(temp, SDMA0_SDMA_WATCHDOG_CNTL, CMD_TIMEOUT_COUN=
T,
> +			     max(adev->usec_timeout/100000, 30));

[Severity: Low]
Can max(adev->usec_timeout/100000, 30) ever select anything other than 30?

amdgpu_device_init() initializes adev->usec_timeout to
AMDGPU_MAX_USEC_TIMEOUT (100000) and only multiplies it by 10 when
amdgpu_emu_mode =3D=3D 1.  As a result, adev->usec_timeout/100000 is always
either 1 or 10, so max() unconditionally evaluates to 30.

Unlike QUEUE_HANG_COUNT above, CMD_TIMEOUT_COUNT will not scale in
emulation mode.  If a fixed 30 is intended, drop the dead max(); if
emulation scaling is intended, note that CMD_TIMEOUT_COUNT is an 8-bit
field (max 255), so scaling 30 by 10x would overflow without clamping.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218182805.1352=
177-1-alexander.deucher@amd.com?part=3D1
