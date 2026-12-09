Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 748D0606A31D
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 19:47:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jagnFRAA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 149C8112627;
	Wed,  9 Dec 2026 19:47:51 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CC85011263C
 for <amd-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 19:47:44 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 0E5A56142F;
 Wed,  9 Dec 2026 19:47:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A91411F00A07;
 Wed,  9 Dec 2026 19:47:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796845663;
 bh=vyycQ+6jIwwK8RFuoIX/IDZhv0XKdjr5YLGexoR93Ao=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=jagnFRAAw8JfkLvAF35JKI3M2eTpIMYuYMoefX3Sky0SWm8VOqbLhv5F7AEgKF5v3
 sD9thMXIP2p0/hDPOTst2Qgktq0MRUhfRglf+iPF/lc6nrQwTUqh1DUcBbgZGO3vFE
 B7Ph8arPjvA1LIY3Sp1Uoe0sFmzaDX+xZMktU0/unJNihbFBTmGTx32iG8a1eb57O0
 zCumuA4a1kClamHZyZhoHn8Cji1l9h6SiFKN8jL70d+UzAFh4tq6GnfSIbiZIP3pNE
 xCRSAxV/2ftpu66ZZoEWlAQiTUPNGe7V5Hnr2uragY3A/JMPRpW5SjRBcNheFZ4ZXP
 0+M8+D2JNc3rQ==
Message-ID: <sashiko-outbox-259549@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 46/52] drm/amd/display: Update cable ID precedence to
 match spec
To: ivan.lipski@amd.com, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261209190716.1867917-47-ivan.lipski@amd.com>
References: <20261209190716.1867917-1-ivan.lipski@amd.com>
 <20261209190716.1867917-47-ivan.lipski@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 19:47:43 +0000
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
- [Low] drm/amd/display: get_usbc_cable_id() accepts reserved CABLE_TYPE
  values
- [Low] drm/amd/display: missing Fixes trailers for bug-fix commit
--

commit 34458b678e0b794678ffcfca130c933f7df4db00
Author: Michael Strauss <michael.strauss@amd.com>

> drm/amd/display: Update cable ID precedence to match spec
>
> [WHY]
> retrieve_cable_id() took the minimum of the UHBR caps in DPCD 02217h and
> the USB-C cable ID from DMUB. DPAM v2.1b section 5.3.2 resolves conflicti=
ng
> cable attributes by precedence, with USB PD information above the DPCD
> registers (Table 5-15), and DP v2.1b Table 5-22 marks 02217h "don't care"
> for a USB-C DPTX on a USB-C-to-DP cable. A DPRX that left 02217h at 00h
> therefore discarded valid USB-C cable caps.
>
> A cable ID that reports neither a cable type nor UHBR support is treated
> as ambiguous and UHBR stays allowed, since some UHBR-capable displays
> report 00h in 02217h. Those displays have only been seen to report all or
> nothing: 00h, or valid caps for both the link rate and the cable type. A
> cable ID with a known cable type but no UHBR caps is therefore a valid
> non-UHBR report, yet it was also treated as ambiguous, so a non-UHBR
> USB-C cable trained at UHBR20.
>
> [HOW]
> On a USB-C DPTX, use the DMUB cable ID when DMUB returns one with a cable
> type. Otherwise, log it and fall back to 02217h. 02217h is still read
> first, as the spec requires the DPTX to read it before writing 00110h.
> Remove intersect_cable_id(), and add enum dp_cable_type with the Cable
> Type values taken directly from the DPCD 02217h definition in DP v2.1b
> Table 2-260, treating the reserved types as unknown.
>
> Keep get_cable_max_link_rate() returning unknown for a cable ID without
> UHBR caps. Such a cable ID is ambiguous when it also has no cable type,
> and UHBR stays allowed. Otherwise, as driver policy, dp_get_max_link_cap()
> blocks UHBR rates. DPAM v2.1b section 2.3 requires cables that support
> UHBR10 or higher to declare it.
>
> Cc: Wenjing Liu <wenjing.liu@amd.com>
> Signed-off-by: Michael Strauss <michael.strauss@amd.com>
> Signed-off-by: Ivan Lipski <ivan.lipski@amd.com>

