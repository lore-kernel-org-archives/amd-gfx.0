Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF0C7606A31A
	for <amd-gfx@archiver.kernel.org>; Thu, 10 Dec 2026 19:44:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LsHAdx8y
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6F20D10EDC2;
	Thu, 10 Dec 2026 19:44:00 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DA4CE10EDC2;
 Thu, 10 Dec 2026 19:43:54 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 5DF6361CF3;
 Thu, 10 Dec 2026 19:43:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CA5B21F0092B;
 Thu, 10 Dec 2026 19:43:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796931834;
 bh=vr60j/ypfIugk8AlhS4LP6ahqj33KKrMa2TUK8MB07k=;
 h=Date:To:From:Subject:Cc:References:In-Reply-To;
 b=LsHAdx8y2Y9scKz5kaoHQkId5qhpuscMLMFmjM6wzYVZdi2X/CmBpoaUi4vtJrb/B
 qBxoDY1/4bHmdfKIGbZ+UXjvgPhH1YtbWnT0Y1HdY+MDIiZGt633Ym8ZssZIv0+xNz
 dt1c794ftGZTQYALF0pzb2DPCvgx/Q28JTeW+gUIE3ShH7lcW7vxzYgNy99ig3RmKW
 twX1Iw7wGvJw8N0d0UPFfW/29eaAbnuC5t1xTsSHZiC2iFZFuYzeEOu/nsZw6b2cXx
 O4aWwM0DfK3X3XZlK1Pfakl+fvgStBXyb3enk5xQT29GqbjAPeUdHB4DJF7hb/qXyr
 ibbqVbnjfLtXQ==
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Thu, 10 Dec 2026 20:43:48 +0100
Message-Id: <DNHB65UW38P4.R36LQBGNZ2VB@kernel.org>
To: "Mario Limonciello" <mario.limonciello@amd.com>
From: "Danilo Krummrich" <dakr@kernel.org>
Subject: Re: [PATCH v3 6/7] drm/nouveau: report the device type
Cc: "Maarten Lankhorst" <maarten.lankhorst@linux.intel.com>, "Maxime Ripard"
 <mripard@kernel.org>, "Thomas Zimmermann" <tzimmermann@suse.de>, "David
 Airlie" <airlied@gmail.com>, "Simona Vetter" <simona@ffwll.ch>, "Alex
 Deucher" <alexander.deucher@amd.com>, =?utf-8?q?Christian_K=C3=B6nig?=
 <christian.koenig@amd.com>, "Jani Nikula" <jani.nikula@linux.intel.com>,
 "Joonas Lahtinen" <joonas.lahtinen@linux.intel.com>, "Rodrigo Vivi"
 <rodrigo.vivi@intel.com>, "Tvrtko Ursulin" <tursulin@ursulin.net>, "Matthew
 Brost" <matthew.brost@intel.com>, =?utf-8?q?Thomas_Hellstr=C3=B6m?=
 <thomas.hellstrom@linux.intel.com>, "Lyude Paul" <lyude@redhat.com>, "Min
 Ma" <mamin506@gmail.com>, "Lizhi Hou" <lizhi.hou@amd.com>, "Oded Gabbay"
 <ogabbay@kernel.org>, <amd-gfx@lists.freedesktop.org>,
 <linux-kernel@vger.kernel.org>, <dri-devel@lists.freedesktop.org>,
 <intel-gfx@lists.freedesktop.org>, <intel-xe@lists.freedesktop.org>,
 <nouveau@lists.freedesktop.org>
References: <20261210-amd-staging-drm-next-v3-0-455f9141ea0b@amd.com>
 <20261210-amd-staging-drm-next-v3-6-455f9141ea0b@amd.com>
In-Reply-To: <20261210-amd-staging-drm-next-v3-6-455f9141ea0b@amd.com>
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu Dec 10, 2026 at 8:35 PM CET, Mario Limonciello wrote:
> Report whether the device is discrete through the generic dev_type sysfs
> attribute, using drm_dev_set_dev_type().  Chipset-integrated (IGP) and
> Tegra (SOC) devices, as reported in the NVIF platform, are integrated.
>
> Signed-off-by: Mario Limonciello <mario.limonciello@amd.com>
> Acked-by: Christian K=C3=B6nig <christian.koenig@amd.com>

Acked-by: Danilo Krummrich <dakr@kernel.org>
