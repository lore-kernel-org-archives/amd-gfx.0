Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77930606A31F
	for <amd-gfx@archiver.kernel.org>; Mon, 28 Dec 2026 17:28:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f22ukYG7
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 12D6910EFFF;
	Mon, 28 Dec 2026 17:28:16 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0905B10EFFF;
 Mon, 28 Dec 2026 17:28:10 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 79D266021E;
 Mon, 28 Dec 2026 17:28:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F28F91F000D9;
 Mon, 28 Dec 2026 17:28:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798478889;
 bh=5bB+xugt6KNGRBux1X8jfjD/sXsiegQ2Zfa3rqMmTRQ=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=f22ukYG7dJd74eHpsU1ZmIoM9x+LbZBulvpoxMsCpuCaN9g5IUCr7q66uSaaQtxwF
 hxnms8rsLYRfi2vmbN9bdd3P+K6gIr3pkH7ffHd2jVVmPckluDCSEC+UrLmy4LBhFy
 Wq8PFSpiHMCnY7YCiV1EZ/f6yfXlwYSPQ2oAwHqgACcqUk9bbnpUd+8Up0phRqhzN0
 h3H4S9KTfcW3zk1xJ3YVMiLMFH3h4cgPeaEQeFqpiTH573EymjEGx9/Nx+OFkr79gb
 QuzUTD+VCST6Et5ztn0jrwfGQps4BCBWUM6tmEh2rLL4D0FywwI21a6V0ussibXvKb
 VUKUziQ7l8OtQ==
Message-ID: <sashiko-outbox-290667@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v13 01/13] drm: add connector LUMINANCE property
To: =?utf-8?b?TWFyaW8gTGltb25jaWVsbG8gKEFNRCk=?= <superm1@kernel.org>
Cc: dri-devel@lists.freedesktop.org, amd-gfx@lists.freedesktop.org,
 intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org
In-Reply-To: <20261228-superm1-backlight-property-v13-1-ad85c77ae277@kernel.org>
References: <20261228-superm1-backlight-property-v13-0-ad85c77ae277@kernel.org>
 <20261228-superm1-backlight-property-v13-1-ad85c77ae277@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 28 Dec 2026 17:28:08 +0000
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
X-Spam-Status: No, score=-11.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/atomic-helper: set_luminance() skipped when attaching to
  SR-exiting CRTC
--

commit 9b1092dcac49ea88a866719604c9459230a73ae8
Author: Mario Limonciello <mario.limonciello@amd.com>

drm: add connector LUMINANCE property

This commit adds an atomic per-connector LUMINANCE range property and
connector helper callbacks to control relative panel luminance, sequenced
around display pipeline enable and disable in the atomic helpers.

> diff --git a/drivers/gpu/drm/drm_atomic_helper.c b/drivers/gpu/drm/drm_at=
omic_helper.c
> index ccfe3840d5052..b27e0fe16b145 100644
> --- a/drivers/gpu/drm/drm_atomic_helper.c
> +++ b/drivers/gpu/drm/drm_atomic_helper.c

[ ... ]

> +void drm_atomic_helper_commit_luminance_enables(struct drm_atomic_commit=
 *state)
> +{
> +	struct drm_connector_state *old_conn_state, *new_conn_state;
> +	struct drm_connector *connector;
> +	int i;
> +
> +	for_each_oldnew_connector_in_state(state, connector, old_conn_state,
> +					   new_conn_state, i) {
> +		const struct drm_connector_helper_funcs *funcs;
> +		struct drm_crtc_state *old_crtc_state, *new_crtc_state;
> +
> +		if (!connector->luminance_property || !new_conn_state->crtc)
> +			continue;
> +
> +		old_crtc_state =3D
> +			drm_atomic_get_old_crtc_state(state, new_conn_state->crtc);
> +		new_crtc_state =3D
> +			drm_atomic_get_new_crtc_state(state, new_conn_state->crtc);
> +		if (!new_crtc_state->active)
> +			continue;
> +
> +		if (old_conn_state->luminance =3D=3D new_conn_state->luminance &&
> +		    (!drm_atomic_crtc_needs_modeset(new_crtc_state) ||
> +		     old_crtc_state->self_refresh_active))
> +			continue;
> +
> +		funcs =3D connector->helper_private;
> +		if (funcs && funcs->set_luminance)
> +			funcs->set_luminance(new_conn_state);
> +	}
> +}

[Severity: Medium]
Can this skip funcs->set_luminance() when a connector is newly attached to
a CRTC that is exiting self refresh?

old_crtc_state is looked up from new_conn_state->crtc without checking
old_conn_state->crtc =3D=3D new_conn_state->crtc.  When an unbound connector
is attached to a CRTC exiting self refresh with an unchanged luminance,
set_luminance() is skipped and the panel stays dark.

Only skipping when old_conn_state->crtc =3D=3D new_conn_state->crtc &&
old_crtc_state->self_refresh_active avoids this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228-superm1-ba=
cklight-property-v13-0-ad85c77ae277@kernel.org?part=3D1
