Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8714C606A322
	for <amd-gfx@archiver.kernel.org>; Wed,  2 Dec 2026 04:28:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=Q8qSAR/s
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 300FE10E44B;
	Wed,  2 Dec 2026 04:28:41 +0000 (UTC)
Received: from mail-43102.protonmail.ch (mail-43102.protonmail.ch
 [185.70.43.102])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7CD9310E42A
 for <amd-gfx@lists.freedesktop.org>; Wed,  2 Dec 2026 04:28:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
 s=protonmail3; t=1796185710; x=1796444910;
 bh=VzbDCxy5BbD5MaWUzQrvLANoBwiR2OphLeQD8tDVWm0=;
 h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
 Message-ID:BIMI-Selector;
 b=Q8qSAR/seO+eED/EzCsJJn+iPCg/0aPw/sl15eW7VSt1voyGmj1OBuuewzs30MbSl
 E7dPPIWE4Iwinf5RJNbaP79lE9uuh1eh5NcPBLbZJZctFcN0UZXlfaVQXn/sCIRbaK
 5yU3RbnOpVm2pOiuxH1lvmEIZsQr/dre1CdDrNLhZMVY0OQfO5zXgf+TtYUjXSsRaA
 L1ZhSzUSTep4qItSLJaUOT41loULnduBHTq+vTP7kL9m7lhQ2DpA/gEvkEaD5Qz5Qu
 2boNSFzCRxsBuJk0lRlM9KMTQyrHYshY5g5zF03zzp8s40/YDRJrT4xqNfcptQrVJL
 /wA6CoSQ6voSg==
Date: Wed, 02 Dec 2026 04:28:25 +0000
To: erenozen@protonmail.com
From: =?utf-8?Q?Eren_=C3=96zen?= <erenozen@protonmail.com>
Cc: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Rodrigo Siqueira <siqueira@igalia.com>,
 Alex Deucher <alexander.deucher@amd.com>,
 =?utf-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Fangzhi Zuo <Jerry.Zuo@amd.com>, Chenyu Chen <chen-yu.chen@amd.com>,
 Bhawanpreet Lakha <bhawanpreet.lakha@amd.com>, Alex Hung <alex.hung@amd.com>,
 Wayne Lin <Wayne.Lin@amd.com>,
 =?utf-8?Q?Timur_Krist=C3=B3f?= <timur.kristof@gmail.com>,
 amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/3] drm/amd/display: Fix FRL status polling work
 lifetime
Message-ID: <jNT18XhIEehsiVH40gY932we1bwhQj6XJAsPRTlvTI5sOD5VhSKx9OeZjY1WEDhLKcyBUjFVEXMivd-z1exo9ffyyYM9LtATK4GFhp8MoDw=@protonmail.com>
In-Reply-To: <20261118-frl-polling-wq-teardown-v2-0-957e61c0b698@protonmail.com>
References: <20261118-frl-polling-wq-teardown-v2-0-957e61c0b698@protonmail.com>
Feedback-ID: 19860221:user:proton
X-Pm-Message-ID: f4c91c8390c7cae8fc852c94378e956e32384513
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

Hi all,

Gentle ping  on this series. It still applies cleanly to the current
amd-staging-drm-next (38541b3d475e), and the full amdgpu_dm KUnit suite
(UML, with CONFIG_DEBUG_OBJECTS_WORK and CONFIG_DEBUG_OBJECTS_TIMERS)
passes with it applied, including the new test from patch 3.

One note on patch 2: its commit message compares with
amdgpu_dm_crtc_set_vblank() checking vblank_control_workqueue. After
f6e193e22816 ("drm/amd/display: Queue vblank control work to sleepable
context") that check is  gone and a failed allocation of that workqueue
now fails amdgpu_dm_init(). I'm happy to send a v3 that rewords that
sentence, or that makes a failed FRL workqueue allocation fatal in the
same way instead of skipping the polling, whichever you prefer.

Thanks,
Eren

