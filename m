Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F965606A32C
	for <amd-gfx@archiver.kernel.org>; Thu, 17 Dec 2026 08:19:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DHrhlvVU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1752410E36C;
	Thu, 17 Dec 2026 08:18:56 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1D24910E36C;
 Thu, 17 Dec 2026 08:18:50 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id B681F462DA;
 Thu, 17 Dec 2026 08:18:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7CC531F01571;
 Thu, 17 Dec 2026 08:18:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797495529;
 bh=Eo+mFNJB3A2KljRSUCRXh606M2hlMXcumpqF+REkTHM=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=DHrhlvVUAl1v09pbTqUFf+4yjGlWUZHxLA1Le+P5PmiSwkx7As5LDqczc2odfAIJ3
 GVAIJARUH042leiqPRdAJC7sJVqvyLngblDYUo9U7N9iKJHK4V5ySputjOiQ3COC1/
 LugvJ08/ccrP2jSjGdHGUdlWCAwZ0p03WP5YvGAwsRK7QCp3ROzuc9KXjb1TDQXBXu
 9IuRwWLX6Ye0BDcIj0hqKif8dIG3XOx1cuEFNQxAtQJZ5aC0VB6al2n69e+Cp1awP6
 +G3Wn0Id9i+2yavAcCGCz3JuJMoP5iBHkNqPydJkVut9zwSjPdDCILryfFY39SapmA
 nIXJsnyOBUPEw==
Message-ID: <sashiko-outbox-274765@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/radeon: Unregister the DRM device on PCI remove
To: =?utf-8?b?UGF2ZWwgT25kcmHEjWth?= <pavel.ondracka@gmail.com>,
 amd-gfx@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261216164442.1778955-1-pavel.ondracka@gmail.com>
References: <20261216164442.1778955-1-pavel.ondracka@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 08:18:49 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] drm/radeon: radeon_pci_remove() unsafely tears down rdev with
  open fds/mmaps
- [High] drm/radeon: radeon_pci_remove() causes fbdev NULL deref and UAF
  on close
--

commit a60d148e623858ba56cfd88ac715a2ac008e9261
Author: Pavel Ondra=C4=8Dka <pavel.ondracka@gmail.com>

drm/radeon: Unregister the DRM device on PCI remove

This commit re-adds a radeon_pci_remove() callback to radeon_kms_pci_driver
that calls drm_dev_unregister() when the PCI device is removed.

Link: https://gitlab.freedesktop.org/mesa/mesa/-/jobs/119135816

> diff --git a/drivers/gpu/drm/radeon/radeon_drv.c b/drivers/gpu/drm/radeon=
/radeon_drv.c
> index ad5dc88fd9bbd..ae90932dd52f8 100644
> --- a/drivers/gpu/drm/radeon/radeon_drv.c
> +++ b/drivers/gpu/drm/radeon/radeon_drv.c
> @@ -1065,6 +1065,13 @@ static int radeon_pci_probe(struct pci_dev *pdev,
>  	return ret;
>  }
> =20
> +static void radeon_pci_remove(struct pci_dev *pdev)
> +{
> +	struct drm_device *dev =3D pci_get_drvdata(pdev);
> +
> +	drm_dev_unregister(dev);
> +}

[Severity: High]
Can calling drm_dev_unregister() here crash or trigger a use-after-free if
userspace holds a DRM fd or GEM mmap open across PCI unbind or hot-unplug?

Unlike drm_dev_unplug(), drm_dev_unregister() leaves dev->unplugged false,
skips unmap_mapping_range(), and runs radeon_driver_unload_kms() before
drm_minor_unregister().  radeon_driver_unload_kms() finalizes TTM in
radeon_ttm_fini() and sets dev->dev_private to NULL.

When an already-open DRM fd is closed afterwards, drm_file_free() releases
GEM/TTM BOs against the finalized TTM device (use-after-free) and then calls
radeon_driver_postclose_kms(), which dereferences NULL dev->dev_private in
mutex_lock(&rdev->gem.mutex).

Because dev->unplugged stays false, drm_ioctl() also keeps dispatching
ioctls such as radeon_info_ioctl() against NULL dev->dev_private.  Unrevoked
GEM mmaps can fault in radeon_gem_fault() into torn-down TTM state, and a
concurrent open() can hit radeon_driver_open_kms() with NULL dev_private.

[Severity: High]
Does unregistering the device while /dev/fb0 is open cause a NULL pointer
dereference and use-after-free when /dev/fb0 is closed?

drm_dev_unregister() calls unregister_framebuffer(), but an open /dev/fb0
holds a reference on fb_info and defers radeon_fbdev_fb_destroy().
drm_dev_unregister() then runs radeon_driver_unload_kms(), tearing down
mode_config and TTM and clearing dev->dev_private to NULL.

When /dev/fb0 is closed, fb_release() calls radeon_fbdev_fb_release(),
which loads NULL from fb_helper->dev->dev_private and dereferences
rdev_to_drm(rdev)->dev.  put_fb_info() then invokes radeon_fbdev_fb_destroy=
()
against the destroyed mode_config and TTM state.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216164442.1778=
955-1-pavel.ondracka@gmail.com?part=3D1
