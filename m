Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDAEA606A322
	for <amd-gfx@archiver.kernel.org>; Tue,  1 Dec 2026 15:46:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MW+q6duS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5F9F210FA38;
	Tue,  1 Dec 2026 15:46:27 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1D86310FA38;
 Tue,  1 Dec 2026 15:46:21 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 705E160A4F;
 Tue,  1 Dec 2026 15:46:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 83AA11F00897;
 Tue,  1 Dec 2026 15:46:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796139979;
 bh=RlQ0YE13fIcgHxjPyBDywkPJnvws503dWRZjOkJmFBk=;
 h=Date:Subject:Cc:To:From:References:In-Reply-To;
 b=MW+q6duShu1d1NlOL+r8+LJfY43CankdEBPvCyhKdvS4JxKTZvMWdaxT/hz+GOTqG
 KLojF4x6u8yuKvleo+88eD8rnA7SCcWNjJIxVILv3/qBFC12bBHeae1rTip1aUHqdG
 n8fR185rytvmWn/IPtW4PdAn16DuOW4jmPy7+O3Hc5VCFwmn5p0JvxQBeYJ9H3K/v1
 HwRK48GvM8ZigymVWl0PGl4K6Be9yOpKLBbhSnl4maNrNPRk9/o2km1OtURKK7g99r
 MVJKRk7raIVIBIONLrBq29ZsE6Qo1N26sH2WR6maBL+NIw6TULUDn7g3nX6TjOVf75
 9htYOu8YikFwg==
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 01 Dec 2026 16:46:14 +0100
Message-Id: <DN9IHCYRB3V8.3GQXT9POILAGE@kernel.org>
Subject: Re: [PATCH v2 0/3] dma-fence: Properly order timestamps
Cc: <phasta@kernel.org>, "Sumit Semwal" <sumit.semwal@linaro.org>,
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
To: "Philipp Stanner" <phasta@mailbox.org>
From: "Danilo Krummrich" <dakr@kernel.org>
References: <20261201091712.716354-2-phasta@kernel.org>
 <DN9GZLN9FOKT.3IESTSA0G3IRP@kernel.org>
 <5a133e6a9173715422baf2ad30e5036c9f53d70f.camel@mailbox.org>
In-Reply-To: <5a133e6a9173715422baf2ad30e5036c9f53d70f.camel@mailbox.org>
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

On Tue Dec 1, 2026 at 3:46 PM CET, Philipp Stanner wrote:
> Clear now?

This sounds reasonable. Please make sure to provide such context in the cov=
er
letter.
