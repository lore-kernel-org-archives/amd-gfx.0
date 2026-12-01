Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58FA1606A31A
	for <amd-gfx@archiver.kernel.org>; Tue,  1 Dec 2026 14:36:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eg+sTOuo
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5A52C10E9FA;
	Tue,  1 Dec 2026 14:36:14 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0ED7110E9E1;
 Tue,  1 Dec 2026 14:36:08 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 51F2462590;
 Tue,  1 Dec 2026 14:36:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EFE351F00898;
 Tue,  1 Dec 2026 14:36:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796135767;
 bh=1NRopG7rYqQ/+rWJrvcPQMtLQn5DawTjJaib+c4/moc=;
 h=Date:Subject:Cc:To:From:References:In-Reply-To;
 b=eg+sTOuocvBl9N0wFPNNfBwS2WfDDe+ql+0jPijGe9Qdi7exgS0CARokuCYbIXvYu
 6urt6QogEtiTEmZZwShm6tdiGrGehpLKC4zvr+ZDbP7ZTpVpA0SkAOTmgoyp8pr93X
 EdfbnFU6TMPgwYDEHi4nrsN7GxHwSCMIBzq+ao7jA5DftwbIvsPy/QoBXY49aYMHSr
 nOhpIUKW1k6R5U4mUVahYN+hoBF5En84gXaf3rt5M1STKonQ6NSN5t7YUUTHI68XOf
 agM4LyXiHU1GiPnRxJOKxXeHkCABeNoDsXzUT4GIZrSaz7Zk31kLnna1o3NkO6kseK
 8lf1NdDXyF2UA==
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 01 Dec 2026 15:36:01 +0100
Message-Id: <DN9GZLN9FOKT.3IESTSA0G3IRP@kernel.org>
Subject: Re: [PATCH v2 0/3] dma-fence: Properly order timestamps
Cc: "Sumit Semwal" <sumit.semwal@linaro.org>,
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, "Alex Deucher"
 <alexander.deucher@amd.com>, "David Airlie" <airlied@gmail.com>, "Simona
 Vetter" <simona@ffwll.ch>, "Matthew Brost" <matthew.brost@intel.com>,
 "Maarten Lankhorst" <maarten.lankhorst@linux.intel.com>, "Maxime Ripard"
 <mripard@kernel.org>, "Thomas Zimmermann" <tzimmermann@suse.de>, "Tvrtko
 Ursulin" <tvrtko.ursulin@igalia.com>, "Pierre-Eric Pelloux-Prayer"
 <pierre-eric.pelloux-prayer@amd.com>, "Shahyan Soltani"
 <shahyan.soltani@amd.com>, "Ruslan Vagner" <rusya92266@gmail.com>, "Mario
 Limonciello (AMD)" <superm1@kernel.org>, "Gustavo Padovan"
 <gustavo.padovan@collabora.com>, "Chris Wilson" <chris@chris-wilson.co.uk>,
 <linux-media@vger.kernel.org>, <dri-devel@lists.freedesktop.org>,
 <linux-kernel@vger.kernel.org>, <amd-gfx@lists.freedesktop.org>
To: "Philipp Stanner" <phasta@kernel.org>
From: "Danilo Krummrich" <dakr@kernel.org>
References: <20261201091712.716354-2-phasta@kernel.org>
In-Reply-To: <20261201091712.716354-2-phasta@kernel.org>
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
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue Dec 1, 2026 at 10:17 AM CET, Philipp Stanner wrote:
>   - Avoid "hotfix" rhetoric. (Danilo)

This wasn't about terminology. I'm questioning why this is needed as a late
cycle fix.

You pointed out that this gap already exists for a very long time and we do=
n't
have any reports for this causing issues in practice.

Additionally, you mention below that you work on a proper solution that you=
 will
post soon.

So, why do we need this as a quick late cycle fix? Why can't we just go wit=
h
your proper fix? What does the proper fix look like?

Now, of course the regression potential of this series is surveyable, but g=
iven
that you say it is temporary and you send a proper fix soon, it seems
unnecessary.

> I propose stuffing these hotfixes into the stable kernel / misc-fixes
> while we move on on misc-next with a more proper solution. I'll post a
> series for that soonish, too.
