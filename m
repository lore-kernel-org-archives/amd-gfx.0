Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59CC7606A31D
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 15:41:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C7g/yxPc
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E6B51112065;
	Tue, 15 Dec 2026 15:41:03 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C14C7112065
 for <amd-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 15:40:57 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id D3ED4624CE;
 Tue, 15 Dec 2026 15:40:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 78EFC1F00936;
 Tue, 15 Dec 2026 15:40:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797349256;
 bh=JpL1NFRjT7apSvV5dcF8uG2EyJp6zKF+nB+b5CehnAA=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=C7g/yxPc/uLN/ixGqESlpcm7r8QagaaqSi8cGn8C6L8zKjG74+OyK8d3asEFkhNz2
 XFRSn4Uc5FoS9GmTTTF7CVRfsoLLhVQvDN5eWwIKBs/pd/hdF74IrYjqh5IhoO6eHP
 GrIAt1H+KEDo2fR4NI2gBC8Scw+mfWOPdT/btu6k1rh7l4PUo3a37XhDuSVEfXmiB4
 zF0gXt77GH3S7VjL8PwzdKc+ycus6sCnBHEcsz3acj40mR6ThFvtUTciVfysjUkVmA
 Zfepz8TsOIISEACo+KN6LuJonNbQsjHu+ntg3oQgxaMftysOhAitlH8Hc5Iz8qQdBj
 +NvCfkXS97Jtw==
Message-ID: <sashiko-outbox-270988@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 1/3] drm/amdgpu: re-allow DF cstates after runtime
 PM resume
To: "Abishek Naathan" <anaathan@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261215152749.1342-2-anaathan@amd.com>
References: <d3c0cac5-f44e-4fea-a99f-db0f40f9f840@amd.com>
 <20261215152749.1342-1-anaathan@amd.com>
 <20261215152749.1342-2-anaathan@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 15:40:56 +0000
X-BeenThere: amd-gfx@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Discussion list for AMD gfx <amd-gfx.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/amd-gfx>
List-Post: <mailto:amd-gfx@lists.freedesktop.org>
List-Help: <mailto:amd-gfx-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/amd-gfx>,
 <mailto:amd-gfx-request@lists.freedesktop.org?subject=subscribe>
Reply-To: sashiko-reviews@lists.linux.dev
Sender: "amd-gfx" <amd-gfx-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/amdgpu: missing Fixes trailer for unpaired DF cstate
  disablement
--

commit 26aff742b1b2a33b26cf1b1e499371ac5d5024b3
Author: Abishek Naathan <anaathan@amd.com>

> drm/amdgpu: re-allow DF cstates after runtime PM resume
>
> When amdgpu_device_ip_suspend_phase1() is called, it disallows DF
> cstates and only allows them again on its error path. After S3 or a
> reset the SMU is reloaded, which clears it, but with runtime PM in
> BACO/BAMACO the SMU stays alive and keeps DF cstates disallowed after
> every runtime resume. On an RX 9070 (SMU 14.0.2) this costs approx 6W at
> idle (8W before a single runtime BACO cycle, 14W after) with all
> clocks unchanged, and it stays that way until the next reboot.
>
> Allow DF cstates again once the IPs are resumed from runtime PM.
>
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Abishek Naathan <anaathan@amd.com>

[Severity: Low]
This fixes a bug introduced when amdgpu_device_ip_suspend_phase1() started
disallowing DF cstates without re-allowing them on runtime PM resume.
Should this include:

  Fixes: b31d6ada8346 ("drm/amd/pm: disable cstate feature for gpu reset sc=
enario")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215152749.1342=
-1-anaathan@amd.com?part=3D1
