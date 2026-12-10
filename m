Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02DFF606A334
	for <amd-gfx@archiver.kernel.org>; Thu, 10 Dec 2026 20:07:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kw6+LdtR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8CEAF10E21A;
	Thu, 10 Dec 2026 20:07:36 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 15F6510EDB3;
 Thu, 10 Dec 2026 20:07:30 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id E746061F1C;
 Thu, 10 Dec 2026 20:07:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 560A31F00A12;
 Thu, 10 Dec 2026 20:07:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796933248;
 bh=BNQ4WKfP4TOJEmcLs26q/bA/uP+HmU7yr+33qxszoSE=;
 h=Date:Subject:Cc:To:From:References:In-Reply-To;
 b=Kw6+LdtR2TrLMFpx6Pe20ugu0WnkNrcTzmoyL1lSIkxjDbV6IOvIomcYoMRq8006x
 z7yTJVuqciTmG6X7KqvyLtR00Wguf3q5rkibDCQoElfUo2CuiDBNeYGsdHTqdLovU4
 Tb0w4+urnE2xa6ezqiEL6CO6ihZLp3XqOrWS+m8K9DlXBD7wGhQop/VOlrxP4BoYBa
 OI7YJi0mfkJGDU9OI1fq7lviTDYTSxDitGIC3KAal53U4dKrzjOtCruFY67OPt+Ejf
 xuXNfH7+WhSk/bM9iEi/mG6PiKCbt8qnyqXB2z2jSdKoIiTCa0KdHhhBaRCoAjxwpf
 6Z8BbkY3JuxVA==
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Thu, 10 Dec 2026 21:07:22 +0100
Message-Id: <DNHBO7NG0AQW.YCMDRWO8BZXZ@kernel.org>
Subject: Re: [PATCH v3 0/7] drm: add a generic dev_type sysfs attribute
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
To: "Mario Limonciello" <mario.limonciello@amd.com>
From: "Danilo Krummrich" <dakr@kernel.org>
References: <20261210-amd-staging-drm-next-v3-0-455f9141ea0b@amd.com>
 <DNHBBXKBY6C3.3OQOKT6ETFN9O@kernel.org>
 <b5bf2eee-c4d4-4694-ae8b-3585e582eb1f@amd.com>
In-Reply-To: <b5bf2eee-c4d4-4694-ae8b-3585e582eb1f@amd.com>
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
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu Dec 10, 2026 at 9:00 PM CET, Mario Limonciello wrote:
>
>
> On 12/10/26 13:51, Danilo Krummrich wrote:
>> On Thu Dec 10, 2026 at 8:35 PM CET, Mario Limonciello wrote:
>>> Userspace has no generic way to tell whether a DRM device is a
>>> discrete or an integrated one.  This series adds a dev_type file on
>>> the card, render and accel nodes that reads "integrated" or "discrete",
>>> and has amdgpu, i915, xe, radeon, nouveau and amdxdna report it.
>>=20
>> The series leaves the Rust DRM core code and drivers behind, do you mind=
 adding
>> it? It should be an argument of drm::Registration::new().
>>=20
>> Thanks,
>> Danilo
>
> I don't mind putting in the DRM core rust changes, but I'm going to need=
=20
> some help.

Of course, thanks!

> I checked with an LLM and it thinks
> * all 'nova' supported GPUs are discrete
> * all 'tyr' GPUs integrated
>
> Is that true?  If so I'll add those in the next spin.  If it's not true,=
=20
> how do you tell?

Yes, for now this is both correct; we can also just land this series as-is =
and
do it subsequently, i.e. no need to defer this series.

Thanks,
Danilo
