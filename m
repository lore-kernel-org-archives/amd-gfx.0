Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81578606A687
	for <amd-gfx@archiver.kernel.org>; Mon, 28 Dec 2026 12:02:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F4ugN1qo
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1ECF710E5D8;
	Mon, 28 Dec 2026 12:02:38 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EDE6B10E5D8
 for <amd-gfx@lists.freedesktop.org>; Mon, 28 Dec 2026 12:02:31 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 1F14F60141;
 Mon, 28 Dec 2026 12:02:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B99F21F000D9;
 Mon, 28 Dec 2026 12:02:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798459350;
 bh=nwztCBd2/9EwQpRJQp52PfMR+L9OlXbgcBzWcdoIlyM=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=F4ugN1qogS1zDJW3KnNz2oC+zucBxnEX1Ep60nhCRmYJ+2S+eJMwxPU6PT2UkF5vy
 ogGnIepXPUITUtTEmP+cqkcR5EaHUFCJOjyeGdipFtRCjvsnmbDZDwO6yrpPMRyAgc
 62FlDIkJ42tXN/rrK51xqiQC8WV14T2/ywLMCpAG+RAgsMyGGiiSf5wA8Em5KC9RTX
 NDonYtW/cAA0fRsecae64y5dVBctlRjQjOQRRPUKSEZHG+qCIUZKmXSp6xgRZ6xgq1
 Qc37XHpR1liR0rjVqsPGiOjreG7H+W1XJbQBhivJh16zBE2CPEB4lLt091A/vWh8W0
 NwwyklXhusecQ==
Message-ID: <sashiko-outbox-290347@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/amdgpu: use a 3 second compute job timeout on
 SR-IOV VFs
To: "Filip Adzic" <Filip.Adaiat@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261228115316.31286-1-Filip.Adaiat@amd.com>
References: <20261228115316.31286-1-Filip.Adaiat@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 28 Dec 2026 12:02:30 +0000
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
X-Spam-Status: No, score=-6.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/amdgpu: inaccurate commit message claim about 1bea57ea7544
  VF timeout
--

commit 7fd3257e679339496f293ed2788e6986f2e75856
Author: Filip Adzic <Filip.Adaiat@amd.com>

drm/amdgpu: use a 3 second compute job timeout on SR-IOV VFs

This commit sets the default compute queue job timeout to 3 seconds on
SR-IOV VFs and updates the lockup_timeout module parameter description.

> Commit 1bea57ea7544 ("drm/amdgpu: reduce queue timeout to 2 seconds v2")
> set a 2 second job timeout for all queues and dropped the longer compute
> timeout of SR-IOV VFs.

[Severity: Low]
Is this description of commit 1bea57ea7544 ("drm/amdgpu: reduce queue
timeout to 2 seconds v2") accurate?

Before that commit, amdgpu_device_get_job_timeout_settings() already
used the same 10 second default for all queues on bare metal and SR-IOV
VFs.  It lowered all defaults from 10 to 2 seconds and only dropped
SR-IOV special handling from single-value lockup_timeout parsing.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228115316.3128=
6-1-Filip.Adaiat@amd.com?part=3D1
