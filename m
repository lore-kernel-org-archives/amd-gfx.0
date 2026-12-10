Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B11B606A688
	for <amd-gfx@archiver.kernel.org>; Thu, 10 Dec 2026 18:15:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=2y8lKF7m
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DF993112D91;
	Thu, 10 Dec 2026 18:15:17 +0000 (UTC)
Received: from PH0PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11011024.outbound.protection.outlook.com [40.107.208.24])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 640FD112D91
 for <amd-gfx@lists.freedesktop.org>; Thu, 10 Dec 2026 18:15:11 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Ckw7Lpw77AG9wdH0BN7rEuW+wDpF8AcG1U3JJJ6E8V/s6q6EMBUjMKVegX34lqbZ+hu8ONn+nog+Quke34T0AJlO9GjtKPg6LRi8gKdel6i1Wzsnm2F8ahxnyydsctSALyRpv6GHoxyLADiJI1UvuQP2eMS/gqzBU10A03zA33cxCX+VO+aSO4X2nEU8cg1nTNTTUGcUe0oylxc63bnlF/6TO3C+iErjvu0XS0WvpeqmoGgxvAP9rI1ondfBRMnMy9MESvo1jOzgrbhKZmHd0OPQzqqTfXmTYP7LNmLNsjF/W17VFxhyddSj+LdJrtj4yXr3wo+socPbromhuxr/JQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=rGBBy2woDeX6NX1en+voGBqfiT7Z+CtLZnz4FrfQlJ0=;
 b=j1cT9Zi3SdCSEOmBDWzEPpGqsiqgd7XONIU5q6SBzZG/D+iDe2vVInQLr4LuV47nvwQhWCCosiz8NZlr1SYezJS4QK9e10uGa414DEogiiwkk1r3fK+PeyTegNFmg8KTwXUVwjETj7OP8BE3lCj37ImwiZBqDVFMqaJZCYRJBjJF20Fk8/bWvuwkE9TeiXcIXNA0iCW5z4neQI9zKEgBk3aC7q1z8m+60wqzhduAJEsPRlMMTCN0UfuqlR4JpAx/moEyWaLEbH+jNFSkP/EUd2MpRErXWFMF0AgbgzUcAQqGdOg62H0p3wWAdYKZS8lLfMAhwrq5FOtmpk4p5TGPtw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=rGBBy2woDeX6NX1en+voGBqfiT7Z+CtLZnz4FrfQlJ0=;
 b=2y8lKF7mHG25JKHztnUzc32lBdtuWJPVBBHI+70JbxIXXE3nLLptDND20ipT64UKOL53MffBFqit5E4JLZppfbwBTpViOGnHbVy51XufN9Sk7+JBoRx9nqyMU2iv3ye0aCzz8GjfzRfBuJJaQa+pbfW/P4ZlE/Aah3VFDXYorzk=
Received: from PH7PR12MB6812.namprd12.prod.outlook.com (2603:10b6:510:1b6::15)
 by PH8PR12MB6844.namprd12.prod.outlook.com (2603:10b6:510:1cb::17)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 18:15:06 +0000
Received: from PH7PR12MB6812.namprd12.prod.outlook.com
 ([fe80::a6a8:1bde:c3fb:1069]) by PH7PR12MB6812.namprd12.prod.outlook.com
 ([fe80::a6a8:1bde:c3fb:1069%6]) with mapi id 15.21.0688.009; Thu, 10 Dec 2026
 18:15:05 +0000
From: "Deucher, Alexander" <Alexander.Deucher@amd.com>
To: "Min, Frank" <Frank.Min@amd.com>, "amd-gfx@lists.freedesktop.org"
 <amd-gfx@lists.freedesktop.org>
CC: "Min, Frank" <Frank.Min@amd.com>
Subject: RE: [PATCH 5/5] drm/amdgpu: skip VM inv eng allocation for
 schedulerless rings
Thread-Topic: [PATCH 5/5] drm/amdgpu: skip VM inv eng allocation for
 schedulerless rings
Thread-Index: AQHdhzFhH/MkS7ZCVU+jJ3NdqAxrt7dWlgDg
Date: Thu, 10 Dec 2026 18:15:05 +0000
Message-ID: <PH7PR12MB68121F7C1BF5A169F6C09908F7542@PH7PR12MB6812.namprd12.prod.outlook.com>
References: <20261208162921.1228495-1-Frank.Min@amd.com>
 <20261208162921.1228495-5-Frank.Min@amd.com>
