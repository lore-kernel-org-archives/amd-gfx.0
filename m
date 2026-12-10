Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0354606A338
	for <amd-gfx@archiver.kernel.org>; Thu, 10 Dec 2026 18:12:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=q+svhmsD
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5022010ED77;
	Thu, 10 Dec 2026 18:12:26 +0000 (UTC)
Received: from PH0PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11011033.outbound.protection.outlook.com [40.107.208.33])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CEFFE10ED77
 for <amd-gfx@lists.freedesktop.org>; Thu, 10 Dec 2026 18:12:20 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Ar05GeDrP8E7yJgs8xJClhBM+r2pT425L3hC9BPqKABRjyq2Rr3yIa5KLIighuIwV6XT8LVwdrAdRz7q3oK9SyMKtdg+R09Z466mHIkvazccOOI0rv3FMLomAy7B1MqmDmhFDWRChIWDcFPVpprV9y/RpCfb1CBh7Y6gRxp2wtZkBdxQ0w5GGo71JAVq5Nw7WaXl2hzYkKypC0R4RElmKfTeeoPwKxYr2UJjSpYnlAIis3uPLesl72fV9oBxTwdbvXlx9EN7aQraZxMuU4vQiJKfooyiPP6OeG4z0kEzi4fE7oKbtfZIBqDh3vwoZ/6pyFN+INAnq8mdE8Q5I2iBfA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=KdcTfILCJ5T35st6v1uW+6DoFO97d4DkBCVq1Kl77Ek=;
 b=OQE6rjtYvWQxlKpWzy9Db2XnJhzKH5wBXdsSMUX0BV+W9wVVIqWqi5fTBuFQSKqGJpzn8HZpjUMFHFbyN1IekFAr9m2rt4qyIs+sFgFnCcjW8dYahuqytqSf9VxsltfvV6ZY5Ru/xQHaxVGumFY4VR1c/Ay45nW6o/obwWxiYehduKqkPRW4uTQcuIgHGfS+UVBNZ/1oynRzpFc99X7E4Gqy1N3dRnJ07QmiqP6Qfn95QcR5RN3jxj35U/3V9DF2KEtfsBZuzDuhzkNUTSsl6yiZYc8sGXWZXgufAA3IrbTzuPTm29qtz1YT3+H63o0qIN76C2C06PZNf/AQJJowmw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=KdcTfILCJ5T35st6v1uW+6DoFO97d4DkBCVq1Kl77Ek=;
 b=q+svhmsD+xq9jcHapoSf+8jC1W+CYPui2eokO4Ox9QHrFi6ubaf4Ud8X8ps61BYDHWPxca+iwhq3xYALAlW0jU2uy7TvnUAN6oaTJTct3Q9zPR/wu9LH1AKAwSw4qeSePw0tWUsyS5/2Qzhx7IyasRJzW1LIbFjXPvzIGiEEHGA=
