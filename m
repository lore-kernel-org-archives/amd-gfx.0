Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3033E606A31F
	for <amd-gfx@archiver.kernel.org>; Tue, 29 Dec 2026 06:26:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oNFjwcni
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A10D310E5EE;
	Tue, 29 Dec 2026 06:26:01 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E32F310E5EE;
 Tue, 29 Dec 2026 06:25:55 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 6A94161249;
 Tue, 29 Dec 2026 06:25:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0841D1F000D9;
 Tue, 29 Dec 2026 06:25:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798525554;
 bh=pv+6nnQJIIpAdLj8WtHpj/6EQzp6px/dFASGzn7wyxA=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=oNFjwcni4c3gURpinP9MnXogshRb+oZ9FsM33+jOriY4apj1f+7P5k/sJH4sDYYMl
 cCyoz0uy2sbeMwQftdE5sXf4s7dSJUJgIPVs7SyMflejdu28BduT8Dp0bAOS4+77X+
 vyyMkGGxO25Y6mRO9XowjTuy4yFHtvTC0oTR3UXQeMrS22iprzIcfyAfLSmnsnxDm6
 ZVLiF/1KuUmAIgRO5499R2DlX5F+l/isOzExgodsEvYfmL6TH+ud1k4fhGOXt/WOH1
 iMXOEdxZtTdC+AT32FiZN6we7mGIp7x5N9Dfpgy0B9sE9DmN39cduDc8RWdR+eZ0yx
 DxCuvzifPgmLQ==
Message-ID: <sashiko-outbox-291210@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/4] drm/amd/display: Remove the s3_debug file when
 unbinding
To: "Yuho Choi" <oss.patchbox@gmail.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261229061219.3917775-10-oss.patchbox@gmail.com>
References: <20261229061219.3917775-6-oss.patchbox@gmail.com>
 <20261229061219.3917775-10-oss.patchbox@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 29 Dec 2026 06:25:53 +0000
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
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/amd/display: s3_debug removed after amdgpu_dm_fini() on
  unbind
--

commit 1903c5ab9b4cf517b38d14f9eb19cbd25ba3b39a
Author: Yuho Choi <oss.patchbox@gmail.com>

drm/amd/display: Remove the s3_debug file when unbinding

This commit converts the s3_debug sysfs attribute in dm_early_init()
from device_create_file() to a device-managed attribute group via
devm_device_add_group().

> diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c b/drivers/=
gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
> index 67bbf95a8c7ab..61bd96c7e30c7 100644
> --- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
> +++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c

[ ... ]

> @@ -2925,9 +2934,8 @@ STATIC_IFN_KUNIT int dm_early_init(struct amdgpu_ip=
_block *ip_block)
>  	 * amdgpu_device_init()
>  	 */
>  #if defined(CONFIG_DEBUG_KERNEL_DC)
> -	device_create_file(
> -		adev_to_drm(adev)->dev,
> -		&dev_attr_s3_debug);
> +	if (devm_device_add_group(adev_to_drm(adev)->dev, &s3_debug_group))
> +		drm_warn(adev_to_drm(adev), "failed to create the s3_debug file\n");
>  #endif
>  	adev->dc_enabled =3D true;

[Severity: Medium]
Does devm_device_add_group() remove s3_debug too late during driver
unbind?

devm_device_add_group() attaches cleanup to the PCI device's devres
list, which only runs in device_unbind_cleanup() -> devres_release_all()
after amdgpu_pci_remove() returns.  By then, dm_hw_fini() ->
amdgpu_dm_fini() has freed and cleared adev->dm.dc and destroyed
adev->dm.dc_lock.

CPU0                                    CPU1
device_remove()
  amdgpu_pci_remove()
    ...
      dm_hw_fini()
        amdgpu_dm_fini()
          dc_destroy(&dm->dc)
          mutex_destroy(&dm->dc_lock)
                                        s3_debug_store()
                                          dm_resume(ip_block)
                                            dm->dc->caps.ips_support
                                              <-- NULL pointer dereference
  device_unbind_cleanup()
    devres_release_all()
      sysfs_remove_group()

Because s3_debug_store() does not check drm_dev_enter() or whether DM is
still active, a write arriving between amdgpu_dm_fini() and
devres_release_all() dereferences a NULL or freed dm->dc and locks the
destroyed dm->dc_lock.

Creating s3_debug_group in dm_hw_init() after amdgpu_dm_init() and
removing it at the start of dm_hw_fini() before amdgpu_dm_fini()
(similar to how i2c_devres_group is released there) would drain active
writers before DM state is torn down.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229061219.3917=
775-6-oss.patchbox@gmail.com?part=3D4
