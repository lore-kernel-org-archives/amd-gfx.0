Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D2B5606A31D
	for <amd-gfx@archiver.kernel.org>; Fri, 11 Dec 2026 16:03:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=4ObXQQfm
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 299461134F3;
	Fri, 11 Dec 2026 16:03:20 +0000 (UTC)
Received: from CH5PR02CU005.outbound.protection.outlook.com
 (mail-northcentralusazon11012009.outbound.protection.outlook.com
 [40.107.200.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6D9DA10E9D8
 for <amd-gfx@lists.freedesktop.org>; Fri, 11 Dec 2026 16:03:13 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UbsPIG1KJWhdizzpMWhqNnFNb2p5nTJp3KiboqBwhicASY44TSzDd+jP0mw+lplk/hDErzaUvzrO3GRDkzVqvVH33PMN0/O87G1BTA5aKfaSbaz45CwBUWVulFkVk2O6frKhyjX7bWfpMutDbIBGkkRqWn1EPjEZxk6F/Gtnt6NjrhrppL1MQmgeHZMy73oZm98UWrt0sTXsoGL+t/7GraT0MAkSv+ReMqDJpISebK6qoP9Kf+H2YQ/+J9VgOm4vKtZwbaHeeyeKszo3cULiJZNmEYYRgGVO0TQdsJ2Iai22usgAx/vqFRjCdc4HwlVezlTcaQhHBM9wDHRwDoU+Ng==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=J/VS6d9PczvLvdtDIyHBOvlZtwDeHvjxeuYIRKhAAI0=;
 b=f69LBQDaKnwMQ67IS4DTQfxwBDhd7ZisvMPPvIrrwNnvTYS8Bud9WC7C1/69CN4HTMt4x3VK+BCMy67s/eUFEtCNiocnWTgXB9W7hSw2+YI9be8zqSza5l1oap84O9YlU4qtSJOsizuL1CgUx5iMU+VRLs9oB5M6BS/qYGTeB+DJUQhx2LP5Uyj9lHo4iNkcFS9CECeWqAf4mTTzracHv7u3hsluBy5dvBtkm2fuAWmzvZIPmaXpUxYbeCF/+6K9L2bjakc+P/BYjejalDs1Ls3XXsegxrWMH9ZC2zECtynPL+PmHAJ0AH4eNsDZuPjLyDp84cMcWmXwu6PqF/Z2fg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=J/VS6d9PczvLvdtDIyHBOvlZtwDeHvjxeuYIRKhAAI0=;
 b=4ObXQQfmn+7lGDZlgpDXMNITNLvTYkzeRCUlAkoTMdn8Akgsgz1O4fghLKW42T0/vk076DemGUgwfka3qV1wB1aWQRjuXGXK6JOl5U/VS4qXHEXt3WwIOrSTIbqIxLjuIIbA2ZhxWIAKQfz9Pi21AGRonaM3uyecIVIZSD7nzR4=
Received: from MN0PR12MB5978.namprd12.prod.outlook.com (2603:10b6:208:37d::10)
 by PH7PR12MB6418.namprd12.prod.outlook.com (2603:10b6:510:1fe::18)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 16:02:55 +0000
Received: from MN0PR12MB5978.namprd12.prod.outlook.com
 ([fe80::df7d:bdcf:b449:407b]) by MN0PR12MB5978.namprd12.prod.outlook.com
 ([fe80::df7d:bdcf:b449:407b%7]) with mapi id 15.21.0688.011; Fri, 11 Dec 2026
 16:02:55 +0000
From: "Dong, Ruijing" <Ruijing.Dong@amd.com>
To: "sashiko-reviews@lists.linux.dev" <sashiko-reviews@lists.linux.dev>
CC: "amd-gfx@lists.freedesktop.org" <amd-gfx@lists.freedesktop.org>
Subject: RE: [PATCH v3 1/9] drm/amd/pm: add NVE slice power control
Thread-Topic: [PATCH v3 1/9] drm/amd/pm: add NVE slice power control
Thread-Index: AQHdiNvKCi0vvalwV0WBwHwNYHv4HLdWrHYAgAFTHO8=
Date: Fri, 11 Dec 2026 16:02:55 +0000
Message-ID: <MN0PR12MB5978A76572949CCE92F5B17D95532@MN0PR12MB5978.namprd12.prod.outlook.com>
References: <20261210192156.2354487-1-ruijing.dong@amd.com>
 <20261210192156.2354487-2-ruijing.dong@amd.com>
 <sashiko-outbox-261953@kernel.org>
In-Reply-To: <sashiko-outbox-261953@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MN0PR12MB5978:EE_|PH7PR12MB6418:EE_
x-ms-office365-filtering-correlation-id: 12889e3e-c7b4-4880-7b22-08df57a037e3
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|366016|376014|18002099003|38070700021|22082099003|261022075727099003|56012099006|10067099003|261026121527099003|261026140227099003|261022105027099003|261022113327099003|261028144727099003|261009223027099003|11063799006|4143699003|13003099007|8096899003;
x-microsoft-antispam-message-info: ReAobQ7D2XNPbbOwzovk9AcFCj3RBIU4wnbLK3bwVkAs2DkpXi0kewzt/g5J+7rpqNVhEi3gTGia5avFK/nYRCIYSLUFxvzIJ+xm6rnuTzu3HefhBnsuiZFkI1TjgyJbBI9WoizfStOQe6rVLemIzFnAhBQ21qq8nCHJqh9LGMl+h+w9rCgR/IacflyEOH6sD+TTKimiNCMZCR7ltSshUUtK926WSQNpXmhiIBnhiY9tkKkFpBQ/30Aj8RHMaugUWBg/YoHQ5ODQ4nYEIUL0GhnH063KQWb9IThBTKo6l++mw3df8odpQK4LhswzmkMMvQ4fNyApsqODo5f3Xhztte1WWYDEnlW2g4Wn1EOAun/ZcN7gRvXs58YU4ODFfjq0Xpo+/yN3Edba/W0bTvPIvzDrCPITTRIcv0uZrErkmftOysE6F2UPDNzJ3QwoY4yXF8eO2gxL9pjshBxVUosdF48CAAXQo7b6AHZlGAwiYqgrJRH2xIToMtoeF24PMKxG6KHqUGvnzszPta2d8uvuMBoUOsHY7a5X+yu7EZLALQ1CtZxxRzCkTmEBfgyKuhqGvnV6u1Ii1OEUiIN350HbBYslJd6lVqxvLmr/rIvJHvNZP81B8t70mJLbUu2ZNm+3tiBf+pkQxyIGBBufAT212C6n3DP4pTrEYAo6HkUPfh0=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MN0PR12MB5978.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(18002099003)(38070700021)(22082099003)(261022075727099003)(56012099006)(10067099003)(261026121527099003)(261026140227099003)(261022105027099003)(261022113327099003)(261028144727099003)(261009223027099003)(11063799006)(4143699003)(13003099007)(8096899003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?2NzWIuE3R0VLyFJPOCbgXmVLPu7skSs/UponuCyRpY6CguBoxutCt8gvrAe9?=
 =?us-ascii?Q?4fDuOT8HTjaMTahuVvXyqqtDcraxbf0I02GDGz8TMHfQobaUt/hql62DaVqf?=
 =?us-ascii?Q?36pphVvkL1sbVSaIJ8lluAMAdeE2fUBJ9dy4o0AYX2dSQPscmPkyl1W0OuYv?=
 =?us-ascii?Q?8W1JrrmTGaJHdM1dtSPfgflVc+paxuBixAgeaa9l3TkIKf8Pj3Zk7gqyDFtI?=
 =?us-ascii?Q?caDL2wW1x9dFFeB1nMhvuhf2kF5GSyo0KqcHhr79i8HgC74xVgdScNccsbFJ?=
 =?us-ascii?Q?ShokTATpu1Gdn4KfcehigTCf5B9+6jqdHoRsAbkKqSTCqt/rTWifcDnoO4K3?=
 =?us-ascii?Q?o/yZ8/lcC148PL5RxLPGDJJ86fKTttI9PPdiU6y+GjgRWEVsc28kjW4LpZjk?=
 =?us-ascii?Q?siWJxJa4sWnIT070zzs+T/k+CituSqx+YmNXmXetYPEz23ZLv06IQi2xpvRj?=
 =?us-ascii?Q?F24JsIfBgdHqIBB56YGmj58E8jxdfVDhQfmoUngOnEsbxQtvruksIa6hNiR1?=
 =?us-ascii?Q?DADyPs+1XZUcJ9wxAn3k/SeeKLmeRszAaKwNBvT7Qq1N9Q/AjC8dUjAZMlY7?=
 =?us-ascii?Q?43jowUROrpsYlgliFfbUdM6+Z+3GnLDp2hTpcsE2qVJg02biv1nyzQk0nq2J?=
 =?us-ascii?Q?9idY+jjAE3Z7Lnq5HNyNBaYWssPUXnnp3JnbN1WlmuMhCFc59ZZULeaquNDT?=
 =?us-ascii?Q?/YkHixdsQ55LGQHo4RyuVE092wD4shsNQqJ7x+17ID+Vt2ohelA+wkYwGdKt?=
 =?us-ascii?Q?WA51g+0h6EyeY5KWC7t69DngUOaAJ/5uaMcvwY97U7PCD/Fpj2HTvf+ufTqV?=
 =?us-ascii?Q?R1cy49WfunDFMzEDxOLHFOI21YCYoYuCMyAZN9erh8W5FjLT7B7CGBdtSh+l?=
 =?us-ascii?Q?3bdNKT/8z1E9OEWkJ3khNhcr/+OsedimTnE9TWlWGqH3SAS3qxBmoqgJnwCR?=
 =?us-ascii?Q?07sKZorTQcCenu2f6QZsH3FfgxnsFnTy25JhA/bJn6e1yDmdJytLZMzm2bH6?=
 =?us-ascii?Q?WgUdAY8mRXd1JFSK0ua8Rc5NIfPCx4gENAby30O1U4NfK370Ed1UM/zkK5h1?=
 =?us-ascii?Q?VC+IclITJlIGUUI+M6mNcxPSC5Q5p8JZAYRWQLPsLLs88/T5VQFaH1sp0Fvt?=
 =?us-ascii?Q?6dNvTZxFSgGTVuMC0cmgyWSmrrJlgFW0FOX4OQUcPqAZm3LrojkMp95od7ni?=
 =?us-ascii?Q?GI2+TAJoJSOdTE1xSnWd7SPbdXJPNEj5ZdSoMtuvO/rP96+mf6wMmJDPdRjn?=
 =?us-ascii?Q?59jJazoEYpXQqZAWrJ8fwO9W+/dQ8+uq5CP5gaXUwV5bcpC69tZ0xah+7sR5?=
 =?us-ascii?Q?74ppHJXcBpEyrHQSqpnhI2RiAGA/XgSP5gH2CDPnYqYEBnq4yLc+FDtbfZDE?=
 =?us-ascii?Q?uejaTQLjSD/mZ2Uj6hFaTqbosXrFHCsBjR5m2q7u9ocm31on5CEdp3H5I863?=
 =?us-ascii?Q?7cQoLGpd5wRDieFsowx6VOYQnC9YWcJr/YMEg1rqcTpT6tC6NJtCQHs6vjTj?=
 =?us-ascii?Q?SA7ZrbghEZl9zF4FHTSQzK9ELweIbtukxetmRQqDkRLmE/1HuH7WKRAtHI/M?=
 =?us-ascii?Q?JC/Piywsvf5Sa/BJ4XdUdrif9+CDx1VLkchPFjmc00JCB+bMIs90TDU0GJDL?=
 =?us-ascii?Q?uNHFsnaJ6kI8uyv1udltholHn1/o9/TK7UAoHrPW4lWsxlEb/3Bg22h9mA1m?=
 =?us-ascii?Q?yBh9V+TSv0zFz1c8OFV+62ISAV84JXu0w+hrPIGgUu5QQRd+?=
Content-Type: multipart/alternative;
 boundary="_000_MN0PR12MB5978A76572949CCE92F5B17D95532MN0PR12MB5978namp_"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MN0PR12MB5978.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 12889e3e-c7b4-4880-7b22-08df57a037e3
X-MS-Exchange-CrossTenant-originalarrivaltime: 11 Dec 2026 16:02:55.3379 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: YG93Io75aE81PSGLmlJM71lKpjV8KWFGDDcHQZpJcUGX4+WU6koKFjlMGpBZAZkt
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB6418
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
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	HTML_MESSAGE,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--_000_MN0PR12MB5978A76572949CCE92F5B17D95532MN0PR12MB5978namp_
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable

Thanks for the review. Replies below.

> - [Medium] drm/amd/pm: race on smu->nve_slices between smu_resume() and p=
p_dpm_nveclk

Pre-existing for all pp_dpm_* files: smu_resume() re-reads the whole DPM
clock table without pm.mutex, and sysfs only checks amdgpu_in_reset().
The NVE table is filled from that table at the same point.

> - [Low] drm/amd/pm: smu_nve_set_soft_freq() desyncs limits on partial fai=
lure

Only after a PMFW message fails mid-way, and the write then fails. PMFW
resets the slice clocks at the next turn-on, and the idle gate turns the
slice off soon after the last job. The other clocks have no undo either.
Leaving it as is.

> - [Low] drm/amd/pm: smu_reset_nve_clk_limits() ignores NVE clock reset er=
rors

Intended. The level change is already done here, so we do not fail it for
this step.

> - [Low] drm/amd/pm: smu_nve_force_clk_levels() skips DPM_NVE check when s=
lice is off

The check could be done at write time, but this needs root, manual mode
and a PMFW with DPM_NVE disabled, and the turn-on warning reports it.
Leaving it as is.

> - [Low] drm/amd/pm: smu_hw_fini() rolls back partial NVE slice turn-off

This needs PMFW to fail the base slice turn-off at teardown. The base
slice is then still on with or without the undo; the undo only turns
ENC/DEC back on. Leaving it as is.

Thanks,
Ruijing
________________________________
From: sashiko-bot@kernel.org <sashiko-bot@kernel.org>
Sent: Thursday, 10 December 2026 19:46:04
To: Dong, Ruijing <Ruijing.Dong@amd.com>; amd-gfx@lists.freedesktop.org <am=
d-gfx@lists.freedesktop.org>
Subject: Re: [PATCH v3 1/9] drm/amd/pm: add NVE slice power control

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] drm/amd/pm: race on smu->nve_slices between smu_resume() and
  pp_dpm_nveclk
- [Low] drm/amd/pm: smu_nve_set_soft_freq() desyncs limits on partial
  failure
- [Low] drm/amd/pm: smu_reset_nve_clk_limits() ignores NVE clock reset
  errors
- [Low] drm/amd/pm: smu_nve_force_clk_levels() skips DPM_NVE check when
  slice is off
- [Low] drm/amd/pm: smu_hw_fini() rolls back partial NVE slice turn-off
--

commit a771c471a8c4c731bff8dd447f32ae650c3191e1
Author: Ruijing Dong <ruijing.dong@amd.com>

drm/amd/pm: add NVE slice power control

This patch adds amdgpu_dpm_set_nve_slices() to power NVE slices on and off,
along with pp_dpm_nveclk1..3 sysfs interfaces and SMU v15.0 helpers to
manage their soft clock limits.

[ ... ]

> diff --git a/drivers/gpu/drm/amd/pm/swsmu/amdgpu_smu.c b/drivers/gpu/drm/=
amd/pm/swsmu/amdgpu_smu.c
> index e679b95a3bf37..22a38700df419 100644
> --- a/drivers/gpu/drm/amd/pm/swsmu/amdgpu_smu.c
> +++ b/drivers/gpu/drm/amd/pm/swsmu/amdgpu_smu.c

[ ... ]

> @@ -2660,6 +2676,78 @@ static enum amd_dpm_forced_level smu_get_performan=
ce_level(void *handle)
>        return smu_dpm_ctx->dpm_level;
>  }
>
> +/* PMFW rejects a max below the current min. */
> +static int smu_nve_set_soft_freq(struct smu_context *smu, int slice,
> +                              uint32_t min_mhz, uint32_t max_mhz)
> +{
> +     const struct pptable_funcs *funcs =3D smu->ppt_funcs;
> +     uint32_t lowest =3D smu->nve_slices.table[slice].dpm_levels[0].valu=
e;
> +     int ret;
> +
> +     ret =3D funcs->set_nve_soft_min(smu, slice, lowest);
> +     if (ret)
> +             return ret;
> +
> +     ret =3D funcs->set_nve_soft_max(smu, slice, max_mhz);
> +     if (ret || min_mhz =3D=3D lowest)
> +             return ret;
> +
> +     return funcs->set_nve_soft_min(smu, slice, min_mhz);
> +}

[Severity: Low]
Can a failure in set_nve_soft_max() or the second set_nve_soft_min() leave
PMFW and nve->soft_min_mhz/soft_max_mhz out of sync?

When an active slice is first limited, if set_nve_soft_max() succeeds and t=
he
second set_nve_soft_min() fails, smu_nve_force_clk_levels() returns early
without updating nve->soft_max_mhz[slice].  Hardware stays clamped to max_m=
hz
while soft_max_mhz[slice] remains 0, so smu_reset_nve_clk_limits() will ski=
p
unclamping that slice when leaving manual DPM mode until the slice
power-cycles.

> +
> +static int smu_nve_force_clk_levels(struct smu_context *smu,
> +                                 enum smu_clk_type clk_type, uint32_t ma=
sk)
> +{

[ ... ]

> +     if (nve->on & BIT(slice)) {
> +             ret =3D smu_nve_set_soft_freq(smu, slice, min_mhz, max_mhz)=
;
> +             if (ret)
> +                     return ret;
> +     }
> +
> +     nve->soft_min_mhz[slice] =3D min_mhz;
> +     nve->soft_max_mhz[slice] =3D max_mhz;
> +
> +     return 0;
> +}

[Severity: Low]
Should this check SMU_FEATURE_DPM_NVE_BIT even when the slice is powered of=
f?

smu_v15_0_set_nve_soft_min() and smu_v15_0_set_nve_soft_max() only check
SMU_FEATURE_DPM_NVE_BIT when smu_nve_set_soft_freq() is called.  If DPM_NVE
is disabled in PMFW, writing pp_dpm_nveclk1..3 while a slice is off succeed=
s
and caches soft_min_mhz/soft_max_mhz, then every later smu_set_nve_slices()
turn-on fails to apply them and logs a warning.

> +
> +static void smu_reset_nve_clk_limits(struct smu_context *smu)
> +{
> +     struct smu_nve_slices *nve =3D &smu->nve_slices;
> +     int i;
> +
> +     for (i =3D 0; i < SMU_NVE_NUM_SLICES; i++) {
> +             if (!nve->soft_max_mhz[i])
> +                     continue;
> +             if (nve->table[i].count)
> +                     smu_nve_force_clk_levels(smu, SMU_NVECLK1 + nve->sl=
ot[i],
> +                                              GENMASK(nve->table[i].coun=
t - 1, 0));
> +             nve->soft_min_mhz[i] =3D 0;
> +             nve->soft_max_mhz[i] =3D 0;
> +     }
> +}

[Severity: Low]
Is it safe to ignore the return value of smu_nve_force_clk_levels() and
clear soft_min_mhz/soft_max_mhz here?

If widening an active slice fails in PMFW (for example with SMU_RESP_CMD_FA=
IL,
which smu_cmn does not log), smu_force_performance_level() still returns 0.
The slice stays clamped at the old manual limit until it power-cycles, and
clearing soft_max_mhz[i] prevents later mode changes from retrying.

[ ... ]

> @@ -4356,3 +4464,57 @@ int smu_reset_vcn(struct smu_context *smu, uint32_=
t inst_mask)

[ ... ]

> +     ret =3D smu->ppt_funcs->dpm_set_nve_slices(smu, send, on, mhz);
> +     if (ret) {
> +             dev_err(smu->adev->dev, "NVE slices %s 0x%x failed\n",
> +                     on ? "on" : "off", send);
> +             /* Undo a partial split turn-off. */
> +             if (!on && (send & ~nve->on))
> +                     smu_set_nve_slices(smu, send & ~nve->on, true);
> +             return ret;
> +     }

[Severity: Low]
Should this rollback be skipped when called from smu_hw_fini()?

During teardown, smu_hw_fini() calls smu_set_nve_slices() to turn off any
lingering slices right before disabling DPM and tearing down the SMU.  If a
split turn-off powers down ENC/DEC and then fails on BASE, this rollback
turns ENC/DEC back on and reapplies soft clock limits instead of leaving on=
ly
BASE powered.

[ ... ]

> diff --git a/drivers/gpu/drm/amd/pm/swsmu/smu15/smu_v15_0.c b/drivers/gpu=
/drm/amd/pm/swsmu/smu15/smu_v15_0.c
> index e7a74b7326397..8349145f1786c 100644
> --- a/drivers/gpu/drm/amd/pm/swsmu/smu15/smu_v15_0.c
> +++ b/drivers/gpu/drm/amd/pm/swsmu/smu15/smu_v15_0.c
> @@ -1508,3 +1508,89 @@ int smu_v15_0_disable_thermal_alert(struct smu_con=
text *smu)
>
>        return amdgpu_irq_put(smu->adev, &smu->irq_source, 0);
>  }
> +
> +/* @clk and @lvl are in PMFW clock order. */
> +void smu_v15_0_init_nve_slices(struct smu_context *smu,
> +                            const uint32_t * const clk[SMU_NVE_NUM_SLICE=
S],
> +                            const uint8_t lvl[SMU_NVE_NUM_SLICES],
> +                            uint8_t max_lvl,
> +                            const uint8_t slot[SMU_NVE_NUM_SLICES])
> +{
> +     struct smu_nve_slices *nve =3D &smu->nve_slices;
> +     int i, j;
> +
> +     for (i =3D 0; i < SMU_NVE_NUM_SLICES; i++) {
> +             struct smu_dpm_table *table =3D &nve->table[i];
> +             uint8_t s =3D slot[i];
> +
> +             nve->slot[i] =3D s;
> +             nve->start_mhz[i] =3D 0;
> +             memset(table, 0, sizeof(*table));
> +             if (!lvl[s] || lvl[s] > max_lvl || lvl[s] > SMU_MAX_DPM_LEV=
ELS)
> +                     continue;
> +
> +             nve->start_mhz[i] =3D clk[s][lvl[s] - 1];
> +             table->clk_type =3D SMU_NVECLK1 + s;
> +             table->count =3D lvl[s];
> +             for (j =3D 0; j < lvl[s]; j++) {
> +                     table->dpm_levels[j].value =3D clk[s][j];
> +                     table->dpm_levels[j].enabled =3D true;
> +             }
> +     }
> +}