[Severity: Low]
This fixes two bugs in cable ID handling.  Should this include Fixes tags
for the commits that introduced them?

  Fixes: c595fb05e392 ("drm/amd/display: add cable ID support for usb c con=
nector")
  Fixes: 5abb360ba74f ("drm/amd/display: Consider dp cable id only when dat=
a is non zero")

[ ... ]

> diff --git a/drivers/gpu/drm/amd/display/dc/link/protocols/link_dp_capabi=
lity.c b/drivers/gpu/drm/amd/display/dc/link/protocols/link_dp_capability.c
> index 74954702c5a90..e9ac5f154e79e 100644
> --- a/drivers/gpu/drm/amd/display/dc/link/protocols/link_dp_capability.c
> +++ b/drivers/gpu/drm/amd/display/dc/link/protocols/link_dp_capability.c

[ ... ]

> @@ -1534,21 +1520,31 @@ static bool get_usbc_cable_id(struct dc_link *lin=
k, union dp_cable_id *cable_id)
>  			cmd.cable_id.header.ret_status =3D=3D 1) {
>  		cable_id->raw =3D cmd.cable_id.data.output_raw;
>  		DC_LOG_DC("usbc_cable_id =3D %d.\n", cable_id->raw);
> +
> +		/* Every PD cable report has a cable type; a reply without one carries=
 no cable data */
> +		if (cable_id->bits.CABLE_TYPE !=3D DP_CABLE_TYPE_UNKNOWN)
> +			return true;
>  	}
> -	return cmd.cable_id.header.ret_status =3D=3D 1;
> +
> +	DC_LOG_DC("%s: no valid USB-C cable ID from DMUB, using DPCD 02217h\n",=
 __func__);
> +	return false;
>  }
> =20
>  static void retrieve_cable_id(struct dc_link *link)
>  {
>  	union dp_cable_id usbc_cable_id =3D {0};
> =20
> +	/* The DPTX reads 02217h before writing 00110h, even when USB PD provid=
es the cable ID */
>  	link->dpcd_caps.cable_id.raw =3D 0;
>  	core_link_read_dpcd(link, DP_CABLE_ATTRIBUTES_UPDATED_BY_DPRX,
>  			&link->dpcd_caps.cable_id.raw, sizeof(uint8_t));
> =20
> +	/* USB PD cable attributes take precedence over 02217h (DPAM v2.1b Tabl=
e 5-15) */
>  	if (get_usbc_cable_id(link, &usbc_cable_id))
> -		link->dpcd_caps.cable_id =3D intersect_cable_id(
> -				&link->dpcd_caps.cable_id, &usbc_cable_id);
> +		link->dpcd_caps.cable_id =3D usbc_cable_id;
> +
> +	if (link->dpcd_caps.cable_id.bits.CABLE_TYPE > DP_CABLE_TYPE_MAX)
> +		link->dpcd_caps.cable_id.bits.CABLE_TYPE =3D DP_CABLE_TYPE_UNKNOWN;
>  }

[Severity: Low]
Can get_usbc_cable_id() accept reserved 3-bit CABLE_TYPE values (4..7)
from DMUB and discard a valid DPCD 02217h report?

get_usbc_cable_id() only checks !=3D DP_CABLE_TYPE_UNKNOWN, so a reserved
value returns true and retrieve_cable_id() overwrites cable_id before
clamping CABLE_TYPE > DP_CABLE_TYPE_MAX to DP_CABLE_TYPE_UNKNOWN.

When that DMUB reply has no UHBR bits set, valid DPCD 02217h data is
replaced with an ambiguous 00h report, leaving UHBR unblocked in
dp_get_max_link_cap().  Checking cable_id->bits.CABLE_TYPE <=3D
DP_CABLE_TYPE_MAX in get_usbc_cable_id() would fall back to DPCD 02217h.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209190716.1867=
917-1-ivan.lipski@amd.com?part=3D46
