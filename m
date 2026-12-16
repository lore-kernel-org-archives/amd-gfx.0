Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAF9D606A324
	for <amd-gfx@archiver.kernel.org>; Wed, 16 Dec 2026 15:43:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C0sdgYVD
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7BD4310E373;
	Wed, 16 Dec 2026 15:43:01 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 967B210E9CE
 for <amd-gfx@lists.freedesktop.org>; Wed, 16 Dec 2026 15:42:54 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 1668D445EF;
 Wed, 16 Dec 2026 15:42:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D967A1F01562;
 Wed, 16 Dec 2026 15:42:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797435774;
 bh=yhzeq57hFlgLKPax0CLZGM1FWDLo1aPX+ZOp6fE2AGA=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=C0sdgYVDQ5GnJu5FoOxPSXi6oQ0EFte4r315WEB1rnK2d5BWD8wYcFKojvOijXfS7
 8uImhEy7GaYVQt7nL6AoqQMJOS9HJtW1li3gBKZoArHBx4UK31N3NpZO7bHH2luqyA
 GAPOzbTyzf9mxLAjr3u1fqtE2Xq9FHjuKUDMVnDpHNNLJ2AKsFfQGo985cgBQ3xLrx
 nAi5Mdgsz7uI+WxLWk7el9ptCZl3PksdDOO4NmN985lSc1+HIugBUeUAwKlxe1N4XM
 uLMuzqtSzrwppR/1tWM5eKbCPVgfgx0YQg/kTWFlBKg8dSHEyvX+l2kIqfKSvN+aLr
 8eUk53LZPR5TQ==
Message-ID: <sashiko-outbox-273353@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/amdgpu: Print mes_dbgext at firmware level
To: "Yongqiang Sun" <Yongqiang.Sun@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261216153225.411246-1-Yongqiang.Sun@amd.com>
References: <20261216153225.411246-1-Yongqiang.Sun@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 15:42:53 +0000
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] drm/amdgpu: mes_dbgext_process_zone() discards filtered logs
  past zh->rptr
- [Medium] drm/amdgpu: mes_dbgext_print_item() dev_printk_emit() drops
  device prefix
- [Low] drm/amdgpu: mes_dbgext_print_item() omits space after XCC/pipe
  prefix
- [Low] drm/amdgpu: amdgpu_debugfs_mes_dbgext_loglevel_write() ignores
  strim() return
--

commit f529370fddebe1b35c723d1b4228132e805fb899
Author: Yongqiang Sun <Yongqiang.Sun@amd.com>

drm/amdgpu: Print mes_dbgext at firmware level

This commit reads the kernel log level encoded in byte 7 of mes_dbgext
item headers, emits text items at that severity via dev_printk_emit(),
and adds an amdgpu_mes_dbgext_loglevel debugfs threshold defaulting to
LOGLEVEL_ERR.

> The firmware still writes every level into
> the buffer, so raising the threshold shows lines that were already
> logged.

[Severity: Medium]
Does raising the threshold actually show lines that were already logged?

mes_dbgext_print_item() returns early for items below dbgext_loglevel,
and mes_dbgext_process_zone() still advances rptr and commits zh->rptr.
Updating amdgpu_mes_dbgext_loglevel only affects future drains, so
previously logged lines are permanently discarded.

With dbgext_loglevel hardcoded to LOGLEVEL_ERR in amdgpu_mes_init() and
no boot-time override, boot-time messages below err (including regular
MES_DBGEXT_MSG lines on older firmware) are lost before debugfs is
writable when mes_dbgext starts at boot (for example on MES 12.1).

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_mes.c b/drivers/gpu/drm/am=
d/amdgpu/amdgpu_mes.c
> index 27d6371d8d791..49418b398137c 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_mes.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_mes.c

[ ... ]

> @@ -1451,17 +1487,8 @@ static void mes_dbgext_print_item(struct amdgpu_de=
vice *adev, int xcc,
>  	else if (adev->mes.dbgext_num_xcc > 1)
>  		snprintf(pfx, sizeof(pfx), "(%d)", xcc);
> =20
> -	switch (type) {
> -	case MES_DBGEXT_MSG_ASSERT:
> -		dev_err(adev->dev, "[mes_dbgext] %s ASSERT %s\n", pfx, text);
> -		break;
> -	case MES_DBGEXT_MSG:
> -		dev_info(adev->dev, "[mes_dbgext] %s %s\n", pfx, text);
> -		break;
> -	default:
> -		dev_warn(adev->dev, "[mes_dbgext] %s %s\n", pfx, text);
> -		break;
> -	}
> +	dev_printk_emit(level, adev->dev, "[mes_dbgext] %s%s%s\n", pfx,
> +			type =3D=3D MES_DBGEXT_MSG_ASSERT ? "ASSERT " : "", text);
>  }

[Severity: Medium]
Does calling dev_printk_emit() directly drop the driver and device name
prefix from every mes_dbgext dmesg line?

__dev_printk() prepends dev_driver_string(dev) and dev_name(dev),
whereas dev_printk_emit() emits the format string verbatim.  This makes
multi-GPU logs ambiguous and breaks log filters expecting standard dev_*
prefixes; using dev_printk() with a KERN_* level string preserves it.

[Severity: Low]
Does the format string "[mes_dbgext] %s%s%s\n" omit a space after pfx
when pfx is non-empty?

On multi-XCC or multi-pipe MES configurations, pfx is formatted as
"(%d,%s)" or "(%d)" without a trailing space, so it is concatenated
directly onto "ASSERT " or text (for example, "[mes_dbgext] (0,0)text").

[ ... ]

> +static ssize_t amdgpu_debugfs_mes_dbgext_loglevel_write(struct file *fil=
e,
> +							const char __user *ubuf,
> +							size_t count,
> +							loff_t *ppos)
> +{
> +	struct amdgpu_device *adev =3D
> +		((struct seq_file *)file->private_data)->private;
> +	char buf[16];
> +	u32 level;
> +	int r;
> +
> +	if (!count || count >=3D sizeof(buf))
> +		return -EINVAL;
> +	if (copy_from_user(buf, ubuf, count))
> +		return -EFAULT;
> +	buf[count] =3D '\0';
> +
> +	r =3D kstrtouint(strim(buf), 0, &level);
> +	if (r) {
> +		/* dmesg spells the level "warn"; accept the kernel name too. */
> +		if (!strcmp(buf, "warning"))
> +			strscpy(buf, "warn", sizeof(buf));
> +		r =3D sysfs_match_string(mes_dbgext_loglevel_names, buf);
> +		if (r < 0)
> +			return -EINVAL;
> +		level =3D r;
> +	}

[Severity: Low]
Does discarding the return value of strim(buf) cause symbolic loglevel
names with leading whitespace to be rejected with -EINVAL?

strim() only skips leading spaces via its returned pointer, not in place,
so strcmp() and sysfs_match_string() see the untrimmed buf.  Writing
" err\n" fails while " 3\n" succeeds; saving char *s =3D strim(buf) and
using s for all three calls fixes this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216153225.4112=
46-1-Yongqiang.Sun@amd.com?part=3D1