[Severity: Medium]
Can smu_resume() during GPU reset race with pp_dpm_nveclk1..3 sysfs accesse=
s
on smu->nve_slices?

struct smu_nve_slices is documented as protected by adev->pm.mutex, which t=
he
sysfs handlers acquire, but amdgpu_pm_dev_state_check() only checks
amdgpu_in_reset() locklessly without taking adev->reset_domain->sem.  Durin=
g
GPU reset, smu_suspend() and smu_resume() hold reset_domain->sem without
adev->pm.mutex:

CPU0 (pp_dpm_nveclk write)        CPU1 (GPU reset)
amdgpu_pm_get_access()
  amdgpu_pm_dev_state_check()
  /* passes before reset starts */
amdgpu_dpm_force_clock_level()
  mutex_lock(&adev->pm.mutex)
                                  amdgpu_device_lock_reset_domain()
                                  smu_suspend()
                                  smu_resume()
                                    smu->nve_slices.on =3D 0
                                    ... -> smu_v15_0_init_nve_slices()
                                      memset(table, 0, sizeof(*table))
                                      table->count =3D lvl[s]
  smu_nve_force_clk_levels()
    min_mhz =3D dpm_levels[...].value  <-- reads 0 MHz before fill
                                      dpm_levels[j].value =3D clk[s][j]

