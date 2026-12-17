Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5711606A31D
	for <amd-gfx@archiver.kernel.org>; Thu, 17 Dec 2026 13:25:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fxXtw7+h
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 67853113072;
	Thu, 17 Dec 2026 13:25:03 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CFBD3113072;
 Thu, 17 Dec 2026 13:24:56 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 8793645532;
 Thu, 17 Dec 2026 13:24:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4EB161F00936;
 Thu, 17 Dec 2026 13:24:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797513896;
 bh=eu1AFxfuVEXWjqtBDjlWUDgx/fCBPAXGNUDdPRkMYEw=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=fxXtw7+hp4IRI2gk0HtxXH05UMid45JaB1ruFr9Xl5ak3Rl07ThmxGbCFKAnnvCSy
 gcdfffXaH789xrKwddAC0ZGXRkqAtr7uvcvHEBvYFQjxxmGS65bvg3T3DCkG6eGg75
 uV0LOkW4bDLkewaQwBnZQp7l976/DNDQnUMPfX0+qcGNZPdDlzrBbRsPqX2RAoAV+R
 LJER+mRLxOs+voPaz19lARRJKLtYh+aWEG4O+uKKd53zJZ9wT7tDUu+7QhS/1ErOg6
 8eTYWYNl6shxXnDLexQp1tq3GWOEhyudaH4n1MgEkwKnaW2saUWN5USoO0MT4czXju
 7mFvwVs/cXp6Q==
Message-ID: <sashiko-outbox-275353@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/amd/display: Do not force the connector state under
 dc_lock
To: "Sasha Levin" <sashal@kernel.org>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261217130406.2741120-1-sashal@kernel.org>
References: <20261217130406.2741120-1-sashal@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 13:24:55 +0000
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/amd/display: unlocked read of timing_changed races with
  HPD handler
--

commit 8c2c2c4a9ae3ac338827faf4eb171c2453268c26
Author: Sasha Levin <sashal@kernel.org>

drm/amd/display: Do not force the connector state under dc_lock

This commit moves the forced connector disconnect and reconnect during DP
automated test handling out from under adev->dm.dc_lock in
dm_handle_hpd_rx_offload_work(), running it after writing DP_TEST_RESPONSE
and releasing dc_lock.

> diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_irq.c b/driv=
ers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_irq.c
> index 58470dd5a074b..b2919d689e385 100644
> --- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_irq.c
> +++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_irq.c
> @@ -1179,13 +1179,6 @@ STATIC_IFN_KUNIT void dm_handle_hpd_rx_offload_wor=
k(struct work_struct *work)
>  	if (offload_work->data.bytes.device_service_irq.bits.AUTOMATED_TEST) {
>  		dc_link_dp_handle_automated_test(dc_link);
> =20
> -		if (aconnector->timing_changed) {
> -			/* force connector disconnect and reconnect */
> -			force_connector_state(aconnector, DRM_FORCE_OFF);
> -			msleep(100);
> -			force_connector_state(aconnector, DRM_FORCE_UNSPECIFIED);
> -		}
> -
>  		test_response.bits.ACK =3D 1;
> =20
>  		core_link_write_dpcd(
> @@ -1221,6 +1214,14 @@ STATIC_IFN_KUNIT void dm_handle_hpd_rx_offload_wor=
k(struct work_struct *work)
>  	}
>  	mutex_unlock(&adev->dm.dc_lock);
> =20
> +	if (offload_work->data.bytes.device_service_irq.bits.AUTOMATED_TEST &&
> +	    aconnector->timing_changed) {
> +		/* force connector disconnect and reconnect */
> +		force_connector_state(aconnector, DRM_FORCE_OFF);
> +		msleep(100);
> +		force_connector_state(aconnector, DRM_FORCE_UNSPECIFIED);
> +	}

[Severity: Medium]
Can this unlocked read of aconnector->timing_changed race with
handle_hpd_irq_helper()?

CPU0 (hpd_rx_offload_wq)           CPU1 (delayed_hpd_wq)
dm_handle_hpd_rx_offload_work()
  mutex_lock(&adev->dm.dc_lock)
  dc_link_dp_handle_automated_test()
    aconnector->timing_changed =3D true
  core_link_write_dpcd(...)
  mutex_unlock(&adev->dm.dc_lock)
                                   handle_hpd_irq_helper()
                                     mutex_lock(&aconnector->hpd_lock)
                                     aconnector->timing_changed =3D false
                                     ...
  if (aconnector->timing_changed)  <-- data race

dm_helpers_dp_handle_test_pattern_request() sets timing_changed under
dc_lock, while handle_hpd_irq_helper() clears it under hpd_lock before
running link detection.  Moving the read past core_link_write_dpcd() and
mutex_unlock(&adev->dm.dc_lock) leaves it completely unlocked.

If a long-pulse HPD arrives in that window, handle_hpd_irq_helper() can
clear timing_changed and redetect the sink while
dm_handle_hpd_rx_offload_work() either misses the forced reconnect or
toggles the connector state after the sink has already changed.

Capturing timing_changed into a local bool before dropping dc_lock would
at least avoid the unlocked read after dc_lock is released.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217130406.2741=
120-1-sashal@kernel.org?part=3D1
