Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A1AE606A332
	for <amd-gfx@archiver.kernel.org>; Fri, 18 Dec 2026 09:15:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nbz4TXJD
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AECB010E385;
	Fri, 18 Dec 2026 09:15:10 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5FD4610E385
 for <amd-gfx@lists.freedesktop.org>; Fri, 18 Dec 2026 09:15:04 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 6BD3A62350;
 Fri, 18 Dec 2026 09:15:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 115971F000D9;
 Fri, 18 Dec 2026 09:15:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797585303;
 bh=JHSpcSYd8twY/AS58Chj+KTQLzNtQD09zVTHldB8luI=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=nbz4TXJDyqhwadX4YhOLhOeb/LPLf2zTuWKc8lHozDEWVdwD4XGQU+eLdzsBiUVd+
 moq2NCGA5M+bOHQotvDvK05Mo0N3ljYQlXI/linqlklcZ7hXx0TRK7NqoPTUWM60hQ
 P+POFOhAsTrKyIeGd3ajDtozrygtTyk+FcIuD9WhFp1P1E0cnyX8cm8cpgkffRqVIh
 G8lxSRfLzX5nDEEpGq7x9Dsfa+zOQ5p6hp8sUFix0MQLIQqLwTTC2lBWHYTwDWUng1
 WtGRONT0cUKN+7Rx894142JRa51kmorITsxTk50nOidGk5MKwacAnrZSDQdH/rPRD1
 +dIYG507Hng5w==
Message-ID: <sashiko-outbox-277126@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] cpufreq/amd-pstate: Add EPP tuning value for 0x1a/0xdc
To: "Vishal Badole" <Vishal.Badole@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261218090023.496632-1-Vishal.Badole@amd.com>
References: <20261218090023.496632-1-Vishal.Badole@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 09:15:02 +0000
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] cpufreq/amd-pstate: epp_soc_zen6_dc zeroes performance_core
  EPP defaults
- [Medium] cpufreq/amd-pstate: aliased 0x1a/0xdc EPP bypasses
  performance policy guard
- [Low] cpufreq/amd-pstate: aliased 0x1a/0xdc EPP misreports dynamic
  profile names
--

commit 1eab3ca69b58ded69f47873d98b49d83946e43dc
Author: Vishal Badole <Vishal.Badole@amd.com>

cpufreq/amd-pstate: Add EPP tuning value for 0x1a/0xdc

This commit adds an EPP tuning table (epp_soc_zen6_dc) for AMD Family 0x1A
Model 0xDC SoCs and registers it in amd_pstate_epp_soc_ids[].

> diff --git a/drivers/cpufreq/amd-pstate.c b/drivers/cpufreq/amd-pstate.c
> index aafafddc68f44..c729e38b19235 100644
> --- a/drivers/cpufreq/amd-pstate.c
> +++ b/drivers/cpufreq/amd-pstate.c
> @@ -186,11 +186,27 @@ static const struct amd_pstate_epp_soc epp_soc_zen6=
_client __initconst =3D {
>  	},
>  };
> =20
> +static const struct amd_pstate_epp_soc epp_soc_zen6_dc __initconst =3D {
> +	.efficiency_core  =3D {
> +				.performance =3D 64,
> +				.balance_performance =3D 64,
> +				.balance_power =3D 64,
> +				.power =3D 115
> +	},
> +	.low_power_core  =3D {
> +				.performance =3D 64,
> +				.balance_performance =3D 64,
> +				.balance_power =3D 115,
> +				.power =3D 115,
> +	},
> +};

[Severity: Medium]
Does omitting .performance_core zero out the EPP defaults for
TOPO_CPU_TYPE_PERFORMANCE cores on 0x1a/0xdc?

amd_pstate_init_epp_values() unconditionally copies soc->performance_core
over epp_values[TOPO_CPU_TYPE_PERFORMANCE], clobbering the legacy defaults
with zeros.  On any 0x1a/0xdc SKU exposing performance cores, every named
preference then programs hardware EPP 0, disabling EPP power saving.

Either populate .performance_core explicitly or preserve the legacy
defaults in amd_pstate_init_epp_values() for omitted core types.

[Severity: Medium]
Can setting .performance equal to .balance_performance (64) bypass the
performance policy guard in store_energy_performance_preference()?

drivers/cpufreq/amd-pstate.c:store_energy_performance_preference() {
	...
	if (epp > 0 && epp !=3D values[EPP_INDEX_PERFORMANCE] &&
	    cpudata->policy =3D=3D CPUFREQ_POLICY_PERFORMANCE) {
		pr_debug("EPP cannot be set under performance policy\n");
		return -EBUSY;
	}
	...
}

Under CPUFREQ_POLICY_PERFORMANCE, only performance is advertised and
amd_pstate_epp_update_limit() forces hardware EPP to 0.  Writing
balance_performance resolves to 64, bypassing -EBUSY, programming EPP 64
to hardware, and caching a non-performance cpudata->epp_index.

Writing default also leaves cpudata->epp_index at EPP_INDEX_MAX with epp
equal to 64, so show_energy_performance_preference() matches
values[EPP_INDEX_PERFORMANCE] first and reports performance instead of
balance_performance.

[Severity: Low]
Will the aliased EPP values cause show_energy_performance_preference() to
misreport dynamic EPP profile names?

With cpudata->dynamic_epp set, show_energy_performance_preference() scans
values[] from EPP_INDEX_PERFORMANCE upward and prints the first match.
On DC power in PLATFORM_PROFILE_BALANCED, 64 matches performance first
and reports dynamic(profile:performance) instead of balance_performance.

Similarly, on low_power_core, PLATFORM_PROFILE_LOW_POWER (115) matches
balance_power first and reports dynamic(profile:balance_power) instead of
dynamic(profile:power).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218090023.4966=
32-1-Vishal.Badole@amd.com?part=3D1
