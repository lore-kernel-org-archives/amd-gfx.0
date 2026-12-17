Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D334606A32F
	for <amd-gfx@archiver.kernel.org>; Thu, 17 Dec 2026 15:57:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MBvqRcd9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0CD5810E58B;
	Thu, 17 Dec 2026 15:57:20 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4753C10E58B
 for <amd-gfx@lists.freedesktop.org>; Thu, 17 Dec 2026 15:57:14 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 701BF61DE8;
 Thu, 17 Dec 2026 15:57:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 167621F000DA;
 Thu, 17 Dec 2026 15:57:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797523033;
 bh=Sg86OkAvvgWjIbllkHCp+pkNfgnN2qFaHpIYRpm4h2g=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=MBvqRcd9irw4LejiJPdmzOZYUwbO7aIg+SM1ElryFtMHVplHBFghHGgYyMXRYZCKG
 dRt3hwpBOVlTimF2Zk3bQLdVRw4U0Gls9Qa/PfCptY6lkhl1O5TuE9DzLKif30SV1r
 X8SdXH2NBl1/ZQTNIs2EqFZbDDNkd2OrOB6W2Phq9tTSi6RaX1e1m9Vg8VGlhlEc3Q
 fdi1hs5Sa9lLnf2VG9z6nPy+zQKyl2uDFpgaiL1d08H8CgW09OxNVM9uIe6O6RfYQr
 jpkrO2bdc4pa5ll3UVFN/Yrzf1sFvuh5l9OHJJaOvji+5upkA9df59180Hqsljfa8l
 6rNx1rGk2GY7A==
Message-ID: <sashiko-outbox-275601@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/amdgpu: Print mes_dbgext at log level
To: "Yongqiang Sun" <Yongqiang.Sun@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261217154812.905884-1-Yongqiang.Sun@amd.com>
References: <20261217154812.905884-1-Yongqiang.Sun@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 15:57:12 +0000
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/amdgpu: mes_dbgext_print_item() drops logs via
  console_loglevel
--

commit db6515c8be59a0771abe70e40fe340895037b1e3
Author: Yongqiang Sun <Yongqiang.Sun@amd.com>

drm/amdgpu: Print mes_dbgext at log level

This commit decodes the kernel log level from byte 7 of each mes_dbgext
item header, prints text items with dev_printk() at that level, and drops
items whose level is at or above console_loglevel.

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_mes.c b/drivers/gpu/drm/am=
d/amdgpu/amdgpu_mes.c
> index 27d6371d8d791..458d362b31ae4 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_mes.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_mes.c

[ ... ]

>  static void mes_dbgext_print_item(struct amdgpu_device *adev, int xcc,
> -				  int pipe, u32 type, char *text)
> +				  int pipe, u32 type, u8 level_byte, char *text)
>  {
> -	size_t n =3D strlen(text);
> +	size_t n;
> +	int level =3D mes_dbgext_kern_level(type, level_byte);
>  	char pfx[12] =3D "";
> =20
> +	/* Drop lines that would be suppressed at the current console_loglevel.=
 */
> +	if (level >=3D READ_ONCE(console_loglevel))
> +		return;

[Severity: Medium]
Should mes_dbgext_print_item() drop messages based on console_loglevel
before calling dev_printk()?

In printk, console_loglevel only controls console output
(suppress_message_printing() in kernel/printk/printk.c), not what enters
the kernel log ring buffer.  Dropping items here keeps them out of dmesg
and journald, and also bypasses ignore_loglevel.

Running dmesg -D to silence consoles while keeping dmesg capture lowers
console_loglevel to 1, silently dropping ALERT, CRIT (MES_DBGEXT_MSG_HALT),
and ERR (MES_DBGEXT_MSG_ASSERT) logs.  On quiet boots (console_loglevel 4),
older firmware lines falling back to LOGLEVEL_INFO are also lost.

Separately, the commit message states the default console_loglevel is 4,
whereas CONFIG_CONSOLE_LOGLEVEL_DEFAULT defaults to 7 (4 is
CONFIG_CONSOLE_LOGLEVEL_QUIET).

Consider letting dev_printk() record messages unconditionally, or gating
default-enabled mes_dbgext verbosity with a driver-local module parameter
or debugfs knob instead of console_loglevel.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217154812.9058=
84-1-Yongqiang.Sun@amd.com?part=3D1
