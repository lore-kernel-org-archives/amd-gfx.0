Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CB2E606A31F
	for <amd-gfx@archiver.kernel.org>; Fri, 25 Dec 2026 09:47:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hR8aTjEa
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0915410F3AB;
	Fri, 25 Dec 2026 09:47:22 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 90C0910E4BE;
 Fri, 25 Dec 2026 09:47:15 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 907E2609E0;
 Fri, 25 Dec 2026 09:47:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2D1171F000D9;
 Fri, 25 Dec 2026 09:47:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798192034;
 bh=5+40kV6Q11v17slS0xhm6soJyKIKpjnFbID4bLxrdIg=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=hR8aTjEaPxmWO6cxUpkhaqXVOIythGbJ67Q0mxYij2FTzgbA2g0HnqdwDW6QIVpHG
 gLuArrI2E01MgqK2uW91cUst4PlpErWTd/DmDSgsQUAQK80uk22hZtyV5CHWXNLCe+
 F1uoehj4Jb31BxN9E80GfIo4oDc7lJqkPDIrN8ifwIEFE9265cC0W+Z7U9xiB8mABa
 e1eOiI9Qetl4g0/4CKptkwd7UUTE+Om96xfKXwjzeUTWFaOJRnz0tfdVCcDfDgSkJR
 PtR9Y0bTf/Myk7VR3fRVnbSG1LsXVJojBQGpevLnifveAV5VAIXAMIY6/hYY/VHD5O
 sZgtRah+kzvSw==
Message-ID: <sashiko-outbox-288129@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/amd/display: Avoid lock inversion in HPD RX offload
 work
To: "Ginger Li" <ginger.jzllee@gmail.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261225081747.36195-1-ginger.jzllee@gmail.com>
References: <20261225081747.36195-1-ginger.jzllee@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 25 Dec 2026 09:47:13 +0000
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] drm/amd/display: GPU reset deadlock in
  dm_handle_hpd_rx_offload_work()
- [Low] drm/amd/display: Fixes trailer cites code-move commit instead of
  028c4ccfb812
--

commit 868f3b0d2c53e12bebde141242c3818e211c0737
Author: Ginger Li <ginger.jzllee@gmail.com>

> drm/amd/display: Avoid lock inversion in HPD RX offload work
>
> dm_handle_hpd_rx_offload_work() holds dc_lock while
> force_connector_state() takes hpd_lock. The HPD handler
> handle_hpd_irq_helper() takes hpd_lock first and dc_lock second,
> possibily creating an ABBA deadlock when an automated test request
> changes connector timing and a hotplug event arrives concurrently.
>
> Drop dc_lock before forcing the connector off and reacquire it afterward.
> This also avoids holding dc_lock across msleep(100).
>
> This potential bug was found by an experimental static analyzer
> for concurrency bugs.
>
> Fixes: 0618dec49415 ("drm/amd/display: Move HPD and IRQ handler code to a=
mdgpu_dm_irq")
> Signed-off-by: Ginger Li <ginger.jzllee@gmail.com>

[Severity: Low]
Commit 0618dec49415 ("drm/amd/display: Move HPD and IRQ handler code to
amdgpu_dm_irq") only moved code from amdgpu_dm.c with no functional
change, which keeps older stable trees from tracking this fix.  Should
this instead cite the commit that added force_connector_state():

  Fixes: 028c4ccfb812 ("drm/amd/display: force connector state when bpc cha=
nges during compliance")

> diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_irq.c b/driv=
ers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_irq.c
> index 58470dd5a074b..5c3b89bc77952 100644
> --- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_irq.c
> +++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_irq.c
> @@ -1180,10 +1180,15 @@ STATIC_IFN_KUNIT void dm_handle_hpd_rx_offload_wo=
rk(struct work_struct *work)
>  		dc_link_dp_handle_automated_test(dc_link);
> =20
>  		if (aconnector->timing_changed) {
> -			/* force connector disconnect and reconnect */
> +			/*
> +			 * force connector disconnect and reconnect; drop dc_lock as
> +			 * the HPD handlers take hpd_lock before dc_lock
> +			 */
> +			mutex_unlock(&adev->dm.dc_lock);
>  			force_connector_state(aconnector, DRM_FORCE_OFF);
>  			msleep(100);
>  			force_connector_state(aconnector, DRM_FORCE_UNSPECIFIED);
> +			mutex_lock(&adev->dm.dc_lock);
>  		}
> =20
>  		test_response.bits.ACK =3D 1;

[Severity: High]
Can dropping and reacquiring adev->dm.dc_lock here deadlock with a GPU
reset?

During GPU reset, dm_suspend() holds dm->dc_lock across
amdgpu_dm_hpd_rx_irq_work_suspend() until dm_resume().  If a reset
starts during the 100 ms unlocked window, dm_suspend() waits in
flush_workqueue() while the worker waits on dc_lock, hanging recovery:

CPU0 (reset)                      CPU1 (kworker)
                                  dm_handle_hpd_rx_offload_work()
                                    mutex_unlock(&adev->dm.dc_lock)
                                    msleep(100)
dm_suspend()
  mutex_lock(&dm->dc_lock)
  amdgpu_dm_hpd_rx_irq_work_suspend()
    flush_workqueue(...)
                                    mutex_lock(&adev->dm.dc_lock)
                                      <-- blocks forever

Because amdgpu_in_reset(adev) is not rechecked after the sleep, a reset
that begins before dm_suspend() takes dc_lock can also let
core_link_write_dpcd() access AUX hardware while the GPU is in reset.

Merely rechecking amdgpu_in_reset(adev) before reacquiring dc_lock still
races unless dm_suspend()'s reset path drops dc_lock across
amdgpu_dm_hpd_rx_irq_work_suspend(), matching the S3 suspend path.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225081747.3619=
5-1-ginger.jzllee@gmail.com?part=3D1