Received: from PH7PR12MB6812.namprd12.prod.outlook.com (2603:10b6:510:1b6::15)
 by DS8PR12MB540605.namprd12.prod.outlook.com (2603:10b6:8:447::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 18:12:18 +0000
Received: from PH7PR12MB6812.namprd12.prod.outlook.com
 ([fe80::a6a8:1bde:c3fb:1069]) by PH7PR12MB6812.namprd12.prod.outlook.com
 ([fe80::a6a8:1bde:c3fb:1069%6]) with mapi id 15.21.0688.009; Thu, 10 Dec 2026
 18:12:18 +0000
From: "Deucher, Alexander" <Alexander.Deucher@amd.com>
To: "Min, Frank" <Frank.Min@amd.com>, "amd-gfx@lists.freedesktop.org"
 <amd-gfx@lists.freedesktop.org>
CC: "Min, Frank" <Frank.Min@amd.com>, "Wang, Kevin" <Kevin.Wang@amd.com>
Subject: RE: [PATCH 2/5] drm/amdgpu: Fix system aperture size for gfx13
Thread-Topic: [PATCH 2/5] drm/amdgpu: Fix system aperture size for gfx13
Thread-Index: AQHdhzFY1B7JuwQf60K5msXwW7BrdbdWlXnQ
Date: Thu, 10 Dec 2026 18:12:17 +0000
Message-ID: <PH7PR12MB681268BC2CBD87AC34C5ACE5F7542@PH7PR12MB6812.namprd12.prod.outlook.com>
References: <20261208162921.1228495-1-Frank.Min@amd.com>
 <20261208162921.1228495-2-Frank.Min@amd.com>
In-Reply-To: <20261208162921.1228495-2-Frank.Min@amd.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: MSIP_Label_2d0b1989-8fc8-4a69-bcac-d46889461ba5_Enabled=True;
 MSIP_Label_2d0b1989-8fc8-4a69-bcac-d46889461ba5_SiteId=3dd8961f-e488-4e60-8e11-a82d994e183d;
 MSIP_Label_2d0b1989-8fc8-4a69-bcac-d46889461ba5_SetDate=2026-12-10T18:11:59.0000000Z;
 MSIP_Label_2d0b1989-8fc8-4a69-bcac-d46889461ba5_Name=AMD Public
 v26; MSIP_Label_2d0b1989-8fc8-4a69-bcac-d46889461ba5_ContentBits=3;
 MSIP_Label_2d0b1989-8fc8-4a69-bcac-d46889461ba5_Method=Privileged
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: PH7PR12MB6812:EE_|DS8PR12MB540605:EE_
x-ms-office365-filtering-correlation-id: d29d0e29-769a-430f-97b4-08df56e92060
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|376014|23010399003|1800799024|366016|11063799006|4143699003|261021123027099003|261021121427099003|261009223027099003|22082099003|18002099003|56012099006|261102123227099003|261022075727099003|10067099003|38070700021;
x-microsoft-antispam-message-info: fMoG9tsSnGhWGmaN1QlpOU7Yy+5CL4PRw2/DDRTfS8/Yw7pEPFrsEUDVCZdYQN/GZP/GwO+X/k+WYgiMQc2nKUmAmvu4pUpybyTOSfQ6pawf00eEvd3hsnXS1RcC++vF8v2ATUPkaz+cuZMKlLX+/t6/mcCjVbyijEeuiVje6atJ9QBLI8OTzFROPTsxRWV/DQ1hyXceqEwiQMG6IMNegDmsLR6fIElas69GkJYVUJxd9tcFh053NSC2k5lnknE9ybV1STukTZdnJwqql0DJMRVvfPT12LJxQf3Bznwx3Mizf/++rKuroetk9oRkC6EhvwiFrnjWvsmFE1jPj6YvnN24qiNOXwk+XHhlBvtHX+K57HljW7OzpDr8F1fMeiWP74/JqWZ02G7IdBmSRSD6tW1J/EVkAGJEsRd4SNDf8DkgD0iAsbUGmpRk9PMY2R+cfgQboZCAJx7u4D6K1KIKplSUC1JdEYNPlfbaqFvv1zDog8RcLK5dDXBQrYxfRog7QBa5l7Du5NFvBSB1fwoUmB0MoMQZRrrUEXmR1ba46TAAxac/qy9Q969OdXpSC+Zfmg5Z/Ux8MtoxowrNQUmmwywWaUol/3FEQ70dDEhLSrmzGB5dxTebR21w6qwxacIvZoR6huecquRJsXtAHv9uaeDLr78PxaAZGAg9Nw/+t1LZP+1Gx74o9tVxXgXumRewZqNgsEsbr97b9kfJYlNhtzJGgPI+VqUWxVWBueYjiv8=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH7PR12MB6812.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(23010399003)(1800799024)(366016)(11063799006)(4143699003)(261021123027099003)(261021121427099003)(261009223027099003)(22082099003)(18002099003)(56012099006)(261102123227099003)(261022075727099003)(10067099003)(38070700021);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?ROJP1SKjtiPYYLbbf7mtbCt+nZiRp9CEr9FQOcvmmKK/3Vpa8DZFcmZND6sY?=
 =?us-ascii?Q?kUJ1vF+Ear7Dicgo2THOnpyyrBfWvLzEFVovBhT+Z0aKCwuhYERQX6TdWh4x?=
 =?us-ascii?Q?O3T5v2LpAvIh8Ss1RQHwaoeXRri4J364zHYdVrLzUSNSlIBORrw3iFfZ2g2c?=
 =?us-ascii?Q?znHQGVMlpIIjxWITmR2o//lAP4NlHcvt5sdRJvD0l7HIR0NG2v+KN/1UGF8R?=
 =?us-ascii?Q?A8yBx6QeY8A7RLk/bjcN6fnzhWpfPlhnUiiHBM9yh8iDkenzcjb/6Jf4jH8G?=
 =?us-ascii?Q?isM0Oo41vxK8UTplxAf0WLg8oMQZ3MOJmFxKTq0YT+F5tTmZNk4mhY22prt3?=
 =?us-ascii?Q?DwWcdWL7MbAvzi+vYkYhXIeDYc8M2oRWk/UWeT2V8BQXrZ84Q571JdEeVcCa?=
 =?us-ascii?Q?gevuRwC1ilJ3Nhdl7HvNqU6WVfcfkF4VKk6C7QkxQN9ElwM5PrILOM34TjmT?=
 =?us-ascii?Q?bjCDF/PvoNta0wKNwCDb6W9zfSCy3ac7PGPwytDJuKYYbWq/K8Jztsqnp7d9?=
 =?us-ascii?Q?HBzkZhbPDzl9MczD46aLQGH91JX1t4WAHtpNIfqhNxu7ZPCMSXbNlFSLZCM1?=
 =?us-ascii?Q?mAvuzRJ+ihiV9nuV0PHCMgNUB6gkvwCqGZvGQ643vNf+K6kkxgHVyVJWIQvf?=
 =?us-ascii?Q?M5ZkWSjGcQfPyIVjfaWLUbpUWeE0NgETHp47bvDcPwm07kOiKQ8tVHUmuqSg?=
 =?us-ascii?Q?lkRXDQFRNmveFzlJWzvfkAtrxAbm4iN2OLuEKJqevQ5i/pXt/L7WxZ4dsvPG?=
 =?us-ascii?Q?DG09zuXnLqA2KozINAh9qe1Sijf8miEHJPznJJPrpkFU3hB6CKLc2d/xLj11?=
 =?us-ascii?Q?BQCB0Rn+sIALfZKh0IMDde75vebbCeHJ+I3v7HrmCthzhUPonKgTWjYDV8Iv?=
 =?us-ascii?Q?8BE6CYA/3UApab5gwey9ns8GiEJCyrdKes8IwCasdO0VJsS7eySQ8hYaRfoJ?=
 =?us-ascii?Q?GguTJFfPybZO7rmAH6FvA3k6FmAdaOvaPNFxNZe9dH6zU2kSViBytplXD8jf?=
 =?us-ascii?Q?SQejufh3S3Zp/YmIzAwpGcETCvwbVOVAAO5BcmQ5SvSU+EUHZmWcJIP6Z9ib?=
 =?us-ascii?Q?fmb6TRPvugtEIorcYT4BcGTFBxL20w+YvlTo1DGwv/wEu62EaLbLCr8LIQEH?=
 =?us-ascii?Q?QdKT2xrMXZf/TbSMzftpfqfffDa11og+2hR4ncw05Wcw4c5+1IQ108XzrZv8?=
 =?us-ascii?Q?pdhJ9Ni1Ts3EiqZSx2Lt5m1b/P3vvuHwX5BDxkbabjHbIXGQ2i2PpuixPs+M?=
 =?us-ascii?Q?oZj99MfYRejU+srRBSjpVWjOz0gmVumH1JFXB/Q9s6jWQ/ouGRF4HfWJcdMY?=
 =?us-ascii?Q?1omM5yXDwh/opV4kc1R2fMRAkg6NEUw7DR8oLETyDXapshUdTBstuQpG1cj9?=
 =?us-ascii?Q?1p1zaUt0TBoWnMkGrEnGBR4ROj2cq2Q23zbL4kurxjaa68ZN7Pu7pISJZj9Y?=
 =?us-ascii?Q?Rc8uWceqjZXNPE/mL9SKBkEKB++caufMcjVswa5+kkph0lbYf07r7Nwg47cf?=
 =?us-ascii?Q?jjChZej9j2yQNRewr47/8iovbmaepPpCv5GYtVz7qpup4sNRN5PST28VQ07K?=
 =?us-ascii?Q?VBvYnP36E6S0FmGuD6KOxEeB3T7Hc5d65cKTNgTnuGAOAPe5wdOm/trTr5xS?=
 =?us-ascii?Q?df1CrKE8GlKP+NHlxZ5mnObv2lOc4Y2UIKPmqsjZy/FYOWvkVaUB7163eF14?=
 =?us-ascii?Q?GmsCnLtREKV82SWnIE9mRltK0nLwZclyXXir+lDTBH+rKAv2?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB6812.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d29d0e29-769a-430f-97b4-08df56e92060
X-MS-Exchange-CrossTenant-originalarrivaltime: 10 Dec 2026 18:12:18.0116 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: GpdvezHSEARRiVPyCuSFZF6MWQQxLaq1vNuEIaoDQhsQ88aY3H9ej7BNd3tu+F0Sv3Y2muWi8h9SczOucBJq2w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS8PR12MB540605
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

Public

> -----Original Message-----
> From: amd-gfx <amd-gfx-bounces@lists.freedesktop.org> On Behalf Of Frank
> Min
> Sent: Tuesday, December 8, 2026 11:29 AM
> To: amd-gfx@lists.freedesktop.org
> Cc: Min, Frank <Frank.Min@amd.com>; Wang, Kevin <Kevin.Wang@amd.com>
> Subject: [PATCH 2/5] drm/amdgpu: Fix system aperture size for gfx13
>
> Gfx13 vram layout introduced vram offset, but aperture space should not b=
e
> affected. So fix system aperture size to align with it.
>
> Signed-off-by: Frank Min <Frank.Min@amd.com>
> Reviewed-by: Kevin Wang <kevin.wang@amd.com>

Acked-by: Alex Deucher <alexander.deucher@amd.com>

> ---
>  drivers/gpu/drm/amd/amdgpu/gmc_v13_0.c | 12 +++++++++---
>  1 file changed, 9 insertions(+), 3 deletions(-)
>
> diff --git a/drivers/gpu/drm/amd/amdgpu/gmc_v13_0.c
> b/drivers/gpu/drm/amd/amdgpu/gmc_v13_0.c
> index 49fee18eb5253..b548b748d670e 100644
> --- a/drivers/gpu/drm/amd/amdgpu/gmc_v13_0.c
> +++ b/drivers/gpu/drm/amd/amdgpu/gmc_v13_0.c
> @@ -618,10 +618,14 @@ static int gmc_v13_0_late_init(struct
> amdgpu_ip_block *ip_block)
>       return amdgpu_irq_get(adev, &adev->gmc.vm_fault, 0);  }
>
> -static void gmc_v13_0_vram_gtt_location(struct amdgpu_device *adev, stru=
ct
> amdgpu_gmc *mc, u64 base, u64 offset)
> +static void gmc_v13_0_vram_gtt_location(struct amdgpu_device *adev,
> +                                     struct amdgpu_gmc *mc, u64 base)
>  {
>       amdgpu_gmc_set_agp_default(adev, mc);
>       amdgpu_gmc_vram_location(adev, mc, base);
> +
> +     if (!amdgpu_sriov_vf(adev))
> +             mc->fb_start =3D adev->mmhub.funcs->get_fb_location(adev);
>       amdgpu_gmc_gart_location(adev, mc,
> AMDGPU_GART_PLACEMENT_LOW);
>       if (!amdgpu_sriov_vf(adev) && (amdgpu_agp =3D=3D 1))
>               amdgpu_gmc_agp_location(adev, mc);
> @@ -630,7 +634,9 @@ static void gmc_v13_0_vram_gtt_location(struct
> amdgpu_device *adev, struct amdgp
>       if (amdgpu_sriov_vf(adev))
>               adev->vm_manager.vram_base_offset =3D 0;
>       else
> -             adev->vm_manager.vram_base_offset =3D adev->mmhub.funcs-
> >get_mc_fb_offset(adev) + offset;
> +             adev->vm_manager.vram_base_offset =3D
> +                     adev->mmhub.funcs->get_mc_fb_offset(adev) +
> +                     mc->vram_start - mc->fb_start;
>  }
>
>  /**
> @@ -689,7 +695,7 @@ static int gmc_v13_0_mc_init(struct amdgpu_device
> *adev)
>       /* set the gart size */
>       amdgpu_gmc_set_gart_size(adev, SZ_512M);
>
> -     gmc_v13_0_vram_gtt_location(adev, &adev->gmc, base,
> mc_vram_offset);
> +     gmc_v13_0_vram_gtt_location(adev, &adev->gmc, base);
>
>       return 0;
>  }
> --
> 2.43.0

