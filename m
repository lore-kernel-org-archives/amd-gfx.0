Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE461606A31D
	for <amd-gfx@archiver.kernel.org>; Wed, 16 Dec 2026 14:26:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=maqm9vKS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 014601129A9;
	Wed, 16 Dec 2026 14:26:48 +0000 (UTC)
Received: from mout-p-201.mailbox.org (mout-p-201.mailbox.org [80.241.56.171])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E1597112950;
 Wed, 16 Dec 2026 14:05:58 +0000 (UTC)
Received: from smtp102.mailbox.org (smtp102.mailbox.org
 [IPv6:2001:67c:2050:b231:465::102])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-p-201.mailbox.org (Postfix) with ESMTPS id 4jqG0g3zdvzMlyQ;
 Wed, 16 Dec 2026 15:05:55 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org;
 s=mail20150812; 
 t=1797429955; h=from:from:reply-to:reply-to:subject:subject:date:date:
 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
 content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=LRtmmWejRcWyLVHLCJbMfM1lyadZUD81ONDuXTZMaQo=;
 b=maqm9vKS9UX1DAYQiPwCXz7Y/CsYERnLEMOIxV00sNuf+PqJTbmXlWrdJPhAcfFbk60OSH
 utYRJnhxRBGuSERDvx8Ti94ZcdUV8J+LuCT5ZmMpXNSSVKA+8kb/K1Sgbhud0yRU6k9xg6
 1V96GH8BvpPhHOKRkMt5V1ihGhsk1eNIN5SevO9Yht+B8c6VNxMgNFPQobxVUGx3GxI5Df
 k9QBG5EMiOcl30fAA3kTMMaw3S3LF4S/PaoFput1WNyG7mrSNMQjhH466jnw85PYAm0lzy
 95Fj7j1Ux8WP2ilxfcCvNV6bGNXpLg5k3rbnefdTJ3tj4F5RSWwDAlItB1QyNA==
Message-ID: <b3cf8d688602e29a889d4fecd0dd152a7403b75a.camel@mailbox.org>
Subject: Re: [PATCH 6/7] drm/sched: Replace the SPSC queue with a list and a
 spinlock
From: Philipp Stanner <phasta@mailbox.org>
To: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>, phasta@kernel.org, 
 amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org
Cc: kernel-dev@igalia.com, Christian =?ISO-8859-1?Q?K=F6nig?=	
 <christian.koenig@amd.com>, Danilo Krummrich <dakr@kernel.org>, Matthew
 Brost	 <matthew.brost@intel.com>
Date: Wed, 16 Dec 2026 15:05:53 +0100
In-Reply-To: <9198c9b7-0e57-4bef-b50b-70dcd5ab7c7a@igalia.com>
References: <20261106145702.61640-1-tvrtko.ursulin@igalia.com>
 <20261106145702.61640-7-tvrtko.ursulin@igalia.com>
 <c3e0decc799da64c09689b85c3db49b0b0a437b4.camel@mailbox.org>
 <f5e91cef-a9af-4839-b7b7-45351d59d881@igalia.com>
 <019c8094079a02f582804e735fd73058d5189225.camel@mailbox.org>
 <6d89e4a9-ce29-4c8f-80c8-75b713b3ac61@igalia.com>
 <9198c9b7-0e57-4bef-b50b-70dcd5ab7c7a@igalia.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.60.2 (3.60.2-3.fc44) 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MBO-RS-META: wzot9rmw4pq817m3unicuwqw556cjg5e
X-MBO-RS-ID: 0d5f185a251c5123c4b
X-Mailman-Approved-At: Wed, 16 Dec 2026 14:26:36 +0000
X-BeenThere: amd-gfx@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Discussion list for AMD gfx <amd-gfx.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/amd-gfx>
List-Post: <mailto:amd-gfx@lists.freedesktop.org>
List-Help: <mailto:amd-gfx-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/amd-gfx>,
 <mailto:amd-gfx-request@lists.freedesktop.org?subject=subscribe>
Reply-To: phasta@kernel.org
Sender: "amd-gfx" <amd-gfx-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 2026-12-07 at 11:30 +0000, Tvrtko Ursulin wrote:
> Gentle ping on this one.
>=20
> I could respin without RCU, replacing it with double lock-unlock cycle=
=20
> in drm_sched_entity_pop_job, as much as needlessly wasteful that would=
=20
> be, if that can help unblock this?

Sry, was traveling.

I think we should at least try this. I took a closer look a few weeks
ago and concluded that it *might* fly.

You are effectively the expert here when it comes to scheduling
performance, so I'd be optimistic that you'd detect whether the lock-
cycle is significant or not.


Greetings,
Philipp
