Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18583606A31D
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 03:37:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oNszIQym
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id ABF6610F98C;
	Wed,  9 Dec 2026 03:37:53 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3DC4110F98C;
 Wed,  9 Dec 2026 03:37:47 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 084E244D50;
 Wed,  9 Dec 2026 03:37:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C4B591F00936;
 Wed,  9 Dec 2026 03:37:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796787466;
 bh=/kTC2vD2KcLWsGYLjD/nlKiVBwOaUykW5sdxkRn5oMo=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=oNszIQym8ujQuv6TkGBDSoKjNdbMLoyCZZCvwbZs+GAxKnFrnmZMWi2N02/kIu5FM
 DUYUYWL4cd4ppTwp2iARGkusEJ2XPLalnnCKzx4//AGQ/PKaoeJfUmZNKJtsdmOmbC
 14DqfulshGAeXZTTsw0YE2S82SLPZsMGRLZS9XlaYrYEim9PteqaHbuE9S/9SmYOeb
 zT/Rfshu4PxFJHmFX6zHI1nPOy3WO9j6hV9VD4/Z/NWHdniEYM/wWnAX3Etc9CugfP
 q4wyMqFNwTxC1MX5EB9MD3U0h/PPqum+WRgyj2P/4TXZL5GVygLRPD91H1aq/SrXX7
 DId3e6Qcyizgg==
Message-ID: <sashiko-outbox-257978@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/amd/display: Free ILR write buffer on early returns
To: "Yi Lu" <cod2643377464@163.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261209032913.424-1-cod2643377464@163.com>
References: <20261209032913.424-1-cod2643377464@163.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 03:37:46 +0000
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] drm/amd/display: Fixes trailer cites 70487a99eeff instead of
  e121ccca8a4a
- [Low] drm/amd/display: free wr_buf right after parsing in
  edp_ilr_write()
--

commit dcf23e4a85f2b3b7b6f2117466cb209caa4627bd
Author: Yi Lu <amatri@whu.edu.cn>

> drm/amd/display: Free ILR write buffer on early returns
>
> edp_ilr_write() allocates a 40-byte heap buffer (wr_buf) to parse
> userspace input written to the eDP ILR debugfs node. Two subsequent
> early return paths forget to free wr_buf: when reading DPCD fails, and
> when the sink has a DPCD revision below 1.3 or reports a zero link rate
> entry. Writing to the debugfs node on a pre-DP 1.3 panel or when DPCD
> access fails therefore leaks 40 bytes per write.
>
> Free wr_buf before returning on both paths.
>
> Found by static analysis and compile-tested with CONFIG_DRM_AMDGPU=3Dm,
> CONFIG_DRM_AMD_DC=3Dy, and CONFIG_DEBUG_FS=3Dy.
>
> Fixes: 70487a99eeff ("drm/amd/display: Add debugfs entry for ILR")
> Cc: stable@vger.kernel.org
> Reported-by: Jing Chen <chenjing@whu.edu.cn>
> Reported-by: Cong Wu <cnacwu@whu.edu.cn>
> Reported-by: Ruichao Liang <ruichao.liang@ntu.edu.sg>
> Signed-off-by: Yi Lu <amatri@whu.edu.cn>

[Severity: Low]
Does the Fixes tag point to the right commit?  Commit 70487a99eeff
("drm/amd/display: Add debugfs entry for ILR") freed wr_buf on every
return path and did not have either of these early returns.  Both
leaking returns were introduced by commit e121ccca8a4a
("drm/amd/display: Fix IGT ILR link training failure on Replay panel").

With Cc: stable@vger.kernel.org present, citing the 2021 commit will
misdirect stable backport automation to older trees where the code does
not exist.  Should this be:

  Fixes: e121ccca8a4a ("drm/amd/display: Fix IGT ILR link training failure =
on Replay panel")

> diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_debugfs.c b/=
drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_debugfs.c
> index dc7d5c19eb6c9..61d3b5d481e96 100644
> --- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_debugfs.c
> +++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_debugfs.c
> @@ -3888,12 +3888,15 @@ static ssize_t edp_ilr_write(struct file *f, cons=
t char __user *buf,
>  	}
> =20
>  	if (!dm_helpers_dp_read_dpcd(link->ctx, link, DP_SUPPORTED_LINK_RATES,
> -		supported_link_rates, sizeof(supported_link_rates)))
> +		supported_link_rates, sizeof(supported_link_rates))) {
> +		kfree(wr_buf);
>  		return -EINVAL;
> +	}
> =20
>  	dpcd_rev =3D link->dpcd_caps.dpcd_rev.raw;
>  	if (dpcd_rev < DP_DPCD_REV_13 ||
>  		(supported_link_rates[entry + 1] =3D=3D 0 && supported_link_rates[entr=
y] =3D=3D 0)) {
> +		kfree(wr_buf);
>  		return size;
>  	}

[Severity: Low]
Instead of adding more kfree(wr_buf) calls on each early return, can
wr_buf be freed once right after parse_write_buffer_into_params()
returns?

wr_buf is not accessed anywhere after parsing, yet it stays allocated
across DPCD AUX I/O and adev->dm.dc_lock with six separate kfree(wr_buf)
sites.  Freeing it right after parse_write_buffer_into_params() (as
trigger_hotplug() in the same file does) removes five redundant kfree()
calls and prevents future early returns from leaking it again.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209032913.424-=
1-cod2643377464@163.com?part=3D1
