Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B82A2606A6A5
	for <amd-gfx@archiver.kernel.org>; Tue, 22 Dec 2026 18:03:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C51NCFKg
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5A41210EFE8;
	Tue, 22 Dec 2026 18:03:38 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 18A2810EFDC;
 Tue, 22 Dec 2026 18:03:32 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 953C443688;
 Tue, 22 Dec 2026 18:03:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5B48E1F000E4;
 Tue, 22 Dec 2026 18:03:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797962611;
 bh=TLmNNf2Jt0Al0mXQuR+gDjkbe7eAg66L/oxcLrNTeVQ=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=C51NCFKgpu5mkNu0jGoq/XpPntCjsnARjAz0mYo219NFqrKWyJNNWcsIwWW4pbrOV
 d13sVHAjSC9SC/dDb9WzBk19dGQNJI+Azpw1GeWKKiEYBCel2JblpdORcKKQo2vLpZ
 UoPySVrE9SBygMCGxxaDYyIhNrCBT351x6izU4v1e0gyMr7v87vW1qn6uM/AffKvt1
 ewWfXvGTuPTpxvI7Va0OxL/x8KHUUIC2ZipO08RSoDE1rPUa/5Eshsik8eRCsOsNHS
 OiwQy3ctE5xvLg4Ygwzx9/1vx2iLwtH6b6biiFyZCult1gh16cIP6iBbLf3oVyQw+s
 Ac1gSscCIcWtg==
Message-ID: <sashiko-outbox-284761@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/4] drm/amd/display: Test plane, EDID and FRL bandwidth
 error paths
To: "Murali Krishna" <muralikrishna2444b@gmail.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261222175049.1212607-5-muralikrishna2444b@gmail.com>
References: <20261222175049.1212607-1-muralikrishna2444b@gmail.com>
 <20261222175049.1212607-5-muralikrishna2444b@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 18:03:30 +0000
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/amd/display: NULL colorop kunit ops race and missing restore
  guard
--

commit 5164f746e100a4ddc718d22e6380b6938fb91946
Author: Murali Krishna <muralikrishna2444b@gmail.com>

drm/amd/display: Test plane, EDID and FRL bandwidth error paths

This commit adds KUnit tests for the EDID size check in
dm_helpers_read_local_edid(), plane cleanup on color pipeline failure in
amdgpu_dm_plane_init(), and FRL bandwidth output clearing in
get_conv_frl_bw().

> diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_plane_=
test.c b/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_plane_test.c
> index 0a8bebed0c665..58b9308c73a3a 100644
> --- a/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_plane_test.c
> +++ b/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_plane_test.c

[ ... ]

> @@ -3246,6 +3247,43 @@ static void dm_test_plane_init_creates_color_pipel=
ine(struct kunit *test)
>  	KUNIT_EXPECT_NOT_NULL(test, plane->color_pipeline_property);
>  }
> =20
> +static struct drm_colorop *dm_test_colorop_alloc_fail(void)
> +{
> +	return NULL;
> +}
> +
> +/* The first allocation fails, so none of the init hooks are reached. */
> +static const struct amdgpu_dm_colorop_kunit_ops dm_test_colorop_alloc_fa=
il_ops =3D {
> +	.colorop_kzalloc_obj =3D dm_test_colorop_alloc_fail,
> +};
> +
> +/**
> + * dm_test_plane_init_color_pipeline_fail() - Verify cleanup on pipeline=
 failure.
> + * @test: KUnit test context.
> + *
> + * Verify if a plane whose color pipeline cannot be created is removed f=
rom the
> + * device again, because the caller frees it.
> + */
> +static void dm_test_plane_init_color_pipeline_fail(struct kunit *test)
> +{
> +	struct amdgpu_device *adev;
> +	struct drm_plane *plane;
> +	int ret;
> +
> +	plane =3D dm_test_alloc_init_plane(test, &adev);
> +	adev->dm.dc->ctx->dce_version =3D DCN_VERSION_3_0;
> +
> +	amdgpu_dm_colorop_kunit_set_ops(&dm_test_colorop_alloc_fail_ops);
> +	ret =3D amdgpu_dm_plane_init(&adev->dm, plane, 1, NULL);
> +	amdgpu_dm_colorop_kunit_set_ops(NULL);

[Severity: Low]
Can installing dm_test_colorop_alloc_fail_ops with NULL init callbacks crash
a concurrent amdgpu device probe?

amdgpu_dm_colorop_kunit_set_ops() updates the global amdgpu_dm_colorop_ops
pointer without synchronization, and amdgpu_dm_build_default_pipeline()
re-reads it at each step.  A real DCN 3.0+ probe running alongside the test
can allocate with the default ops and then jump through a NULL init pointer:

CPU0 (amdgpu probe)                 CPU1 (KUnit test)
amdgpu_dm_plane_init()
  amdgpu_dm_build_default_pipeline()
    ops[0] =3D colorop_kzalloc_obj()
                                    amdgpu_dm_colorop_kunit_set_ops(
                                      &dm_test_colorop_alloc_fail_ops)
    colorop_curve_1d_init(...)
      <-- NULL pointer dereference

Populating the five init callbacks with the default drm_plane_colorop_*_ini=
t()
helpers avoids the NULL dereference.

Also, restoring the ops manually instead of using kunit_add_action_or_reset=
()
means an abort or timeout inside amdgpu_dm_plane_init() leaves
amdgpu_dm_colorop_ops pointing at dm_test_colorop_alloc_fail_ops, which
becomes a dangling pointer if the test module is unloaded.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222175049.1212=
607-1-muralikrishna2444b@gmail.com?part=3D4
