Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFD96606A333
	for <amd-gfx@archiver.kernel.org>; Tue, 22 Dec 2026 18:49:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=qt0WwIgb
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7F57010FBF7;
	Tue, 22 Dec 2026 18:48:58 +0000 (UTC)
Received: from mail-244123.protonmail.ch (mail-244123.protonmail.ch
 [109.224.244.123])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D80FB10FBF7
 for <amd-gfx@lists.freedesktop.org>; Tue, 22 Dec 2026 18:48:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
 s=protonmail3; t=1797965330; x=1798224530;
 bh=fZQ/uwOez7FaG9uYvhse5+MZJjIRvNxfz+hbtxGBDJw=;
 h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
 Message-ID:BIMI-Selector;
 b=qt0WwIgbaYx6dl+vV0NIflB6U4CbZlSTF1heAWmhbJ7bnL1erGwAWK6h8LfczQ9Rj
 0qwTMVpLbuIVnNd7uf7Up7SdYmCyL1KEdJnoJIPC6UNNJFF3hdbDM4DHALG/oQ39yz
 F2HXL0J7ViULys0VAi6Uvw7tMe74iDDSkT79BHFWQLAWSw1idFJ0AJdiHVUbMUykXf
 UCuO7+FsoNpHXZsbZKl8tLA6AmqOk0mFixiOh3PDU45+Cqolg8PI+b8ppxq54+bWYB
 oiQ/9PC2FqsraKvxWBT6C/Jd+x7ikEY6R2PS/EWOOOS/bXBAaPdVqKXyNRhG7vwh6z
 54igr5qJWI5lA==
Date: Tue, 22 Dec 2026 18:48:44 +0000
To: yaolu@kylinos.cn
From: =?utf-8?Q?Eren_=C3=96zen?= <erenozen@protonmail.com>
Cc: harry.wentland@amd.com, sunpeng.li@amd.com, alexander.deucher@amd.com,
 christian.koenig@amd.com, siqueira@igalia.com, amd-gfx@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] drm/amd/display: Fix dm i2c adapter lifetime on
 teardown
Message-ID: <8A-eyMHUFadmZ4JfX95A88X9VphuV0jVtYGoExsQN5nFSHF9qojpZgryvbZSYN9vCQy_TfH0r5Ettbbs7Ro1OMQ-kJOjsNE5Py67YzJwIw0=@protonmail.com>
In-Reply-To: <20261111021925.63610-1-yaolu@kylinos.cn>
References: <20261110070204.307887-1-yaolu@kylinos.cn>
 <20261111021925.63610-1-yaolu@kylinos.cn>
Feedback-ID: 19860221:user:proton
X-Pm-Message-ID: acb0edc4d6773308a68b9d5944f880246484284d
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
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
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Lu Yao,

I tested this on amd-staging-drm-next (e7b61e848adb) in KUnit with
KASAN, using a mocked DC. I have not run it on real hardware.

I can reproduce both use-after-frees from your commit message without
the patch. With it they are gone, and the adapters no longer leak. But
I found three problems:

1. When the driver is unbound, i2c transfers can now race with
   dc_dmub_srv_destroy(). DC register accesses check dc->ctx->dmub_srv
   without a lock (amdgpu_dm_exit_ips_for_hw_access()). Since
   e4ae30a12aa9 the adapters were already gone at that point. With a
   sleep added between the kfree() and the NULL store in
   dc_dmub_srv_destroy() to widen the window, I get this for both HDMI
   and DP:

     BUG: KASAN: slab-use-after-free in dm_read_reg_func+0x16a/0x270

   Moving dc_dmub_srv_destroy() to right after your
   devres_release_group() fixes it. Two more frees then have to move
   with it:

   - dmub_bo, because the IPS exit code uses shared_state in it
   - dmub_notify, because after a failed init HPD work can still do
     AUX transfers through DMUB and read it

   destroy_workqueue(delayed_hpd_wq) should stay where it is, because
   that work uses hpd_rx_offload_wq, which is freed after it.

   This touches the same lines as my delayed_hpd_wq patch [1]. I can
   rebase mine if yours goes in first.

2. dm_test_create_i2c_oem and dm_test_create_i2c_hw_bus crash, as
   sashiko-bot said. They pass with this in dm_test_create_i2c_setup()
   and without the two kfree(i2c) calls:

=09ctx->adev->dev =3D drm_kunit_helper_alloc_device(test);
=09KUNIT_ASSERT_NOT_ERR_OR_NULL(test, ctx->adev->dev);

3. devm_kzalloc_obj() is not in amd-staging-drm-next yet, so the patch
   does not build there. I used devm_kzalloc() for the tests.

With these changes the race is gone in my tests, and I see no new
failures in the amdgpu_dm KUnit tests.

Are you planning a v3? I can test it.

I used an AI assistant (Claude) for the review and the tests.

[1] https://lore.kernel.org/all/20261216-dm-fini-hpd-wq-v1-1-f81714843530@p=
rotonmail.com/

Thanks,
Eren

