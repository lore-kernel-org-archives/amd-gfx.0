Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A517E606A31D
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 19:09:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=ysOhtds/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B40D811259D;
	Wed,  9 Dec 2026 19:09:43 +0000 (UTC)
Received: from mail-24416.protonmail.ch (mail-24416.protonmail.ch
 [109.224.244.16])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 710DC1125B2
 for <amd-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 19:09:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
 s=protonmail3; t=1796843374; x=1797102574;
 bh=oieUvPCl5X5ZDEU+akzUeXq7j4yGZCrFFzhu7qjcDKk=;
 h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
 Message-ID:BIMI-Selector;
 b=ysOhtds/h4XT5LhefROiQtv4qbOoQW74Dm8JREP6BZzK5OKTywPe8L9teHizpI+B/
 XV+v7wM7S3cTGD05jW/XEHzGaITDSpdLzY4Z1S+wFo3dUTUBdxCKG0GkBSoLHoXrB+
 l1xZ5/odftsTdIYydcsWOSO7JLVpGzizhXbv0rw9UFauGCt0o/dnkZPfRDZjkvhgmQ
 czXyOalzhrUIw6jYPOpbYRI67ar7HchJv5XtlHNBNz+rtLgsSaRwDkDw5eIrlsldjF
 85FmpjNiOZaxtVmGEQdqiILknBTGy2+W0OCC5RZd9uvegQ6htlpYqIvyjWPPbsaw7G
 Rb+CypZuvERMQ==
Date: Wed, 09 Dec 2026 19:09:29 +0000
To: Mario Limonciello <superm1@kernel.org>
From: =?utf-8?Q?Eren_=C3=96zen?= <erenozen@protonmail.com>
Cc: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Alex Deucher <alexander.deucher@amd.com>, Richard Hughes <richard@hughsie.com>,
 amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 Wayne Lin <Wayne.Lin@amd.com>, simonit.orig@gmail.com
Subject: Re: [PATCH v4] drm/amd/display: Route connector DDC over AUX for
 native DP sinks
Message-ID: <KYM-DcyoiggF9LeIWMsnz3DKU9qJa9am7bJPCa9TsKyYUNOvzXbmhg7a8EjhSDugRstAmeJbaRQDLPEuUNAzXuQmLjLXrjwmSB3B2vXaUag=@protonmail.com>
In-Reply-To: <zKtICLKx2Jj5Pz-X-n_yTv3Xsu46H0t9wZ6AvixBhw51KUS72KcvramUzXSF1zCzOGVcqgOMgG4CSkmACyIhLnXEXlgohrD-yu6bjOJwHQI=@protonmail.com>
References: <20261118-superm1-amdgpu-ddc-v4-1-539eaeb4edd7@kernel.org>
 <oUnLboT5nQrS84FGA16aamWt5D9VXEosZZdV3BIUQ1cu4drCXXKDR3kPP0vGvglmf0jXGMvoaYLI1jYamvaz4Zdd2D-6BJ-7I9bv3eZylm4=@protonmail.com>
 <53b5fa1b-9c26-4493-a5fc-7d0393b53abd@kernel.org>
 <zKtICLKx2Jj5Pz-X-n_yTv3Xsu46H0t9wZ6AvixBhw51KUS72KcvramUzXSF1zCzOGVcqgOMgG4CSkmACyIhLnXEXlgohrD-yu6bjOJwHQI=@protonmail.com>
Feedback-ID: 19860221:user:proton
X-Pm-Message-ID: 185beb7475af03c1d259b50899e140af9a657e35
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

Hi Mario,

Gentle ping on the mail below. With 1773bd25a4b2 in amd-staging-drm-next,
DDC/CI over the connector's "ddc" bus returns -EIO again on USB4 DPIA
and force_to_use_aux links. Is v4 (or a smaller follow-up that keeps
the routing for those links) still planned?

Thanks,
Eren

On Wednesday, December 2nd, 2026 at 7:38 AM, Eren =C3=96zen <erenozen@proto=
nmail.com> wrote:

> Hi Mario,
>=20
> James Lin's " drm/amd/display: Guard connector I2C transfer without DDC
> pin " is now in amd-staging-drm-next as 1773bd25a4b2. It moves the
> ddc_pin check to the top of amdgpu_dm_i2c_xfer(), so the KUnit crash
> is fixed there and the test hunk in v4 isn't needed any more.
>=20
> As I wrote in my reply to that patch, the early return also turns the
> AUX routing off on links without a DDC pin: USB4 DPIA links and
> force_to_use_aux links (DCN 4.2b and DCN 6.0). DDC/CI through the
> connector's "ddc" bus returns -EIO on those again:
> https://lore.kernel.org/all/20261125065631.3889665-16-chen-yu.chen@amd.co=
m/
>=20
> Do you plan a follow-up that keeps the routing for those links? I can
> run the amdgpu_dm KUnit tests on it.
>=20
> Thanks,
> Eren
> 
