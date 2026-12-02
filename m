Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B880606A31A
	for <amd-gfx@archiver.kernel.org>; Wed,  2 Dec 2026 04:38:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=B9OqCuux
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C010510E02B;
	Wed,  2 Dec 2026 04:38:31 +0000 (UTC)
Received: from mail-10628.protonmail.ch (mail-10628.protonmail.ch
 [79.135.106.28])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5520610E02B
 for <amd-gfx@lists.freedesktop.org>; Wed,  2 Dec 2026 04:38:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
 s=protonmail3; t=1796186303; x=1796445503;
 bh=998aoLJOnVx0azqMCP4Y7Vu5Ql0rg23WMtQYz5Rgeuw=;
 h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
 Message-ID:BIMI-Selector;
 b=B9OqCuuxAbr9YCRWo/jfPIC6VXqi12Imuol5Qmay+w5Y0gMUNCFHE2/WrHC2sv9QN
 oDs9NZkjwPHuTkuYFbRRAjKrZg8Kxnx9VMuinkmYl1p8Mqx4RStYCO51/Ujqsp1a6n
 FC1LCNRpBCTHmkUa/MlRifkp8wi4ScygZFTOcRyP+8kzE5uAkxyglNK2EVtmQN2YG2
 jUQaFSho5CImlwQnEK1jcen6SvMYT3MVNsvm5UJ9u0KU5PHH1Gjc3aU0wsyuVLkQ+O
 0B0RbGqW4Jlhq4JjrPGT50amvqIHxFClFmOd8iX2lWyJ0QSHdiOr2iRYLIfaGaJEne
 QuZ+pbhSY1YXA==
Date: Wed, 02 Dec 2026 04:38:20 +0000
To: Mario Limonciello <superm1@kernel.org>
From: =?utf-8?Q?Eren_=C3=96zen?= <erenozen@protonmail.com>
Cc: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Alex Deucher <alexander.deucher@amd.com>, Richard Hughes <richard@hughsie.com>,
 amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 Wayne Lin <Wayne.Lin@amd.com>, simonit.orig@gmail.com
Subject: Re: [PATCH v4] drm/amd/display: Route connector DDC over AUX for
 native DP sinks
Message-ID: <zKtICLKx2Jj5Pz-X-n_yTv3Xsu46H0t9wZ6AvixBhw51KUS72KcvramUzXSF1zCzOGVcqgOMgG4CSkmACyIhLnXEXlgohrD-yu6bjOJwHQI=@protonmail.com>
In-Reply-To: <53b5fa1b-9c26-4493-a5fc-7d0393b53abd@kernel.org>
References: <20261118-superm1-amdgpu-ddc-v4-1-539eaeb4edd7@kernel.org>
 <oUnLboT5nQrS84FGA16aamWt5D9VXEosZZdV3BIUQ1cu4drCXXKDR3kPP0vGvglmf0jXGMvoaYLI1jYamvaz4Zdd2D-6BJ-7I9bv3eZylm4=@protonmail.com>
 <53b5fa1b-9c26-4493-a5fc-7d0393b53abd@kernel.org>
Feedback-ID: 19860221:user:proton
X-Pm-Message-ID: 9eafec3591c37d79d5222ff1fd040420711f8e08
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
X-Spam-Status: No, score=-2.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Mario,

James Lin's " drm/amd/display: Guard connector I2C transfer without DDC
pin " is now in amd-staging-drm-next as 1773bd25a4b2. It moves the
ddc_pin check to the top of amdgpu_dm_i2c_xfer(), so the KUnit crash
is fixed there and the test hunk in v4 isn't needed any more.

As I wrote in my reply to that patch, the early return also turns the
AUX routing off on links without a DDC pin: USB4 DPIA links and
force_to_use_aux links (DCN 4.2b and DCN 6.0). DDC/CI through the
connector's "ddc" bus returns -EIO on those again:
https://lore.kernel.org/all/20261125065631.3889665-16-chen-yu.chen@amd.com/

Do you plan a follow-up that keeps the routing for those links? I can
run the amdgpu_dm KUnit tests on it.

Thanks,
Eren

