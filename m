Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D414606A323
	for <amd-gfx@archiver.kernel.org>; Thu, 17 Dec 2026 13:58:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=wz7q8ltv
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 010BD1130A8;
	Thu, 17 Dec 2026 13:58:50 +0000 (UTC)
X-Greylist: delayed 340 seconds by postgrey-1.36 at gabe;
 Thu, 17 Dec 2026 10:57:25 UTC
Received: from mout.web.de (mout.web.de [212.227.15.4])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AA4EB10EE44
 for <amd-gfx@lists.freedesktop.org>; Thu, 17 Dec 2026 10:57:25 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1797505042; mf=PE1hcmt1cy5FbGZyaW5nQHdlYi5kZT4=;
 rt=PGFtZC1nZnhAbGlzdHMuZnJlZWRlc2t0b3Aub3JnPg==; d=web.de;
 s=s29768273:rsa-sha256:PNUbOLN6lUoi4LEr9gU6f3y1z4ib
 X0C5vi4/NovF0YaZlfRY4BaklDq+uZ70YQQBIAfn7LnKQJrKP4iN3/wCN2oIdVMZfGqAQos/NY8
 PW6F4J4yLVteT+sf1tefqs+y8J58DfvD6Yug7Nw+bvFib1QZgI6dv1j5CriB50/qjDVv2OmsIYU
 swLLO2QgWLkpCu+esJAG7iwKvZ3a3SWwFbMyBV8IA4BBddDR59WusbCAnO03oI7S6NhegVXo0Yk
 +QjiVy6ExA+xA4073e3SMX4e7dgk1ExjIS9zbcbQKn/OhXsp5XKoBR9BzPb9nM5QuBjcwHtiI91
 WqTz0Gc/Im6C0g==;
Message-Instance: m=1; h=sha256: bWh8v2Hs7Fhy4P9cGjxbhxjQCnjdKR3f3+WHrhI1ibM=:
 hA0/ao8KdCLB5xV7IEn8/LE6EBwJ9srcrW2IbGFtpYg=, sha512:
 DBnOBzwSKnVbGnFgs+FvIpvnMqe8ISLNDvn1X1TdJhI7vF2hrKebtTSYx1Tl48TkJ9h9YDPGoMSIZIYHgViQEw==:
 Jl8QS24VNPgHpDeNQuKRNxO7cwlxnxezbU9mG7dlTuOBsho4TQ7zGw2gU3vD/AimmCHfUo06Az/zOflCFbXneQ==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=web.de;
 s=s29768273; t=1797505042; x=1798109842; i=markus.elfring@web.de;
 bh=0za3eyfSH5OBR3McMM92b2j45OkBlZRLPbSmS9ZVG+M=;
 h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:To:Cc:References:
 Subject:From:In-Reply-To:Content-Type:Content-Transfer-Encoding:
 cc:content-transfer-encoding:content-type:date:from:message-id:
 mime-version:reply-to:subject:to;
 b=wz7q8ltvs4M9gMCTqDyaeR6lR0B+B/FUaH01FlC7wxaCPlCuvQ5EPvvCq8NTA/SN
 dXWPhpnM+IyZ+pCm5pXLUn1Hgfso5TZuBZh2cGsBatJKYAyg6lYaeva8ZjK/6Ahmk
 ZeXarfa5IZBUM907Jqu8XTbp0l4TEBTrRtyTsX1Yb08sUZm0sz+wv9HDMvCR0nnLw
 +3ZfrgKw06Jbdm+LtcmhPf7peX8E3z45N8aKEY2iC/xwHVIgoF2iT577WtIjwF75R
 e6G1Ze0ToROcKqqajdq6ZZZNXNWCnXhC893NJveHeOa7De6cqhENOorjfc8Iorb2C
 mqcSihLOQP6S/CAFKQ==
X-UI-Sender-Class: 814a7b36-bfc1-4dae-8640-3722d8ec6cd6
Received: from client.hidden.invalid by smtp.web.de (mrweb005
 [213.165.67.108]) with ESMTPSA (Nemesis) id 1M6YNJ-1xkRg12hdB-001jL3; Thu, 17
 Dec 2026 11:51:12 +0100
Message-ID: <098513d3-bb2a-4e1d-badd-1b740d4672b3@web.de>
Date: Thu, 17 Dec 2026 11:51:10 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Jesse Zhang <Jesse.Zhang@amd.com>, =?UTF-8?Q?Timur_Krist=C3=B3f?=
 <timur.kristof@gmail.com>, amd-gfx@lists.freedesktop.org
Cc: LKML <linux-kernel@vger.kernel.org>,
 Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
 Lijo Lazar <lijo.lazar@amd.com>, mnovales@amd.com
References: <20261217063402.2388301-2-Jesse.Zhang@amd.com>
Subject: Re: [PATCH v7 02/14] drm/amdgpu/ring: preserve pending backups across
 reset escalation
Content-Language: en-GB, de-DE
From: Markus Elfring <Markus.Elfring@web.de>
In-Reply-To: <20261217063402.2388301-2-Jesse.Zhang@amd.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:mPzg2XavLvphl+R3jnpCU0m3+7R/6kp8VFjnPGrUv4IKLuS0tb4
 YUdAt/rr5RhvxWKXslue2GkspambK4LAmGqJjYibwym1kXNHlvbTo8GvCpT16FQ/elhuq+5
 3rMhbInQYzqxz5rilH/t55TkxK/mNk4Hdu9nyU97DukhzcA8QYfe/8V9nCjUzz4qyxKBRRs
 2OrOEHvluEEnoOLO9hbRw==
UI-OutboundReport: notjunk:1;M01:P0:4u/WV+IzB2A=;1cjgQzi357caZ8rNAA14IYx2Y4g
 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
X-Mailman-Approved-At: Thu, 17 Dec 2026 13:58:42 +0000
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
X-Spam-Status: No, score=-14.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

=E2=80=A6
> Consume the backup after a successful ring test and replay decision.
> A failed ring test leaves the backup available to the next recovery
> step. Discard it when full recovery forces fence completion or when
> pipe recovery leaves the original ring running.
>=20
> v2: Skip the begin helper for a guilty ring already backed up by the
>     failed ring reset (Jesse).
> v6: Preserve each ring's backup across reset escalation, even if empty.
>     Clear the pending flag before schedulers resume.
>=20
> Link: https://lists.freedesktop.org/archives/amd-gfx/2026-November/15870=
5.html
> Link: https://lists.freedesktop.org/archives/amd-gfx/2026-November/15871=
4.html
=E2=80=A6
> ---
>  drivers/gpu/drm/amd/amdgpu/amdgpu_device.c |  2 ++
=E2=80=A6

Patch version descriptions may be specified behind the marker line.
https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/tree/Do=
cumentation/process/submitting-patches.rst?h=3Dv7.4-rc7#n786

Regards,
Markus