In-Reply-To: <20261208162921.1228495-5-Frank.Min@amd.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Enabled=True;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_SiteId=3dd8961f-e488-4e60-8e11-a82d994e183d;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_SetDate=2026-12-10T18:13:44.0000000Z;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Name=AMD General
 v26; MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_ContentBits=3;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Method=Standard
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: PH7PR12MB6812:EE_|PH8PR12MB6844:EE_
x-ms-office365-filtering-correlation-id: a903c957-cfa5-4eb6-9187-08df56e9846e
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|23010399003|376014|1800799024|366016|11063799006|4143699003|261022075727099003|261021121427099003|261021123027099003|261022105027099003|261009223027099003|6133799003|18002099003|22082099003|56012099006|261028144727099003|261026140227099003|261102123227099003|10067099003|38070700021;
x-microsoft-antispam-message-info: Nnj3MGs2t8ZzgduWna28ytlw/wpOlq9YQgmPeuqTvcJItwNNe16YZ91Al46M/PKwkk3mZgo6wX3iqmLaKXJarNIhkQFjBvRKo6jjMHrU7a91gl12FbeD90qzYoE8kaN7Ngc40up++8hB1M9tMvcMtQJ2zKktjlWOvWDcXj/dKnojctMJGfAKwwVp9JCgZkGjG4hQnWwRE21FKkUrGWJECfFMFS5IA8ymCYofmpD+zSNnOsCWJQavO8t1B2rUpJM09bnOsdjV7VTs06DAqMdpOg5/rD7l4EV7TG64nU2YIBHDF/JS8enFiM9D/vaxPKanTtoh/BK0t/Zo+ENCFEqXc0MbWI+h/bUMFH+nX0wZzuqNwYT/Ba1tTKwDaasWKl4qzzde+9Gjn+c4gESoFmG4GsHDa+4GjfSs7kpvgWy4SW7YbkDY0g9DkQfbEAblpqD/Kz11Hgtzdu1xlGKBLLrJDp3Fgt+VZvqw9uqnZkwouCzJXsM/5YbEWWTZeBwOd3ter+Ze7Bukoshh0uFp9BvXBCDfLKT53jl0SqV9Rt1c07MnoMmn388ycpLJcWHJYfbQVP/SlOZ5O4YAV/dHOGBeh63nY1R57KtZiCIUDRNsaXiEEvmVJOjRTcSOfPEg6iwgIxrrO1mNoXJVfdMBKRAPQmQLksBrJw96GiFPQ9FcC8VJr03c6R+mQFmxX+2mrgRsDR3ZqLGwKRNBaIjw9BbOmjOoV2pfDyqLofXQTjEbtmY=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH7PR12MB6812.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(376014)(1800799024)(366016)(11063799006)(4143699003)(261022075727099003)(261021121427099003)(261021123027099003)(261022105027099003)(261009223027099003)(6133799003)(18002099003)(22082099003)(56012099006)(261028144727099003)(261026140227099003)(261102123227099003)(10067099003)(38070700021);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?fHqBqd4f3E7IalvfD01fFvm0h3HfTLSRWJMXauXMcxlJva1GvH7iCiMWj21p?=
 =?us-ascii?Q?7cxaIIzh64PhhAAObV8zpiQMK38zGn1XKM282RgtkaQWVyPnkeEMfCOVVfJt?=
 =?us-ascii?Q?lXMJdbYzBFu1Fz1ssz2Uv5VR5TxN4tyKBtKutft8mLmhOOu11RksgpiaN1Qx?=
 =?us-ascii?Q?3A4tqlD7uUf0e7nOlTb7W8jdnzaEGNjZnyzhAvi/xB6i1CiNs6fnPz3/LGyc?=
 =?us-ascii?Q?Hj1cj+0So0blSoUNTgniSY2c/CoOVSZUPXRR0K/v9/gLYegZUCx011FbejX3?=
 =?us-ascii?Q?L6eXYA6APDzxQLvuYKnFamEaQ0CgHLie/gPF10QI+zJXC5Hu5yFUS5OEkfJ+?=
 =?us-ascii?Q?1TcYSuVv5owcOtWTCarfE9QF5bJdg2Zw//Tmb6Hp0/rHcOt99GSFt+WhpU+o?=
 =?us-ascii?Q?pJqCuDwTwnXn1GnuaOoMs7H6Qp5LroBjKuK8kuk4d6B0+iv9uDzRfYFHhW08?=
 =?us-ascii?Q?Ef1ZQO2/ySw+96yEFwuc2QIQGlnBJ1yys9s5dNG0CV40b3hq3+C8+R4TRkQZ?=
 =?us-ascii?Q?Lql8+PzmR+Vj1+J00MTZ6hoGtJ/QJcyoNlHtvhEKiB8yqkPTc8DoE+J3J8/f?=
 =?us-ascii?Q?wrhLj7M3KKpldW68ciRgVtT75J4zaoGKUxdX67WW6d13R5SNCq9825HwtaqM?=
 =?us-ascii?Q?Mwkv1XBAisiEuHEFeG8PU8UU6SrORRTD0FP5gja0n/Hyvj5FS3kfajPLZxvc?=
 =?us-ascii?Q?sSAD+3qSZGSx9XC4efxyuiMo6dGgHrfLoV6gizm3Xi94lTzy9MCBnpYzv6vt?=
 =?us-ascii?Q?0wo+UwOftLyQrQjJiH2ULVttWOypbrB0HFIT3njgk5JghfkHQpVKoCKyaAU5?=
 =?us-ascii?Q?xeLX4IU3hqQxFzbMtRVPesI9DWz16lYtS/HsN4Kf4QOksGNvtZuv8l7QyUIc?=
 =?us-ascii?Q?IIKjeIosRXsDw+3R9kms4omVYlAZ9k636JKRjbyI6lfR2Rhf7KY0Zrq/uz/l?=
 =?us-ascii?Q?7sK5z2ZEg/shGcjxc2PdDrXynTbFMI0X3HmCWaG/Uio7z9MRBooe/te71vqv?=
 =?us-ascii?Q?Tlj0MDCQpOb5NLMhi8NcZ90t5W4B8/aq8A90sFcp0lL4wRBt4PoV3pmxwwbC?=
 =?us-ascii?Q?rcWyUxP0NGY4fufOxCKJwWGiwRsyhw7JJ3snJPI1zDFkqkPh5lOcQ0WQ8jsf?=
 =?us-ascii?Q?wIZr3nxjDRfhIP1Jgrd0mFv8+FoZ3Q3ILdAfmSUQFYxFLp+3rxgffc80nCkJ?=
 =?us-ascii?Q?ceQzKNHtwfnPljvvK8wdyZegXy8puZK9yo/Gb9gGAElN5bjSkjAcgOOCHCeq?=
 =?us-ascii?Q?0GlxScIrVjNu0nS/R6Cy9YsipLDTjrXhHbUvbJEYlPJ9XUHba1H5xXubZJQK?=
 =?us-ascii?Q?5lsRRWoWxW7g2SA32z4U25IdtcunrKy9ybHuJ+XfnwXGQPlvw44gqDE9tMQf?=
 =?us-ascii?Q?2ebSoa72l1h/tyqPHGruB/GI2W/cMtrdV3IrzSBjjpGRMTxxtwjKkPJePl0c?=
 =?us-ascii?Q?fpwDhIw+OhKQASUSY7DQ9/qTzlaBaivTU4NhDXhS/puX8DChsSZKB5XKMDZV?=
 =?us-ascii?Q?OhHqda8pCQR12cYkoX2oh5JiGWLFfU9/tuJDOCjih3VdC5V3G7Qn3DHhLgh2?=
 =?us-ascii?Q?6eSbP5kfz1KQA6Z/zpW5McO34YMEehkRtbQGsJCUfZVEtCbhwm5U8RGtFQMG?=
 =?us-ascii?Q?ELMGrCsF0ao/rRhRfB5KdhYQL+ps1W9ftxBNkiDP29EymEYb3JIMo+OZx9hJ?=
 =?us-ascii?Q?0dN6TDXg7tTt/I57LydhnRqWxnl2oFc688OzmsiZSygzUARw?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB6812.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a903c957-cfa5-4eb6-9187-08df56e9846e
