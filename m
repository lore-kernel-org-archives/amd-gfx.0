Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C09F2606A31A
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 19:41:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cHr67Xrz
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5FC55112617;
	Wed,  9 Dec 2026 19:41:14 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4CD5E112617
 for <amd-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 19:41:08 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 354AB40E4D;
 Wed,  9 Dec 2026 19:41:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0722B1F0092B;
 Wed,  9 Dec 2026 19:41:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796845268;
 bh=myyfwkpXqiqoCqNiL/tzDk25v6rFb6y+kjcdRsb7mIM=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=cHr67Xrz5E5k+KDmpLkSMKPD1i0xHbuhaVmHAKJcBDypeuQbeyd/tJXgnN0jJuikj
 JjpEdKqgFr0eX3kj7MPNLmnIIutDVxXGhxaJtzL/GH8used7wds1qhm1JbYLPWWEBJ
 hh0mYOM2FB9nA99kg1UKQlH9iyY6kCLHnL+4ISi0Nwvu9YFb/0vtlaQyBO/6HnSuel
 KLjMOCRi+8Cwb2DkAesvE+i6mmAeyetlcQDZF+PRxhI7AEBjKkJwXvS9faXgJiMij1
 TLwWVnk9a1j5h/ZSy2g9nFKcJCTsJVgh5gMq4KguwXD4Tg9x9H5VQ0R6tM9vN5vRUH
 Sw/eZjtgw+Osw==
Message-ID: <sashiko-outbox-259524@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 02/52] drm/amd/display: Program ODM 2:1 with MPO in DC2
To: ivan.lipski@amd.com, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261209190716.1867917-3-ivan.lipski@amd.com>
References: <20261209190716.1867917-1-ivan.lipski@amd.com>
 <20261209190716.1867917-3-ivan.lipski@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 19:41:07 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] drm/amd/display: stale mpc_blend failure log message in
  dcn401_check_one_stream()
- [Low] drm/amd/display: unused state_facts.h include in
  dcn401_builder_internal.c
--

commit 7f8b8cee389cd0f7c4d306d0c9b1ee39f3e26f78
Author: Tony Cheng <tony.cheng@amd.com>

drm/amd/display: Program ODM 2:1 with MPO in DC2

This commit updates check_mpc_blend() in the dcn401 DC2 builder to allow
ODM 2:1 streams with one MPC bottom pipe per OPP head, up to four DPP
pipes total.

> diff --git a/drivers/gpu/drm/amd/display/dc/bls_builder/dcn401_builder_in=
ternal.c b/drivers/gpu/drm/amd/display/dc/bls_builder/dcn401_builder_intern=
al.c
> index cdfdefb50d67a..c6016d0ea07ad 100644
> --- a/drivers/gpu/drm/amd/display/dc/bls_builder/dcn401_builder_internal.c
> +++ b/drivers/gpu/drm/amd/display/dc/bls_builder/dcn401_builder_internal.c
> @@ -323,22 +323,34 @@ static bool check_odm_combine(const struct dc *dc,
>  	return count;
>  }
> =20
> +/*
> + * Each OPP head has the same number of bottom pipes, at most one, on it=
s OTG
> + * and OPP. The stream has at most DCN401_MAX_DPP_PIPES DPP pipes.
> + */
>  static bool check_mpc_blend(const struct dc *dc,
>  		const struct dc_state *state, unsigned int i)
>  {
> -	struct dc_state_facts facts;
> +	const struct pipe_ctx *opp_head =3D dcn401_otg_master(state,
> +			state->streams[i]);
> +	const struct pipe_ctx *pipe =3D NULL;
> +	unsigned int count =3D 0, per_opp_head =3D 0, total =3D 0;
> =20
>  	(void)dc;
> -	dc_state_facts_derive(state, &facts);
> -	/*
> -	 * At most one bottom pipe, on the master's OTG and OPP. A bottom pipe
> -	 * and ODM do not go together.
> -	 */
> -	return facts.global.blend_tree[i].dpp_pipe_count <=3D 2 &&
> -			facts.global.blend_tree[i].on_otg_master_blocks &&
> -			(facts.global.blend_tree[i].dpp_pipe_count =3D=3D 1 ||
> -			!dc_state_facts_any_pipe(&facts, (uint8_t)i,
> -			DC_TRAIT_MATCH(DC_PIPE_TRAIT_ODM, 0)));

[Severity: Low]
Can #include "state_facts/state_facts.h" be removed from
dcn401_builder_internal.c now?  check_mpc_blend() was the only user of
dc_state_facts in this file.

> +	for (; opp_head; opp_head =3D opp_head->next_odm_pipe) {
> +		count =3D 0;
> +		for (pipe =3D opp_head; pipe; pipe =3D pipe->bottom_pipe)
> +			if (!DCN401_SAME_INST(pipe->stream_res.tg,
> +					opp_head->stream_res.tg) ||
> +					!DCN401_SAME_INST(pipe->stream_res.opp,
> +					opp_head->stream_res.opp) ||
> +					++count > 2)
> +				return false;
> +		if (per_opp_head && count !=3D per_opp_head)
> +			return false;
> +		per_opp_head =3D count;
> +		total +=3D count;
> +	}
> +	return per_opp_head && total <=3D DCN401_MAX_DPP_PIPES;
>  }

[Severity: Low]
Should the mpc_blend failure message in dcn401_check_one_stream() be
updated to match?  It still logs "more than one bottom pipe, off the otg
or opp, or with odm", which reports a misleading reason when a topology
like ODM 3:1 with MPO is rejected.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209190716.1867=
917-1-ivan.lipski@amd.com?part=3D2
