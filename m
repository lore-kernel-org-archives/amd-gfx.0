Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8317606A31D
	for <amd-gfx@archiver.kernel.org>; Tue,  8 Dec 2026 05:51:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XR6DlpHG
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8BA7D10E104;
	Tue,  8 Dec 2026 05:51:34 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5734A10E104
 for <amd-gfx@lists.freedesktop.org>; Tue,  8 Dec 2026 05:51:28 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 10D3641563;
 Tue,  8 Dec 2026 05:51:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D67BA1F0092B;
 Tue,  8 Dec 2026 05:51:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796709087;
 bh=3k6DDfll4CadWCeZOMPghXCKywawZuOjQOJY837IBv0=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=XR6DlpHG8BSp2vG9w7Z81nnVoxAxKhIQsNFxsc7ts8A/GvKBQKpFKMNkWLaRaOdrV
 OBkUQTr4LYHe5z9/gSywfabkfhiV5sSDGgLWXv2OwFAPoyZyEpWkJI1K3AsEw9Rdxm
 PUy5ILByr4pjGwh/jqot+RFQYTOTc7v6O7VdtaIu0yKevqaQqo/ToAogsbPf9Ge9Lr
 mcQMl0v3L6IqDZxMkScRDY5cEUBtif/+qepZrR5qWoiMCj8BktAQiyGTrm1yYEC3qv
 YNNDMQD/1vLnYT6NWrREbRO4/GyYh3OPife1NpT0kPC+AY+W9VdLyffek3Yfd1eYyK
 7UzqZAEdNB+ZA==
Message-ID: <sashiko-outbox-255830@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] drm/amdgpu: add KUnit test for atomfirmware ECC
 queries without VBIOS
To: =?utf-8?b?VmFsbGVtLCBQcmFuZWV0aA==?= <Praneeth.Vallem@amd.com>,
 =?utf-8?b?YW1kLWdmeEBsaXN0cy5mcmVlZGVza3RvcC5vcmc=?=
 <amd-gfx@lists.freedesktop.org>
In-Reply-To: <7986ece7b72324479c48fe11c8f5b44664dfdfd4.1796707799.git.praneeth.vallem@amd.com>
References: <d36ca8165b74713094655d790571baaa9b64159f.1796707799.git.praneeth.vallem@amd.com>
 <7986ece7b72324479c48fe11c8f5b44664dfdfd4.1796707799.git.praneeth.vallem@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 05:51:27 +0000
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
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/amdgpu: bool DRM_AMDGPU_KUNIT_TEST embeds KUnit tests
  into amdgpu.ko
- [Low] drm/amdgpu: unrelated HSA_AMD and NET entries in .kunitconfig
  break 32-bit
--

commit b8bc05b9ec4bfda062cd01c6c26be3634fc0d544
Author: Praneeth Vallem <praneeth.vallem@amd.com>

drm/amdgpu: add KUnit test for atomfirmware ECC queries without VBIOS

This commit adds a KUnit test suite verifying that
amdgpu_atomfirmware_mem_ecc_supported() and
amdgpu_atomfirmware_sram_ecc_supported() handle a missing VBIOS atom
context without dereferencing it, along with a DRM_AMDGPU_KUNIT_TEST
Kconfig option and a .kunitconfig file.

> diff --git a/drivers/gpu/drm/amd/amdgpu/Kconfig b/drivers/gpu/drm/amd/amd=
gpu/Kconfig
> index 50305630f5335..6d6c0a19e079a 100644
> --- a/drivers/gpu/drm/amd/amdgpu/Kconfig
> +++ b/drivers/gpu/drm/amd/amdgpu/Kconfig
> @@ -117,6 +117,19 @@ config GCOV_PROFILE_AMDGPU
> =20
>  	  If unsure, say N.
> =20
> +config DRM_AMDGPU_KUNIT_TEST
> +	bool "KUnit tests for amdgpu" if !KUNIT_ALL_TESTS
> +	depends on DRM_AMDGPU && (KUNIT=3Dy || KUNIT=3DDRM_AMDGPU)
> +	default KUNIT_ALL_TESTS

[ ... ]

> diff --git a/drivers/gpu/drm/amd/amdgpu/Makefile b/drivers/gpu/drm/amd/am=
dgpu/Makefile
> index 6a5ce2b893787..4421e34ccab30 100644
> --- a/drivers/gpu/drm/amd/amdgpu/Makefile
> +++ b/drivers/gpu/drm/amd/amdgpu/Makefile
> @@ -85,6 +85,8 @@ amdgpu-$(CONFIG_DRM_AMDGPU_CIK)+=3D cik.o cik_ih.o \
>  amdgpu-$(CONFIG_DRM_AMDGPU_SI)+=3D si.o gmc_v6_0.o gfx_v6_0.o si_ih.o si=
_dma.o \
>  	uvd_v3_1.o vce_v1_0.o
> =20
> +amdgpu-$(CONFIG_DRM_AMDGPU_KUNIT_TEST) +=3D tests/amdgpu_atomfirmware_te=
st.o

[Severity: Medium]
Can this embed the KUnit test into amdgpu.ko on modular builds?

When CONFIG_DRM_AMDGPU=3Dm, CONFIG_KUNIT=3Dm, and CONFIG_KUNIT_ALL_TESTS=3Dm
(such as in make allmodconfig), Kconfig promotes the bool symbol
DRM_AMDGPU_KUNIT_TEST from m to y and links the test object directly
into amdgpu.ko.

That gives amdgpu.ko a runtime dependency on kunit.ko, and every normal
modprobe amdgpu runs the suite via kunit_module_notify() and taints the
kernel with TAINT_TEST.  Should DRM_AMDGPU_KUNIT_TEST be a tristate
building a separate test module, or depend on KUNIT=3Dy && DRM_AMDGPU=3Dy?

[ ... ]

> diff --git a/drivers/gpu/drm/amd/amdgpu/tests/.kunitconfig b/drivers/gpu/=
drm/amd/amdgpu/tests/.kunitconfig
> new file mode 100644
> index 0000000000000..5d728c8978e72
> --- /dev/null
> +++ b/drivers/gpu/drm/amd/amdgpu/tests/.kunitconfig
> @@ -0,0 +1,8 @@
> +CONFIG_KUNIT=3Dy
> +CONFIG_PCI=3Dy
> +CONFIG_DRM=3Dy
> +CONFIG_DRM_AMDGPU=3Dy
> +CONFIG_DRM_AMDGPU_KUNIT_TEST=3Dy
> +CONFIG_HSA_AMD=3Dy
> +CONFIG_NET=3Dy
> +CONFIG_INET=3Dy

[Severity: Low]
Are CONFIG_HSA_AMD, CONFIG_NET, and CONFIG_INET needed in this
.kunitconfig?

CONFIG_HSA_AMD is restricted to 64-bit architectures, so kunit.py fails
config validation on 32-bit targets such as --arch=3Di386 even though
DRM_AMDGPU and this test support them.  On 64-bit runs, these three
options also pull in amdkfd and the networking stack unnecessarily.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/d36ca8165b747130946=
55d790571baaa9b64159f.1796707799.git.praneeth.vallem@amd.com?part=3D2
