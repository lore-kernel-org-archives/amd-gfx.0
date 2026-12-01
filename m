Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40206606A33A
	for <amd-gfx@archiver.kernel.org>; Wed,  2 Dec 2026 10:49:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=e1UkEJJw
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B6DF71120FD;
	Wed,  2 Dec 2026 10:49:10 +0000 (UTC)
Received: from mout-p-202.mailbox.org (mout-p-202.mailbox.org [80.241.56.172])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BCF1B10F962;
 Tue,  1 Dec 2026 14:46:12 +0000 (UTC)
Received: from smtp2.mailbox.org (smtp2.mailbox.org
 [IPv6:2001:67c:2050:b231:465::2])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-p-202.mailbox.org (Postfix) with ESMTPS id 4jf3c139wlzMlsd;
 Tue, 01 Dec 2026 15:46:09 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org;
 s=mail20150812; 
 t=1796136369; h=from:from:reply-to:reply-to:subject:subject:date:date:
 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
 content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=gSUCwVsAIf4h2ioCm4mVKWxIwSKm//Okiov2htZEqyI=;
 b=e1UkEJJw2unYkfCw7W10CMtoqumPswaoNV2w5JD5FrzRLMQZuYVzvyyacpYDiBDS5icoje
 QxuzArs4O+jY4CkB7uQu8o/A6nEUMVBpyWI4ShI4reVNABWQ5TNHw0KvqTGpEL7hdi1HIU
 A876Pw2iJvz7Zce+jV9Xj/kbSIqv1tXYlRY44mOjnKWNqidXPvF/07i+IBsC9KHGksi3Hy
 BVvH9VVcxtDFxZJ0IvMg+vv5M09WSrsDEMhUhyGYt7Qieyhc/wVNiNcuhnubzADq/5Xa91
 9/4YyLnjWeFkf5adOXykk/N4maSK4Q7zLZcjsUryBBE8CVLEumr/QCFsKBYGBg==
Message-ID: <5a133e6a9173715422baf2ad30e5036c9f53d70f.camel@mailbox.org>
Subject: Re: [PATCH v2 0/3] dma-fence: Properly order timestamps
From: Philipp Stanner <phasta@mailbox.org>
To: Danilo Krummrich <dakr@kernel.org>, Philipp Stanner <phasta@kernel.org>
Cc: Sumit Semwal <sumit.semwal@linaro.org>, Christian
 =?ISO-8859-1?Q?K=F6nig?=	 <christian.koenig@amd.com>, Alex Deucher
 <alexander.deucher@amd.com>, David Airlie <airlied@gmail.com>, Simona
 Vetter <simona@ffwll.ch>, Matthew Brost	 <matthew.brost@intel.com>, Maarten
 Lankhorst <maarten.lankhorst@linux.intel.com>,  Maxime Ripard
 <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, Tvrtko
 Ursulin	 <tvrtko.ursulin@igalia.com>, Pierre-Eric Pelloux-Prayer	
 <pierre-eric.pelloux-prayer@amd.com>, Shahyan Soltani
 <shahyan.soltani@amd.com>,  Ruslan Vagner <rusya92266@gmail.com>, "Mario
 Limonciello (AMD)" <superm1@kernel.org>, Gustavo Padovan	
 <gustavo.padovan@collabora.com>, Chris Wilson <chris@chris-wilson.co.uk>, 
 linux-media@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, amd-gfx@lists.freedesktop.org
Date: Tue, 01 Dec 2026 15:46:05 +0100
In-Reply-To: <DN9GZLN9FOKT.3IESTSA0G3IRP@kernel.org>
References: <20261201091712.716354-2-phasta@kernel.org>
 <DN9GZLN9FOKT.3IESTSA0G3IRP@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.60.2 (3.60.2-3.fc44) 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MBO-RS-ID: c1165d344891bbe40f0
X-MBO-RS-META: wkubt6rqfasfqufctfecg8ba5yg6orfu
X-Mailman-Approved-At: Wed, 02 Dec 2026 10:49:01 +0000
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
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 2026-12-01 at 15:36 +0100, Danilo Krummrich wrote:
> On Tue Dec 1, 2026 at 10:17 AM CET, Philipp Stanner wrote:
> > =C2=A0 - Avoid "hotfix" rhetoric. (Danilo)
>=20
> This wasn't about terminology. I'm questioning why this is needed as a la=
te
> cycle fix.
>=20
> You pointed out that this gap already exists for a very long time and we =
don't
> have any reports for this causing issues in practice.

Yes, I have understood that already.

This series is about: this is a problem, so let's merge into into drm-
misc-fixes, some time in the near to mid future.

This is not intended as a "late cycle fix", just as a fix.

> Additionally, you mention below that you work on a proper solution that y=
ou will
> post soon.
>=20
> So, why do we need this as a quick late cycle fix? Why can't we just go w=
ith
> your proper fix? What does the proper fix look like?

https://lore.kernel.org/dri-devel/20261127101812.2706432-2-phasta@kernel.or=
g/


> Now, of course the regression potential of this series is surveyable, but=
 given
> that you say it is temporary and you send a proper fix soon, it seems
> unnecessary.


It's small and easy to backport.

The "proper solution", linked above, once again might not be so easy to
roll out, because (surprise /s):

- fence lock and fence context lock are shared, for example in
  sync_file.
- Some parties call dma_fence_timestamp() from a fence callback,
  thereby deadlocking because the fence callbacks are called with the
  lock held. I guess these we *might* be able to port to just
  ktime_get().
- Users have ossified the API, most notably i915. It could be that
  removal of the TIMESTAMP bit would have to be reverted should i915
  regress.


So same story as always. The toughest nut to crack for a cleaner
solution would be sync_file, which doesn't use inline_lock right now,
therefore is condemned to a manual test_bit().

I currently am inclined to think that dma_fence_timestamp() should work
with manual barriers for now, then the broken users be ported, and then
one day dma_fence_timestamp() can be locked. Maybe together with the
signaled-bit, depending on how our discussions there unfold.


Clear now?

P.
