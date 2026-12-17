Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AA59606A32F
	for <amd-gfx@archiver.kernel.org>; Thu, 17 Dec 2026 09:58:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a846PMOH
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 389AF10EB1F;
	Thu, 17 Dec 2026 09:58:07 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1BF9B112ED2;
 Thu, 17 Dec 2026 09:58:01 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id C8BAE45C8F;
 Thu, 17 Dec 2026 09:58:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4E0951F01566;
 Thu, 17 Dec 2026 09:58:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797501480;
 bh=8m1O2Q06Nh2zhWFzao9D3JpM2KhvIUvc0bxX1f2OVz0=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=a846PMOHW6iOg6Sd2HNOgI0nAAOIEiPF4t7EeGIOOjZDhtblr+dsXawW1ou/lDDgQ
 a+/MPYtef84Puv5UhTExz+L87yUK/CTIObUQLt94ioCoAFsTb2AvMLOhMVAo4aQePq
 Hn6DIplMYdV+Sb3+Y+LRMp0XnYeltp29jQsKTZ2tqE3urBsiplKfjBBd5RbBCSXJS8
 J6OMWMjncmKEjvih4x48XHqWxTOtYW8Y1pUYHluWCuUpLkx5GUlQdiGhWe6lgXw5NZ
 2xAeXUQIE7HT/RqHM0lDL9AvVayeLjU7IckBf4VBQMgEBhaR6Ts1jm7EPGChbFwC0k
 sxz5BOjpjwBDw==
Message-ID: <sashiko-outbox-274946@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 2/2] drm/ci: uprev mesa
To: "Vignesh Raman" <vignesh.raman@collabora.com>,
 dri-devel@lists.freedesktop.org
Cc: linux-amlogic@lists.infradead.org, amd-gfx@lists.freedesktop.org,
 intel-gfx@lists.freedesktop.org, virtualization@lists.linux.dev,
 neil.armstrong@linaro.org, "Michael
 S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261217094916.3260449-3-vignesh.raman@collabora.com>
References: <20261217094916.3260449-1-vignesh.raman@collabora.com>
 <20261217094916.3260449-3-vignesh.raman@collabora.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 09:57:59 +0000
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
- [Low] drm/ci: drm_virtgpu tests listed in vkms-none-fails.txt instead
  of skipped
--

commit f8129d17e5f4ca2efab6c4ce6d023b8f295ffeb8
Author: Vignesh Raman <vignesh.raman@collabora.com>

drm/ci: uprev mesa

This commit updates the Mesa CI revision and container tags, adjusts
disabled CI jobs, and refreshes the DRM CI expectation files.

[ ... ]

> diff --git a/drivers/gpu/drm/ci/xfails/vkms-none-fails.txt b/drivers/gpu/=
drm/ci/xfails/vkms-none-fails.txt
> index 029bd4956e859..a5ed963da2812 100644
> --- a/drivers/gpu/drm/ci/xfails/vkms-none-fails.txt
> +++ b/drivers/gpu/drm/ci/xfails/vkms-none-fails.txt
> @@ -1,3 +1,7 @@
> +drm_virtgpu@drm-virtgpu-3d-transfer-from-host,Fail
> +drm_virtgpu@drm-virtgpu-context-init,Fail
> +drm_virtgpu@drm-virtgpu-execbuffer,Fail
> +drm_virtgpu@drm-virtgpu-get-caps,Fail
>  kms_cursor_crc@cursor-rapid-movement-256x85,Fail
>  kms_cursor_crc@cursor-rapid-movement-32x10,Fail
>  kms_cursor_crc@cursor-rapid-movement-64x64,Fail

[Severity: Low]
Should these drm_virtgpu tests be skipped via ^drm_virtgpu.* in
vkms-none-skips.txt instead of tracked as expected failures here?

vkms-none-skips.txt already skips other driver-specific IGT suites for the
vkms:none job.  Listing drm_virtgpu in vkms-none-fails.txt keeps running
virtio_gpu tests on vkms and will cause vkms:none to fail if crosvm or IGT
behavior changes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217094916.3260=
449-1-vignesh.raman@collabora.com?part=3D2
