Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D61F7606A684
	for <amd-gfx@archiver.kernel.org>; Tue, 22 Dec 2026 22:49:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DzqbyhB3
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6445710F0D1;
	Tue, 22 Dec 2026 22:49:20 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5C70710F0E1
 for <amd-gfx@lists.freedesktop.org>; Tue, 22 Dec 2026 22:49:14 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 5956B6117C;
 Tue, 22 Dec 2026 22:49:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F18631F000D9;
 Tue, 22 Dec 2026 22:49:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797979753;
 bh=O/8dnu5BeQksPHumjEyZo/rRulKr/Ynt5ZSJ7U+cHag=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=DzqbyhB3uwC0p/eNfJ4VDq92wgbT4jYhmJ4+qbMZ9tJyInWF7RN7SQhJkeFuTxhoE
 kFF5lY5ZPFq2UVX3TiA4cZTcklk1xLw4++7G9Oi0Ep+Ol5pFb6jMufpU5dTAS/JHSd
 t5IF2M617LVRoOmNQ7j4U91MEWHr8LWmZYOEpLofh3HA2V1ckvnmoFjh0r1GW3c4hy
 1vWOinzItPNTaWH6bEhtsH0r1BhkcPRtw2kAaiWO1gvjLZdabD+zZ+7ejv6ACVfVca
 zf2Zuuc1oytDYH2IwwzeS8SqR6eA+q02hGqZXgygOxKg3pdQ2rjXafImifwraj+I7Y
 mUa9faK4pMRPA==
Message-ID: <sashiko-outbox-285120@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/amd/display: Only apply a new CRTC regamma in a
 stream update
To: "Rodrigo Siqueira" <siqueira@igalia.com>
Cc: amd-gfx@lists.freedesktop.org
In-Reply-To: <20261222223422.1295414-1-siqueira@igalia.com>
References: <20261222223422.1295414-1-siqueira@igalia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 22:49:12 +0000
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/amd/display: commit message misstates out_tf_update struct
  location
--

commit 273115978e72ae484c4e9f3a7c33d12478a417b3
Author: Rodrigo Siqueira <siqueira@igalia.com>

drm/amd/display: Only apply a new CRTC regamma in a stream update

This commit stores the updated output transfer function in dm_crtc_state
when the old and new CRTC states share a dc_stream_state, avoiding
in-place updates to the shared stream before commit_tail runs.

> To address the issue where the stream is shared with the old state,
> build the output TF in a buffer owned by the new dm_crtc_state and pass
> it to DC through a new dc_stream_update field, out_tf_update, so DC
> applies it with the new CRTC state.

[Severity: Low]
Is this description of out_tf_update accurate?  The patch adds
out_tf_update to struct dm_crtc_state rather than struct
dc_stream_update, and amdgpu_dm_commit_planes() passes it to DC through
the existing dc_stream_update.out_transfer_func field.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222223422.1295=
414-1-siqueira@igalia.com?part=3D1
