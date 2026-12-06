Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15BEE606A321
	for <amd-gfx@archiver.kernel.org>; Sun,  6 Dec 2026 17:30:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IGUdUs/i
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6012B10E2FB;
	Sun,  6 Dec 2026 17:30:14 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CDF4410E2FB;
 Sun,  6 Dec 2026 17:30:08 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 6CCEB43844;
 Sun,  6 Dec 2026 17:30:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4F8AF1F0093B;
 Sun,  6 Dec 2026 17:30:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796578208;
 bh=Doyjs/mQH7IiiUo0/o1k9/9IQfhMrqD3/bBRAMal+TY=;
 h=Date:Cc:To:From:Subject:References:In-Reply-To;
 b=IGUdUs/iZJIhh/UBsE1u79l+6H7BQ+wKVzNFxPRH4ylQZ7uKiOFNsf3n6Ez8V+J4N
 ugx5Y9hXCWFkhc2fSbXOTg5ebon2oXOn/Zg9Sexr4NSoORF7OJqp0SPe8vLAKEZRaU
 +lKRC2mBLaS8bPMEhrY7aUJ0zRy3FtcyPU8TgEmFpOLGn/5EVfBdWze0Z5ewHbFHcN
 1Jg4MDQlOfDXrfSoFuyQ/AATr3E28RmTwTLDzW1Y05rUEiWc/Dw8/ubFfsj2gxfVLs
 neZ56DETiyWqSJ5+RSF7Bvd4llnz3E21N72VJdPfHzcEmoExxN00Fiv7olh0Dgf3Bl
 u44gk89Kpi6WQ==
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Sun, 06 Dec 2026 18:30:04 +0100
Message-Id: <DNDTTLCZAWW6.23A3AE4VWDVI7@kernel.org>
Cc: "Alex Deucher" <alexander.deucher@amd.com>,
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, "David Airlie"
 <airlied@gmail.com>, "Simona Vetter" <simona@ffwll.ch>, "Greg
 Kroah-Hartman" <gregkh@linuxfoundation.org>,
 <amd-gfx@lists.freedesktop.org>, <dri-devel@lists.freedesktop.org>,
 <linux-kernel@vger.kernel.org>, <driver-core@lists.linux.dev>
To: "Ian Rogers" <irogers@google.com>
From: "Danilo Krummrich" <dakr@kernel.org>
Subject: Re: [PATCH 0/2] drm/amdgpu: Wait for xcp and ualink sysfs kobject
 release on teardown
References: <20261206172242.3911853-1-irogers@google.com>
In-Reply-To: <20261206172242.3911853-1-irogers@google.com>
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

(Cc: driver-core)

On Sun Dec 6, 2026 at 6:22 PM CET, Ian Rogers wrote:
> Routing note: Based on driver-core-next (commit 45eeed1f8094). Please
> let us know whether you prefer to Ack these for driver-core-next ahead
> of v7.5-rc1 or take them via drm-next after v7.5-rc1.

(Since there is a series of patches of this kind, picking a random one.)

Except for the checkpatch.pl patch I think this should just wait for v7.5-r=
c1,
taking all of those through driver core may create unnecessary conflicts.

Thanks,
Danilo