X-MS-Exchange-CrossTenant-originalarrivaltime: 10 Dec 2026 18:15:05.8724 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: tcq0Kp5uPiadGbAHxZ04TOM4vSDRoTF6FKqAKQDGh+zP6gyQFODWMpD71LvlD9CuOphIAQwZpECi1zS24QuTPA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR12MB6844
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

AMD General

> -----Original Message-----
> From: amd-gfx <amd-gfx-bounces@lists.freedesktop.org> On Behalf Of Frank
> Min
> Sent: Tuesday, December 8, 2026 11:29 AM
> To: amd-gfx@lists.freedesktop.org
> Cc: Min, Frank <Frank.Min@amd.com>
> Subject: [PATCH 5/5] drm/amdgpu: skip VM inv eng allocation for scheduler=
less
> rings
>
> Such rings never emit VM flushes, so check no_scheduler instead of listin=
g each
> ring.
>
> Signed-off-by: Frank Min <Frank.Min@amd.com>

I think you can just skip the earlier patches which change this file and ju=
st go straight to this one.  With that changed,
Acked-by: Alex Deucher <alexander.deucher@amd.com>

Alex

> ---
>  drivers/gpu/drm/amd/amdgpu/amdgpu_gmc.c | 7 +------
>  1 file changed, 1 insertion(+), 6 deletions(-)
>
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_gmc.c
> b/drivers/gpu/drm/amd/amdgpu/amdgpu_gmc.c
> index 7c52c91f3178e..9ed039991ffed 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_gmc.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_gmc.c
> @@ -666,12 +666,7 @@ int amdgpu_gmc_allocate_vm_inv_eng(struct
> amdgpu_device *adev)
>               ring =3D adev->rings[i];
>               vmhub =3D ring->vm_hub;
>
> -             if (ring =3D=3D &adev->mes.ring[0] ||
> -                 ring =3D=3D &adev->mes.ring[1] ||
> -                 ring =3D=3D &adev->umsch_mm.ring ||
> -                 ring =3D=3D &adev->cper.ring_buf ||
> -                 ring->funcs->type =3D=3D AMDGPU_RING_TYPE_KIQ ||
> -                 (ring =3D=3D &adev->gfx.gfx_ring[1] && ring->no_schedul=
er))
> +             if (ring->no_scheduler)
>                       continue;
>
>               /* Skip if the ring is a shared ring */
> --
> 2.43.0

