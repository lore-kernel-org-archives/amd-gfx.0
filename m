Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94076606A31A
	for <amd-gfx@archiver.kernel.org>; Thu, 10 Dec 2026 19:43:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qm57rfXN
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 34F0D112DFE;
	Thu, 10 Dec 2026 19:43:36 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EBE5110E542;
 Thu, 10 Dec 2026 19:43:29 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id BC92645F14;
 Thu, 10 Dec 2026 19:43:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6691A1F00A07;
 Thu, 10 Dec 2026 19:43:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796931809;
 bh=DXuWdGVeo05R+VXJqO3WSHwBPlpuXOzOcFicbft1hJ0=;
 h=Date:Subject:Cc:To:From:References:In-Reply-To;
 b=Qm57rfXNcdRQWfNgKA6ppxFjoD5ctVU8oh39jn7zeSU3kgBDtMYlKU7M22425WHSS
 xRWWyanNX1uryM5IbeEtnjSYzUezaxBbkQklzyMu8eeWZL9SYIELDqvmpF6Q0XaXI4
 nD7UOvJziYtFi04dyk+mgV6Rs9oHyd4NkCYiSAeVCAAnqT4zh0mi7nuLebhhyR6y+T
 7emsrmZRGe3ro3PAFoJDt/rv7USI8aetUtGqpxxl2wGEdFnkPnwEoQeMem9cJVUcHy
 GUTWNb1JDmGVrIk5xsE37RtKCSurn5QgbMwFglD9Rc00/RXad7NL2n9vu6LGq8Bqok
 tjSTl71GlTniA==
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Thu, 10 Dec 2026 20:43:23 +0100
Message-Id: <DNHB5UJTJ6ET.2XU8NEY2GKLWK@kernel.org>
Subject: Re: [PATCH v3 1/7] drm/sysfs: add a dev_type attribute
Cc: "Maarten Lankhorst" <maarten.lankhorst@linux.intel.com>, "Maxime Ripard"
 <mripard@kernel.org>, "Thomas Zimmermann" <tzimmermann@suse.de>, "David
 Airlie" <airlied@gmail.com>, "Simona Vetter" <simona@ffwll.ch>, "Alex
 Deucher" <alexander.deucher@amd.com>, =?utf-8?q?Christian_K=C3=B6nig?=
 <christian.koenig@amd.com>, "Jani Nikula" <jani.nikula@linux.intel.com>,
 "Joonas Lahtinen" <joonas.lahtinen@linux.intel.com>, "Rodrigo Vivi"
 <rodrigo.vivi@intel.com>, "Tvrtko Ursulin" <tursulin@ursulin.net>, "Matthew
 Brost" <matthew.brost@intel.com>, =?utf-8?q?Thomas_Hellstr=C3=B6m?=
 <thomas.hellstrom@linux.intel.com>, "Lyude Paul" <lyude@redhat.com>, "Min
 Ma" <mamin506@gmail.com>, "Lizhi Hou" <lizhi.hou@amd.com>, "Oded Gabbay"
 <ogabbay@kernel.org>, <amd-gfx@lists.freedesktop.org>,
 <linux-kernel@vger.kernel.org>, <dri-devel@lists.freedesktop.org>,
 <intel-gfx@lists.freedesktop.org>, <intel-xe@lists.freedesktop.org>,
 <nouveau@lists.freedesktop.org>
To: "Mario Limonciello" <mario.limonciello@amd.com>
From: "Danilo Krummrich" <dakr@kernel.org>
References: <20261210-amd-staging-drm-next-v3-0-455f9141ea0b@amd.com>
 <20261210-amd-staging-drm-next-v3-1-455f9141ea0b@amd.com>
In-Reply-To: <20261210-amd-staging-drm-next-v3-1-455f9141ea0b@amd.com>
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu Dec 10, 2026 at 8:35 PM CET, Mario Limonciello wrote:
> Userspace has no generic way to tell whether a DRM device is a
> discrete or an integrated one.  A sysfs file can be read directly by
> scripts and udev rules, while an IOCTL needs a program to open the
> device and issue it.
>
> Add a dev_type enum to struct drm_device that drivers set with
> drm_dev_set_dev_type() before registering the device.  Expose it as a
> read-only dev_type file on the card, render and accel nodes.  It reads
> "integrated" or "discrete".
>
> The file is only present when a driver sets the type, so a driver that
> has not been converted does not report a wrong answer.
>
> Signed-off-by: Mario Limonciello <mario.limonciello@amd.com>
> Acked-by: Christian K=C3=B6nig <christian.koenig@amd.com>

One nit below, but either way:

Reviewed-by: Danilo Krummrich <dakr@kernel.org>

> +/**
> + * drm_dev_set_dev_type - set whether the device is discrete or integrat=
ed
> + * @dev: DRM device
> + * @type: the device type
> + *
> + * Reports @type to userspace in the "dev_type" sysfs attribute. Call th=
is
> + * before drm_dev_register().

I'd probably be even more explicit about this any say "must be called befor=
e
drm_dev_register()".

> + */
> +static inline void drm_dev_set_dev_type(struct drm_device *dev,
> +					enum drm_dev_type type)
> +{
> +	dev->dev_type =3D type;
> +}