Because table->count is written before dpm_levels[j].value is populated, a
concurrent sysfs write can read 0 MHz (sending 0 MHz to PMFW or caching it =
in
soft_min_mhz/soft_max_mhz) or issue SetSoftMinNve/SetSoftMaxNve during rese=
t,
and a concurrent sysfs read can report 0 MHz levels.

--
Sashiko AI review * https://sashiko.dev/#/patchset/20261210192156.2354487-1=
-ruijing.dong@amd.com?part=3D1

--_000_MN0PR12MB5978A76572949CCE92F5B17D95532MN0PR12MB5978namp_
Content-Type: text/html; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable

<html xmlns:v=3D"urn:schemas-microsoft-com:vml" xmlns:o=3D"urn:schemas-micr=
osoft-com:office:office" xmlns:w=3D"urn:schemas-microsoft-com:office:word" =
xmlns:m=3D"http://schemas.microsoft.com/office/2004/12/omml" xmlns=3D"http:=
//www.w3.org/TR/REC-html40">
<head>
<meta http-equiv=3D"Content-Type" content=3D"text/html; charset=3Dus-ascii"=
>
<meta name=3D"Generator" content=3D"Microsoft Word 15 (filtered medium)">
<!--[if !mso]><style>v\:* {behavior:url(#default#VML);}
o\:* {behavior:url(#default#VML);}
w\:* {behavior:url(#default#VML);}
.shape {behavior:url(#default#VML);}
</style><![endif]--><style><!--
/* Font Definitions */
@font-face
	{font-family:"Cambria Math";
	panose-1:2 4 5 3 5 4 6 3 2 4;}
@font-face
	{font-family:Calibri;
	panose-1:2 15 5 2 2 2 4 3 2 4;}
@font-face
	{font-family:Aptos;}
/* Style Definitions */
p.MsoNormal, li.MsoNormal, div.MsoNormal
	{margin:0in;
	font-size:12.0pt;
	font-family:"Aptos",sans-serif;}
a:link, span.MsoHyperlink
	{mso-style-priority:99;
	color:blue;
	text-decoration:underline;}
span.EmailStyle19
	{mso-style-type:personal-compose;
	font-family:"Times New Roman",serif;}
.MsoChpDefault
	{mso-style-type:export-only;
	font-size:10.0pt;
	mso-ligatures:none;}
@page WordSection1
	{size:8.5in 11.0in;
	margin:1.0in 1.0in 1.0in 1.0in;}
div.WordSection1
	{page:WordSection1;}
--></style><!--[if gte mso 9]><xml>
<o:shapedefaults v:ext=3D"edit" spidmax=3D"1026" />
</xml><![endif]--><!--[if gte mso 9]><xml>
<o:shapelayout v:ext=3D"edit">
<o:idmap v:ext=3D"edit" data=3D"1" />
</o:shapelayout></xml><![endif]-->
</head>
<body lang=3D"EN-US" link=3D"blue" vlink=3D"purple" style=3D"word-wrap:brea=
k-word">
<div class=3D"WordSection1">
<p class=3D"MsoNormal">Thanks for the review. Replies below.<br>
<br>
&gt; - [Medium] drm/amd/pm: race on smu-&gt;nve_slices between smu_resume()=
 and pp_dpm_nveclk<br>
<br>
Pre-existing for all pp_dpm_* files: smu_resume() re-reads the whole DPM<br=
>
clock table without pm.mutex, and sysfs only checks amdgpu_in_reset().<br>
The NVE table is filled from that table at the same point.<br>
<br>
&gt; - [Low] drm/amd/pm: smu_nve_set_soft_freq() desyncs limits on partial =
failure<br>
<br>
Only after a PMFW message fails mid-way, and the write then fails. PMFW<br>
resets the slice clocks at the next turn-on, and the idle gate turns the<br=
>
slice off soon after the last job. The other clocks have no undo either.<br=
>
Leaving it as is.<br>
<br>
&gt; - [Low] drm/amd/pm: smu_reset_nve_clk_limits() ignores NVE clock reset=
 errors<br>
<br>
Intended. The level change is already done here, so we do not fail it for<b=
r>
this step.<br>
<br>
&gt; - [Low] drm/amd/pm: smu_nve_force_clk_levels() skips DPM_NVE check whe=
n slice is off<br>
<br>
The check could be done at write time, but this needs root, manual mode<br>
and a PMFW with DPM_NVE disabled, and the turn-on warning reports it.<br>
Leaving it as is.<br>
<br>
&gt; - [Low] drm/amd/pm: smu_hw_fini() rolls back partial NVE slice turn-of=
f<br>
<br>
This needs PMFW to fail the base slice turn-off at teardown. The base<br>
slice is then still on with or without the undo; the undo only turns<br>
ENC/DEC back on. Leaving it as is.<br>
<br>
Thanks,<br>
Ruijing<o:p></o:p></p>
<div class=3D"MsoNormal" align=3D"center" style=3D"text-align:center">
<hr size=3D"2" width=3D"98%" align=3D"center">
</div>
<div id=3D"x_divRplyFwdMsg">
<p class=3D"MsoNormal"><b><span style=3D"font-size:11.0pt;font-family:&quot=
;Calibri&quot;,sans-serif;color:black">From:</span></b><span style=3D"font-=
size:11.0pt;font-family:&quot;Calibri&quot;,sans-serif;color:black"> sashik=
o-bot@kernel.org &lt;sashiko-bot@kernel.org&gt;<br>
<b>Sent:</b> Thursday, 10 December 2026 19:46:04<br>
<b>To:</b> Dong, Ruijing &lt;Ruijing.Dong@amd.com&gt;; amd-gfx@lists.freede=
sktop.org &lt;amd-gfx@lists.freedesktop.org&gt;<br>
<b>Subject:</b> Re: [PATCH v3 1/9] drm/amd/pm: add NVE slice power control<=
/span><o:p></o:p></p>
<p class=3D"MsoNormal">&nbsp;<o:p></o:p></p>
</div>
<p class=3D"MsoNormal"><span style=3D"font-size:11.0pt">Thank you for your =
contribution! Sashiko AI review found 5 potential<br>
issues to consider:<br>
- [Medium] drm/amd/pm: race on smu-&gt;nve_slices between smu_resume() and<=
br>
&nbsp; pp_dpm_nveclk<br>
- [Low] drm/amd/pm: smu_nve_set_soft_freq() desyncs limits on partial<br>
&nbsp; failure<br>
- [Low] drm/amd/pm: smu_reset_nve_clk_limits() ignores NVE clock reset<br>
&nbsp; errors<br>
- [Low] drm/amd/pm: smu_nve_force_clk_levels() skips DPM_NVE check when<br>
&nbsp; slice is off<br>
- [Low] drm/amd/pm: smu_hw_fini() rolls back partial NVE slice turn-off<br>
--<br>
<br>
commit a771c471a8c4c731bff8dd447f32ae650c3191e1<br>
Author: Ruijing Dong &lt;ruijing.dong@amd.com&gt;<br>
<br>
drm/amd/pm: add NVE slice power control<br>
<br>
This patch adds amdgpu_dpm_set_nve_slices() to power NVE slices on and off,=
<br>
along with pp_dpm_nveclk1..3 sysfs interfaces and SMU v15.0 helpers to<br>
manage their soft clock limits.<br>
<br>
[ ... ]<br>
<br>
&gt; diff --git a/drivers/gpu/drm/amd/pm/swsmu/amdgpu_smu.c b/drivers/gpu/d=
rm/amd/pm/swsmu/amdgpu_smu.c<br>
&gt; index e679b95a3bf37..22a38700df419 100644<br>
&gt; --- a/drivers/gpu/drm/amd/pm/swsmu/amdgpu_smu.c<br>
&gt; +++ b/drivers/gpu/drm/amd/pm/swsmu/amdgpu_smu.c<br>
<br>
[ ... ]<br>
<br>
&gt; @@ -2660,6 +2676,78 @@ static enum amd_dpm_forced_level smu_get_perfor=
mance_level(void *handle)<br>
&gt;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; return smu_dpm_ctx-&gt;dpm_l=
evel;<br>
&gt;&nbsp; }<br>
&gt;&nbsp; <br>
&gt; +/* PMFW rejects a max below the current min. */<br>
&gt; +static int smu_nve_set_soft_freq(struct smu_context *smu, int slice,<=
br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; uint32_t min_mhz, uint32_t max_mhz)<br>
&gt; +{<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; const struct pptable_funcs *funcs =3D smu-&g=
t;ppt_funcs;<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; uint32_t lowest =3D smu-&gt;nve_slices.table=
[slice].dpm_levels[0].value;<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; int ret;<br>
&gt; +<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; ret =3D funcs-&gt;set_nve_soft_min(smu, slic=
e, lowest);<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; if (ret)<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp; return ret;<br>
&gt; +<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; ret =3D funcs-&gt;set_nve_soft_max(smu, slic=
e, max_mhz);<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; if (ret || min_mhz =3D=3D lowest)<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp; return ret;<br>
&gt; +<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; return funcs-&gt;set_nve_soft_min(smu, slice=
, min_mhz);<br>
&gt; +}<br>
<br>
[Severity: Low]<br>
Can a failure in set_nve_soft_max() or the second set_nve_soft_min() leave<=
br>
PMFW and nve-&gt;soft_min_mhz/soft_max_mhz out of sync?<br>
<br>
When an active slice is first limited, if set_nve_soft_max() succeeds and t=
he<br>
second set_nve_soft_min() fails, smu_nve_force_clk_levels() returns early<b=
r>
without updating nve-&gt;soft_max_mhz[slice].&nbsp; Hardware stays clamped =
to max_mhz<br>
while soft_max_mhz[slice] remains 0, so smu_reset_nve_clk_limits() will ski=
p<br>
unclamping that slice when leaving manual DPM mode until the slice<br>
power-cycles.<br>
<br>
&gt; +<br>
&gt; +static int smu_nve_force_clk_levels(struct smu_context *smu,<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; enum smu_clk_type clk_type=
, uint32_t mask)<br>
&gt; +{<br>
<br>
[ ... ]<br>
<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; if (nve-&gt;on &amp; BIT(slice)) {<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp; ret =3D smu_nve_set_soft_freq(smu, slice, min_mhz, max_mhz);<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp; if (ret)<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; return ret;<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; }<br>
&gt; +<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; nve-&gt;soft_min_mhz[slice] =3D min_mhz;<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; nve-&gt;soft_max_mhz[slice] =3D max_mhz;<br>
&gt; +<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; return 0;<br>
&gt; +}<br>
<br>
[Severity: Low]<br>
Should this check SMU_FEATURE_DPM_NVE_BIT even when the slice is powered of=
f?<br>
<br>
smu_v15_0_set_nve_soft_min() and smu_v15_0_set_nve_soft_max() only check<br=
>
SMU_FEATURE_DPM_NVE_BIT when smu_nve_set_soft_freq() is called.&nbsp; If DP=
M_NVE<br>
is disabled in PMFW, writing pp_dpm_nveclk1..3 while a slice is off succeed=
s<br>
and caches soft_min_mhz/soft_max_mhz, then every later smu_set_nve_slices()=
<br>
turn-on fails to apply them and logs a warning.<br>
<br>
&gt; +<br>
&gt; +static void smu_reset_nve_clk_limits(struct smu_context *smu)<br>
&gt; +{<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; struct smu_nve_slices *nve =3D &amp;smu-&gt;=
nve_slices;<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; int i;<br>
&gt; +<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; for (i =3D 0; i &lt; SMU_NVE_NUM_SLICES; i++=
) {<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp; if (!nve-&gt;soft_max_mhz[i])<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; continue;<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp; if (nve-&gt;table[i].count)<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; smu_nve_force_clk_level=
s(smu, SMU_NVECLK1 + nve-&gt;slot[i],<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; GENMASK(nve-&gt;table[i=
].count - 1, 0));<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp; nve-&gt;soft_min_mhz[i] =3D 0;<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp; nve-&gt;soft_max_mhz[i] =3D 0;<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; }<br>
&gt; +}<br>
<br>
[Severity: Low]<br>
Is it safe to ignore the return value of smu_nve_force_clk_levels() and<br>
clear soft_min_mhz/soft_max_mhz here?<br>
<br>
If widening an active slice fails in PMFW (for example with SMU_RESP_CMD_FA=
IL,<br>
which smu_cmn does not log), smu_force_performance_level() still returns 0.=
<br>
The slice stays clamped at the old manual limit until it power-cycles, and<=
br>
clearing soft_max_mhz[i] prevents later mode changes from retrying.<br>
<br>
[ ... ]<br>
<br>
&gt; @@ -4356,3 +4464,57 @@ int smu_reset_vcn(struct smu_context *smu, uint=
32_t inst_mask)<br>
<br>
[ ... ]<br>
<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; ret =3D smu-&gt;ppt_funcs-&gt;dpm_set_nve_sl=
ices(smu, send, on, mhz);<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; if (ret) {<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp; dev_err(smu-&gt;adev-&gt;dev, &quot;NVE slices %s 0x%x failed\n&quot;,<=
br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; on ? &quot;on&quot; : &=
quot;off&quot;, send);<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp; /* Undo a partial split turn-off. */<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp; if (!on &amp;&amp; (send &amp; ~nve-&gt;on))<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; smu_set_nve_slices(smu,=
 send &amp; ~nve-&gt;on, true);<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp; return ret;<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; }<br>
<br>
[Severity: Low]<br>
Should this rollback be skipped when called from smu_hw_fini()?<br>
<br>
During teardown, smu_hw_fini() calls smu_set_nve_slices() to turn off any<b=
r>
lingering slices right before disabling DPM and tearing down the SMU.&nbsp;=
 If a<br>
split turn-off powers down ENC/DEC and then fails on BASE, this rollback<br=
>
turns ENC/DEC back on and reapplies soft clock limits instead of leaving on=
ly<br>
BASE powered.<br>
<br>
[ ... ]<br>
<br>
&gt; diff --git a/drivers/gpu/drm/amd/pm/swsmu/smu15/smu_v15_0.c b/drivers/=
gpu/drm/amd/pm/swsmu/smu15/smu_v15_0.c<br>
&gt; index e7a74b7326397..8349145f1786c 100644<br>
&gt; --- a/drivers/gpu/drm/amd/pm/swsmu/smu15/smu_v15_0.c<br>
&gt; +++ b/drivers/gpu/drm/amd/pm/swsmu/smu15/smu_v15_0.c<br>
&gt; @@ -1508,3 +1508,89 @@ int smu_v15_0_disable_thermal_alert(struct smu_=
context *smu)<br>
&gt;&nbsp; <br>
&gt;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; return amdgpu_irq_put(smu-&g=
t;adev, &amp;smu-&gt;irq_source, 0);<br>
&gt;&nbsp; }<br>
&gt; +<br>
&gt; +/* @clk and @lvl are in PMFW clock order. */<br>
&gt; +void smu_v15_0_init_nve_slices(struct smu_context *smu,<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp;&nbsp;&nbsp; const uint32_t * const clk[SMU_NVE_NUM_SLICES],<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp;&nbsp;&nbsp; const uint8_t lvl[SMU_NVE_NUM_SLICES],<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp;&nbsp;&nbsp; uint8_t max_lvl,<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp;&nbsp;&nbsp; const uint8_t slot[SMU_NVE_NUM_SLICES])<br>
&gt; +{<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; struct smu_nve_slices *nve =3D &amp;smu-&gt;=
nve_slices;<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; int i, j;<br>
&gt; +<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; for (i =3D 0; i &lt; SMU_NVE_NUM_SLICES; i++=
) {<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp; struct smu_dpm_table *table =3D &amp;nve-&gt;table[i];<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp; uint8_t s =3D slot[i];<br>
&gt; +<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp; nve-&gt;slot[i] =3D s;<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp; nve-&gt;start_mhz[i] =3D 0;<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp; memset(table, 0, sizeof(*table));<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp; if (!lvl[s] || lvl[s] &gt; max_lvl || lvl[s] &gt; SMU_MAX_DPM_LEVELS)<b=
r>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; continue;<br>
&gt; +<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp; nve-&gt;start_mhz[i] =3D clk[s][lvl[s] - 1];<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp; table-&gt;clk_type =3D SMU_NVECLK1 + s;<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp; table-&gt;count =3D lvl[s];<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp; for (j =3D 0; j &lt; lvl[s]; j++) {<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; table-&gt;dpm_levels[j]=
.value =3D clk[s][j];<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; table-&gt;dpm_levels[j]=
.enabled =3D true;<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp; }<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; }<br>
&gt; +}<br>
<br>
[Severity: Medium]<br>
Can smu_resume() during GPU reset race with pp_dpm_nveclk1..3 sysfs accesse=
s<br>
on smu-&gt;nve_slices?<br>
<br>
struct smu_nve_slices is documented as protected by adev-&gt;pm.mutex, whic=
h the<br>
sysfs handlers acquire, but amdgpu_pm_dev_state_check() only checks<br>
amdgpu_in_reset() locklessly without taking adev-&gt;reset_domain-&gt;sem.&=
nbsp; During<br>
GPU reset, smu_suspend() and smu_resume() hold reset_domain-&gt;sem without=
<br>
adev-&gt;pm.mutex:<br>
<br>
CPU0 (pp_dpm_nveclk write)&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; CPU1 (=
GPU reset)<br>
amdgpu_pm_get_access()<br>
&nbsp; amdgpu_pm_dev_state_check()<br>
&nbsp; /* passes before reset starts */<br>
amdgpu_dpm_force_clock_level()<br>
&nbsp; mutex_lock(&amp;adev-&gt;pm.mutex)<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; amdgpu_device_lock_reset_d=
omain()<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; smu_suspend()<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; smu_resume()<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; smu-&gt;nve_sl=
ices.on =3D 0<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; ... -&gt; smu_=
v15_0_init_nve_slices()<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; me=
mset(table, 0, sizeof(*table))<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; ta=
ble-&gt;count =3D lvl[s]<br>
&nbsp; smu_nve_force_clk_levels()<br>
&nbsp;&nbsp;&nbsp; min_mhz =3D dpm_levels[...].value&nbsp; &lt;-- reads 0 M=
Hz before fill<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; dp=
m_levels[j].value =3D clk[s][j]<br>
<br>
Because table-&gt;count is written before dpm_levels[j].value is populated,=
 a<br>
concurrent sysfs write can read 0 MHz (sending 0 MHz to PMFW or caching it =
in<br>
soft_min_mhz/soft_max_mhz) or issue SetSoftMinNve/SetSoftMaxNve during rese=
t,<br>
and a concurrent sysfs read can report 0 MHz levels.<br>
<br>
-- <br>
Sashiko AI review &middot; <a href=3D"https://sashiko.dev/#/patchset/202612=
10192156.2354487-1-ruijing.dong@amd.com?part=3D1">
https://sashiko.dev/#/patchset/20261210192156.2354487-1-ruijing.dong@amd.co=
m?part=3D1</a><o:p></o:p></span></p>
</div>
</body>
</html>

--_000_MN0PR12MB5978A76572949CCE92F5B17D95532MN0PR12MB5978namp_--
