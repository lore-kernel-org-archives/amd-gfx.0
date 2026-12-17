Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B477E606A31D
	for <amd-gfx@archiver.kernel.org>; Thu, 17 Dec 2026 06:01:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=muuGBojn
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8568E1122C8;
	Thu, 17 Dec 2026 06:01:19 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0378A10E679;
 Thu, 17 Dec 2026 06:01:13 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 2138661B71;
 Thu, 17 Dec 2026 06:01:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B00F41F00936;
 Thu, 17 Dec 2026 06:01:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797487271;
 bh=kCE/BVDThQxkl0exSt16ztWYHa/oePoWzQ3xX6gwc+s=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=muuGBojn/0zlskKli45wgpjqX0v3Ygi3REi5lOwe1Kks6sQ+q3zsU47ioj2Ck3/kL
 Sr2NMeNCoTbXaOZueBs0g3zbx/upQO4IxMdixpw4SMtHfFl4vadQpTTE/PGSYZuyY7
 tf50bf3AvB+/ryfE3dgt/RJNqr1xlf/UY1ptPJ8LG0oR8nt0nQdVG6XxtjcRqrKeuL
 kQ+lcUkNQ2BvZTA5aiJtl80yuop58fZKY3+sGA6ZojaVhEx8v8YKDNGXN2Kg9NCCj8
 zSvudIAuJBBgFJhEP2X/Cl53EmCpD/GSPcdDEYtha4iVjzgeO4ZRnh3yxhg2dYSPVl
 R+52m9RnfdLdQ==
Message-ID: <sashiko-outbox-274584@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 03/14] drm/i915: report the device type
To: "Mario Limonciello" <superm1@kernel.org>,
 "Maarten Lankhorst" <maarten.lankhorst@linux.intel.com>, "Maxime
 Ripard" <mripard@kernel.org>, "Thomas Zimmermann" <tzimmermann@suse.de>, "David
 Airlie" <airlied@gmail.com>, "Simona Vetter" <simona@ffwll.ch>, "Alex
 Deucher" <alexander.deucher@amd.com>,
 =?utf-8?b?Q2hyaXN0aWFuIEvDtm5pZw==?= <christian.koenig@amd.com>, "Jani
 Nikula" <jani.nikula@linux.intel.com>,
 "Joonas Lahtinen" <joonas.lahtinen@linux.intel.com>, "Rodrigo
 Vivi" <rodrigo.vivi@intel.com>, "Tvrtko Ursulin" <tursulin@ursulin.net>,
 "Matthew Brost" <matthew.brost@intel.com>,
 =?utf-8?b?VGhvbWFzIEhlbGxzdHLDtm0=?= <thomas.hellstrom@linux.intel.com>,
 "Lyude Paul" <lyude@redhat.com>, "Danilo Krummrich" <dakr@kernel.org>,
 "Zack Rusin" <zack.rusin@broadcom.com>, "Broadcom
 internal kernel review list" <bcm-kernel-feedback-list@broadcom.com>, "David
 Airlie" <airlied@redhat.com>, "Gerd Hoffmann" <kraxel@redhat.com>, "Dmitry
 Osipenko" <dmitry.osipenko@collabora.com>,
 "Gurchetan Singh" <gurchetansingh@chromium.org>, "Chia-I
 Wu" <olvaffe@gmail.com>, "Louis Chauvet" <louis.chauvet@bootlin.com>, "Haneen
 Mohammed" <hamohammed.sa@gmail.com>, "Melissa Wen" <melissa.srw@gmail.com>,
 "Oarora Etimis" <oaroraetimis@gmail.com>, "Min Ma" <mamin506@gmail.com>,
 "Lizhi Hou" <lizhi.hou@amd.com>, "Oded
 Gabbay" <ogabbay@kernel.org>, "Miguel Ojeda" <ojeda@kernel.org>, "Boqun
 Feng" <boqun@kernel.org>, "Gary Guo" <gary@garyguo.net>, =?utf-8?b?Qmo=?=
 =?utf-8?b?w7ZybiBSb3kgQmFyb24=?= <bjorn3_gh@protonmail.com>,
 "Benno Lossin" <lossin@kernel.org>, "Andreas
 Hindborg" <a.hindborg@kernel.org>, "Alice Ryhl" <aliceryhl@google.com>, "Trevor
 Gross" <tmgross@umich.edu>, "Daniel Almeida" <daniel.almeida@collabora.com>,
 "Tamir
 Duberstein" <tamird@kernel.org>, "Alexandre Courbot" <acourbot@nvidia.com>,
 =?utf-8?b?T251ciDDlnprYW4=?= <work@onurozkan.dev>
Cc: "Lijo Lazar" <lijo.lazar@amd.com>, "Ian Forbes" <ian.forbes@broadcom.com>,
 dri-devel@lists.freedesktop.org, amd-gfx@lists.freedesktop.org,
 intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
 virtualization@lists.linux.dev, nova-gpu@lists.linux.dev, "Michael
 S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261216-amd-staging-drm-next-v3-3-d86f404866f2@kernel.org>
References: <20261216-amd-staging-drm-next-v3-0-d86f404866f2@kernel.org>
 <20261216-amd-staging-drm-next-v3-3-d86f404866f2@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 06:01:09 +0000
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/i915: i915_driver_register() ignores intel_vgpu_active()
  for dev_type
--

commit e23db97cdf5985fc9c45fd2a3bbf271f5fd86d1a
Author: Mario Limonciello <superm1@kernel.org>

drm/i915: report the device type

This commit sets the DRM device type in i915_driver_register() using
IS_DGFX() so that the dev_type sysfs attribute reports discrete or
integrated.

> diff --git a/drivers/gpu/drm/i915/i915_driver.c b/drivers/gpu/drm/i915/i9=
15_driver.c
> index aeb7b24c81c8b..1fffa04b3d3f0 100644
> --- a/drivers/gpu/drm/i915/i915_driver.c
> +++ b/drivers/gpu/drm/i915/i915_driver.c
> @@ -613,6 +613,9 @@ static int i915_driver_register(struct drm_i915_priva=
te *dev_priv)
> =20
>  	intel_vgpu_register(dev_priv);
> =20
> +	drm_dev_set_type(&dev_priv->drm, IS_DGFX(dev_priv) ?
> +			 DRM_DEV_TYPE_DISCRETE : DRM_DEV_TYPE_INTEGRATED);

[Severity: Medium]
Should this check intel_vgpu_active(dev_priv) and report
DRM_DEV_TYPE_VIRTUAL for Intel GVT-g guest vGPUs?

intel_vgpu_detect() already runs during i915_driver_probe(), and GVT-g
presents the PCI ID of the underlying integrated GPU so IS_DGFX() is
false.  Without checking intel_vgpu_active(), the dev_type sysfs
attribute reports integrated instead of virtual inside a GVT-g guest VM.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-amd-stagin=
g-drm-next-v3-0-d86f404866f2@kernel.org?part=3D3
