Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A9E5606A31F
	for <amd-gfx@archiver.kernel.org>; Mon, 28 Dec 2026 08:25:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=ivptjq6R
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 650BB10EC44;
	Mon, 28 Dec 2026 08:25:45 +0000 (UTC)
Received: from mail-244102.protonmail.ch (mail-244102.protonmail.ch
 [109.224.244.102])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D796010E042
 for <amd-gfx@lists.freedesktop.org>; Sun, 27 Dec 2026 00:05:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
 s=protonmail2; t=1798329943; x=1798589143;
 bh=bXQ6NsZOecdr6kMOySuZYT8j1CNngxI6F8W4E3qnKJw=;
 h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
 b=ivptjq6RWMvZPE3IpTOYhEBUXiPK1k28gpgXGPqngGcytxcftdkWJPEdD3nV5rMUD
 RWjNtX3i8efLtaSqoAWtZkJuPu/obA0Wy0F0ymbyHgDbCUsjL7MGkwz2mPtaUugT/g
 u2IqnrYcn8oPVAEL0KUOmOx0WaZiM4VCUlg4oDlbzunRjgHCbZIz/so/1P1lPAqAfC
 xYGOFxq+LlmTGYuE2bOR7hiQ0CLwLHs5jnGjnrLZPxVc1QTtWKxXvG6ti4tdT8gOVF
 eG1BzVdeWbhnmfHpwVl7txIFYVu2mrrbqwIOja8u08iuevQwGxAmqsg/5N8SApEWop
 TThrd4Qs9lnKw==
Date: Sun, 27 Dec 2026 00:05:39 +0000
To: "zappel@simple-co.de" <zappel@simple-co.de>
From: Techlm77 <dominicy77@proton.me>
Cc: "amd-gfx@lists.freedesktop.org" <amd-gfx@lists.freedesktop.org>,
 "Felix.Kuehling@amd.com" <Felix.Kuehling@amd.com>,
 "alexander.deucher@amd.com" <alexander.deucher@amd.com>,
 "christian.koenig@amd.com" <christian.koenig@amd.com>
Subject: Re: [PATCH 0/8] drm/amdkfd: keep queue storage until MES has retired
 the queue
Message-ID: <7o3ttvbHh77Q1PHVZzRIEJu_n8wHlJZSF4j3r5ZEreE4DQB0nn3-IGoBZ7A3yxRD_hE5ziKsXGc78pd9ju8aSaU42XOOqozAmJ4mmjSFeeU=@proton.me>
Feedback-ID: 226550198:user:proton
X-Pm-Message-ID: b4d7036f3397055c0d758fdf878e269ce6b99a87
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailman-Approved-At: Mon, 28 Dec 2026 08:25:40 +0000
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
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Armas,

A correction and one more data point to my report from earlier
tonight.

I wrote that on stock 7.4.0 the other user's card that drives a
display went from "failed to suspend all gangs" straight to a MODE1
reset and recovered. That was wrong. They have since posted the kernel
lines of both of their RX 9070 XT (TheRock#10783):

- That MODE1 reset was set off by a gfx ring timeout of a desktop
  program on the same card ("ring gfx_0.0.0 timeout", "GPU reset
  begin!. Source: 1"), not by the queue teardown. Later the same day
  that card took the per-queue path and stayed wedged as well.
- Their headless card took the same per-queue path as my R9700, with
  these statuses on stock 7.4.0:

    MES(0) failed to respond to msg=3DREMOVE_QUEUE fence_wait_ret=3D339328 =
status=3D0x81000301_0
    MES(0) failed to respond to msg=3DSUSPEND fence_wait_ret=3D336732 statu=
s=3D0x81000602_0
    failed to suspend all gangs
    reset compute queue (1:1:2)
    failed to wait on hqd deactivate
    [drm] device wedged, but no recovery needed

  These are the statuses your 1/8 reports as "rejected" on my card
  (0x8100030100000000 and 0x8100060200000000).

So driving a display makes no difference: in all of these reports the
teardown path never started a full reset, and the only reset came from
an unrelated ring timeout. That makes the gap more general: when the
per-queue reset cannot deactivate the HQD after a rejected
REMOVE_QUEUE, nothing escalates, on any of these cards.

Their lines:
https://github.com/ROCm/TheRock/issues/10783#issuecomment-8106898002

Written with the help of an AI assistant (Claude); the logs are quoted
from the reports above.

Thanks,
Techlm77

