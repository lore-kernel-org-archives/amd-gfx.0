Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81AE7606A31A
	for <amd-gfx@archiver.kernel.org>; Mon, 21 Dec 2026 08:36:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=garrettmesmer.com header.i=@garrettmesmer.com header.a=rsa-sha256 header.s=s755781 header.b=NuNdpY74
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 40CF510EE09;
	Mon, 21 Dec 2026 08:36:29 +0000 (UTC)
X-Greylist: delayed 86445 seconds by postgrey-1.36 at gabe;
 Sun, 20 Dec 2026 18:25:56 UTC
Received: from a4i603.smtp2go.com (a4i603.smtp2go.com [158.120.82.91])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BFAFD10E14B
 for <amd-gfx@lists.freedesktop.org>; Sun, 20 Dec 2026 18:25:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=garrettmesmer.com; i=@garrettmesmer.com; q=dns/txt; s=s755781;
 t=1797704743; h=from : subject : to : message-id : date :
 list-unsubscribe : list-unsubscribe-post;
 bh=81iQ87NdUHC/NyYUcNFNlBUmvFtzMRjM6LyAAMn5TU0=;
 b=NuNdpY74kc71UWXYeI6pPvB26aVfQrMo7y8CWPpAgyNcBg848N8UsePzokMP1szDF6Q4g
 rtqSQagsGBNSH0Gv9D02+fl3QBTgezgY797qXqdMk/23d1WxhwVN+pOhgtG3014Yz0sdhUP
 jKaXZSde5HLJfwSUuysnpmiJW4NXcFsiPWF895k7Sw+pfxIuzqbVMMGQ5GqvDoa9bfkekrM
 uzR1t+tcWXgcCaGkjxEKZ2FZ2zEL9WWPYAjyO0M3KcBNPDqSrxw46uUbdGbKz9lk53IUP9W
 JD60diQLKqUhKWs4fLseQSvVxR0hfpGVAZwLY2eI7bx7A3bvKe+wWxQ0iylw==
Received: from [10.215.242.251] (helo=garrett-desktop..)
 by smtpcorp.com with esmtpsa
 (TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256:X25519)
 (Exim 4.100.3) (envelope-from <dev@garrettmesmer.com>)
 id 1xez71-FnQW0hPyH6x-wW9l; Sat, 19 Dec 2026 18:24:56 +0000
From: Garrett Mesmer <dev@garrettmesmer.com>
To: richardlanedev@gmail.com,
	alexander.deucher@amd.com
Cc: airlied@gmail.com, amd-gfx@lists.freedesktop.org, christian.koenig@amd.com,
 dri-devel@lists.freedesktop.org, harry.wentland@amd.com,
 linux-kernel@vger.kernel.org, mario.limonciello@amd.com, simona@ffwll.ch,
 siqueira@igalia.com, sunpeng.li@amd.com
Subject: Re: [PATCH v5 0/3] drm/amd: Enable 2x1 tiled display support on Apple
 Intel Retina iMacs (S3 resume leaves the secondary tile unlatched)
Date: Sat, 19 Dec 2026 13:24:50 -0500
Message-ID: <20261219182450.216488-1-dev@garrettmesmer.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <b8af5c86-09e4-4d00-a48d-2955922d13a8@gmail.com>
References: <b8af5c86-09e4-4d00-a48d-2955922d13a8@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Report-Abuse: Please forward a copy of this message, including all headers,
 to <abuse-report@smtp2go.com>
Feedback-ID: 755781m:755781aEzQDjJ:755781spEQWyBtaj
X-smtpcorp-track: JqxtfDFaeWCU.y2eKVUuuQAmW.M5X0dwxpooE
X-Mailman-Approved-At: Mon, 21 Dec 2026 08:36:21 +0000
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
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Richard,

> I think you are triggering suspend from the terminal as when I use
> echo mem | sudo tee /sys/power/state to suspend I can reproduce your
> problem.

Yes. My earlier tests all used "rtcwake -m mem" over SSH, which writes to
/sys/power/state and bypasses the desktop. I should have said so.

> However the normal user behaviour of allowing Ubuntu to automatically
> suspend, or selecting suspend from Quick Settings brings up both tiles
> correctly on wake.

I see the same with on Kubuntu (KDE Plasma 6.6.7): without my change, its
Sleep button resumes with both tiles correct. KDE turns both displays off
before the kernel suspends.

> I think your patch should be considered as a follow up to support
> desktops /compositors that don't DPMS-off monitors before suspend.

Its also necessary for text consoles. Running "systemctl suspend" from one
reproduces the same issue.

Does the patch from my earlier report seem like an appropriate way to
handle this? I've never submitted a MR to the kernel before so this is a
first for me. Feel free to submit it yourself and assign co-authorship or
similar.

Thanks,
Garrett
