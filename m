Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D74DB606A31D
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 19:27:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J7M88+8y
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6365B1125F9;
	Wed,  9 Dec 2026 19:27:41 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2E9D51125F9
 for <amd-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 19:27:35 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id A7BD162765;
 Wed,  9 Dec 2026 19:27:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3E0351F00936;
 Wed,  9 Dec 2026 19:27:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796844454;
 bh=de1qxYiJ7ykgl6ew9Iplx1Y8SiAe1x32w2mTGXQTRww=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=J7M88+8yoAvyjMsb8ffHhzbaLtPEjIWuAQPnDz/iE6ZH+ofimv7F3hWNX0j9LQ43/
 Lxk+jSKWwwzjpEYtWi+OgHbDdVjPumqUDWQp1IN9EeduR5kOc72jXRVc9BCrefHlyw
 FSMbQSL6nZWOjUwRL5QyuqJKl0+j4l+s+kiVeybX9L8RitATH7rEJCix2Z66L2dLc8
 UU9IL8WZwogPZG6EFTVkWG+zgejnISuiTa5aWp96HLDmDV9vlI4fYWZKNura1bP+B5
 W5/OLgNibynLPU9vrLsXvaz0goFJmUi+ml8TfWDLixEBHLDqNeO57cvrQL5cZPidiU
 zrkQz3AZHAwIw==
Message-ID: <sashiko-outbox-259473@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 07/52] drm/amd/display: Terminate the debugfs write buffer
To: ivan.lipski@amd.com, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261209190716.1867917-8-ivan.lipski@amd.com>
References: <20261209190716.1867917-1-ivan.lipski@amd.com>
 <20261209190716.1867917-8-ivan.lipski@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 19:27:33 +0000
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/amd/display: duplicated +1 wr_buf contract across 12 debugfs
  write callers
--

commit 0d65f11ccab9e241041f6c703f01d53e2a5e1233
Author: Tom Chung <chiahsuan.chung@amd.com>

drm/amd/display: Terminate the debugfs write buffer

This commit allocates one extra zeroed byte for wr_buf at each of the
twelve debugfs write handlers that call parse_write_buffer_into_params()
so that strsep() sees a null terminator.

> diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_debugfs.c b/=
drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_debugfs.c
> index 7f791288ea766..e4740c3fe41bf 100644
> --- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_debugfs.c
> +++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_debugfs.c
> @@ -270,7 +270,7 @@ static ssize_t dp_link_settings_write(struct file *f,=
 const char __user *buf,
>  	if (size =3D=3D 0)
>  		return -EINVAL;
> =20
> -	wr_buf =3D kcalloc(wr_buf_size, sizeof(char), GFP_KERNEL);
> +	wr_buf =3D kcalloc(wr_buf_size + 1, sizeof(char), GFP_KERNEL);
>  	if (!wr_buf)
>  		return -ENOSPC;

[Severity: Low]
Would it be cleaner to handle null termination inside
parse_write_buffer_into_params() instead of duplicating the +1 allocation
across all twelve callers?

Right now parse_write_buffer_into_params() relies on an undocumented
contract that callers provide wr_buf_size + 1 zeroed bytes while passing
wr_buf_size, so a future caller that allocates wr_buf_size bytes or skips
zeroing will reintroduce the out-of-bounds strsep() access.

None of the callers use wr_buf after parse_write_buffer_into_params()
returns, so allocating and freeing the scratch buffer inside the helper
would enforce termination in one place and remove the duplication.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209190716.1867=
917-1-ivan.lipski@amd.com?part=3D7
