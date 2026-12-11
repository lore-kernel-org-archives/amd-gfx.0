Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C416606A31A
	for <amd-gfx@archiver.kernel.org>; Fri, 11 Dec 2026 16:03:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=iKkAOpXd
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 03D1110EDE2;
	Fri, 11 Dec 2026 16:03:04 +0000 (UTC)
Received: from CH5PR02CU005.outbound.protection.outlook.com
 (mail-northcentralusazon11012009.outbound.protection.outlook.com
 [40.107.200.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7B9E910E9D8
 for <amd-gfx@lists.freedesktop.org>; Fri, 11 Dec 2026 16:02:57 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=pEDnaZKjB2mwh1f95ORi7K0IDxWbc8ieEz5XYqYtptfLcaxu/Dd/Zi0z21IK+vYaaS7rBwbXu8l9BaebdkXo3Ms6Z6/Lf3v1EU0bg+JXycgMcaRpHtb1A5+sjU7ZQnghsKYExkkbyL+/3N9zSaMitCYYfRFbLJgxFeG5Vnczt1opmCJOy7fN/TocTrKhyNDZwvJKH6Foq4X0loVp8aoWe58ovIDeQ+pEgyPLS+jRur94BuYtb2rh17YLs8woM1otyBXAGz7tZElk9BpvrjZL7A/YQG/wRlsyw634+lLh4MKbKXZuQ6ZQ5/SLLwRhYXRwDMt6Xm9O1I+i1ISqtFAABQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7gAayp7ZLN0zDXuSQG1Yy6rPzZlOIbWwwapW2lXFuAQ=;
 b=tcbIMGb96kpHHcP3CeflIShg1yVp4TJFajFJ/esHA6KUk7G5S355t9c0CXIiviss0UYCXyOej6vfxSwRCDPk3JEZFyWhIJu1KPgd+AC8Ny1pfDia5bezAke5pI4f4yR+VynEiy+D6Hjh9IpVSmAn2gowt1e4x4yNlX4zkRsv77ZeBR3yeIofGWYP7SSMW41ZX2iBRQJNGaH6FiQBu7NKK0zdhZaO4nGhrBgmO0yF1SBMEm0CWh7LhDWBlCzKuYPo82ym+k/E8PDMdrOXU/XFTz5dibqPDUTsy5cgDiJYSktNUmInpFTpcO0I5OiQYnfoEKcR5KQ7x1Zuzsm2slQ+pQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7gAayp7ZLN0zDXuSQG1Yy6rPzZlOIbWwwapW2lXFuAQ=;
 b=iKkAOpXdFKMU8R1yAhatLf0JqApa3EcmKhu00sIGg4/L7qMmi0qU132UjBgMoyOr4wbGmwa9uZPoDGO9fiHiQc2J52VxCwFeqIqXqRnR1sQjvR+bAeYrGxg/12hoTfNr068XKjzGVkVR/RecImLW9UC4IsP5cg78NivBG0O9akY=
Received: from MN0PR12MB5978.namprd12.prod.outlook.com (2603:10b6:208:37d::10)
 by PH7PR12MB6418.namprd12.prod.outlook.com (2603:10b6:510:1fe::18)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 16:02:49 +0000
Received: from MN0PR12MB5978.namprd12.prod.outlook.com
 ([fe80::df7d:bdcf:b449:407b]) by MN0PR12MB5978.namprd12.prod.outlook.com
 ([fe80::df7d:bdcf:b449:407b%7]) with mapi id 15.21.0688.011; Fri, 11 Dec 2026
 16:02:49 +0000
From: "Dong, Ruijing" <Ruijing.Dong@amd.com>
To: "sashiko-reviews@lists.linux.dev" <sashiko-reviews@lists.linux.dev>
CC: "amd-gfx@lists.freedesktop.org" <amd-gfx@lists.freedesktop.org>
Subject: RE: [PATCH v3 2/9] drm/amd/pm: add NVE slice power control for SMU
 15.0.5
Thread-Topic: [PATCH v3 2/9] drm/amd/pm: add NVE slice power control for SMU
 15.0.5
Thread-Index: AQHdiNvJ4T2T7Zh6d0qi/gEnNMi247dWq0UAgAFUavQ=
Date: Fri, 11 Dec 2026 16:02:49 +0000
Message-ID: <MN0PR12MB597811CF4EBFD6222733812595532@MN0PR12MB5978.namprd12.prod.outlook.com>
References: <20261210192156.2354487-1-ruijing.dong@amd.com>
 <20261210192156.2354487-3-ruijing.dong@amd.com>
 <sashiko-outbox-261944@kernel.org>
In-Reply-To: <sashiko-outbox-261944@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MN0PR12MB5978:EE_|PH7PR12MB6418:EE_
x-ms-office365-filtering-correlation-id: 1ccd401d-7b3a-44b9-14fe-08df57a03435
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|366016|376014|18002099003|38070700021|22082099003|56012099006|10067099003|261026121527099003|261026140227099003|261022105027099003|261021121427099003|261102123227099003|261028144727099003|261009223027099003|5023799004|11063799006|4143699003|13003099007|8096899003;
x-microsoft-antispam-message-info: +PQv8Pl99L5raHaR5AVEKZ/UerB7IrZuXJ6Mxbzoy9+/7N2v+z/tun9Q7EZWXmDT/KG7sqIoEk3sVINcVv5S2DYze2pTbaLwrSdhPXaT+jVQBrJInPWft/dTTA6YNI0GNONM+3hIjxJAPWeOP98gtUrW5enqGXrW0q8WcM3LtAbDZJehq9N5f5V/Y8A2AD0U8P2b8MvHCw7q6jluum1xXutjrKLgqrTn8uBoe3zfuB0cmE7JWdbP/R0QIvpnP85/tE1EAWvbvzS/AH48e+PJBf75KAmsrql1COf+W31PjmC+9LWcmzFzE0DbkjiQWEPquwgDmXLqYkBqNm4zRfDyQfwMMjzXfaXfVu9fBdm7s2h97HkN57MHOP2cKizmOy2koZWpfLBK3KTM79CkHvTlR/+yeYSRkPGEtGnq5KhsM4LwjFE5i46PkJvBCAAPToIG6n8xHJ4GN5QbKyWV3TxUR8o9MojwNV0LkX9a9uDGY6x+V46QXRj9CbMLsOEDJfx3mn3kI7UqLAiBRKapby9lYjK2fxu/zeJ+WYYb6KjeVbN7+SihVwSDrnDa7/SbkyWTqqO9N+87huXAtbG6ZcY1+S890S6NRKvjGBbQ2sc1rayCHUijjk0JO1aUYdCnUbQ4/aDf72v3cPtuTWZrb8bOcYpkq9KKZTzECEPGKtSRSqE=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MN0PR12MB5978.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(18002099003)(38070700021)(22082099003)(56012099006)(10067099003)(261026121527099003)(261026140227099003)(261022105027099003)(261021121427099003)(261102123227099003)(261028144727099003)(261009223027099003)(5023799004)(11063799006)(4143699003)(13003099007)(8096899003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?iHkppAioFRKPqV9v3Dj8ucR4O9COFCZtaurMpW2D/9kL3+z0uXy1LPvVN4g4?=
 =?us-ascii?Q?X76/JgT6kvu6ePWoLr7qPyuyzfgoR7p0MZAtb6rsEbDEojSy173yWTkApx1r?=
 =?us-ascii?Q?B8G/airJtQnKcDGr72r8GmtLtjeIgIgP8474ZY12NlyTaWmI9AMC4Lr/Du5f?=
 =?us-ascii?Q?3pWs3LyPz0Jcx2o3MzqNSXMiTtL2hO9M5EXDHFTEsj11LA1cjhC954WcuIb5?=
 =?us-ascii?Q?0MOjLwYpzuEht+izbYQrsQJCnbxgeqdb60SaafL0+OnUMoVyWjCLdpsLrvf9?=
 =?us-ascii?Q?8d0Bnwn1gMhi4LJfe8qbcM4UpUV+MVzRauolUlPiDOwy1HZMnfU+lk/ZX9R+?=
 =?us-ascii?Q?ND7rsB+kihWkwBhpBA5LWMrU4o245+6emi1YHJn/OrtRkeZbDr4Oe2dYnMQc?=
 =?us-ascii?Q?mrNa8InNLXcqYifOUSwOSaMD+7Z1pyD2Li9dm6nf3oek1E0R2rCi62YD/sfX?=
 =?us-ascii?Q?96vjCbkhwEifeoF3Gf69edOV8gOLO8uoxnKGpwayZw04iTpBH1yUtmMSSDBO?=
 =?us-ascii?Q?df8TlJ55AeaS47+Lbsqs2FW69xWoDgZQW3ngleTNjL9psXJ2d4fy092LUWsb?=
 =?us-ascii?Q?aYthIiiGcErNOv+GW+BmMAboX8r3Lo/f1JoUk1c5Ve6yYwZepYkHQM7E01QF?=
 =?us-ascii?Q?ky/RhMKxRB12lFmKjRJe+RDEs84bWJKBpgpYo6bp8FNO/oy7I6+17UXdqyYU?=
 =?us-ascii?Q?KIWcEgiZngJQ8CDZC1aJ7L3C+DGKru8T5fUWl+XdBbZgkCZzxwrg68TyvVi4?=
 =?us-ascii?Q?mQMK1fhznAyF7naWv4EKf3HdxIg/6InpPMRBXZl9UtG+IzWEFy4y89QS4zYP?=
 =?us-ascii?Q?QR8/T521nj3mrWPg0MOHMwQXwaBjRz4lgEy+FZeF+CIKm8JIqyZDp9xA5Vha?=
 =?us-ascii?Q?DZFVkERZoLxawhoNIUtcAkl/wimU3d8rl79Orn7DhJG8VNskmSWvBuQiQspo?=
 =?us-ascii?Q?cLeaWJrdI46xWoxyfoyQTmwVnmQR8IvMCnQOMAp1H1NsgVayj1g6KGMVpiwy?=
 =?us-ascii?Q?rmhWXqlziKeJIPaSyjMG2qWl28V+drCOzQAI8kK/heQw3BeSoagljrR8LAMw?=
 =?us-ascii?Q?+vBm0pH+/SlcxOICTQT9TovdfGPbANnq8PMR9JuZh+Q891p8GaoTClw0r1Gt?=
 =?us-ascii?Q?wluIx0iVLOMVjd2mFasJcqBQs1N8xOAn9CPrbFS4p7XQPAAEqADbE4mT5OZV?=
 =?us-ascii?Q?uzBL4pgzjSFlnnw5Dn+Ci7fIR+/LWnvL8RTr5dxu2TnOAMMdC1nsNvRBkVKo?=
 =?us-ascii?Q?QrK+3xcjTqbttf9dQR0IQlzty2JqxNtpUYjcEnpcLmlKb+mABmcosXnNFmxu?=
 =?us-ascii?Q?lXqjbBnWnL7TdW7DwboFsDdDCVAMTp3CG/Rn+v8vjr7jBHgfpza08/O7ZElQ?=
 =?us-ascii?Q?86LPlXIo/TIYf9yWa+g14+6m+2m26Ec9bunEkxR+NpSW1wJdhmz5TyJrFuzV?=
 =?us-ascii?Q?56hY2FoZmqibg4/M4vx1y9Q67uHIP6ZBcVj8iWJnAId0IOzPyZap0C3ShVjY?=
 =?us-ascii?Q?BPdnkFZO7I7U0iWSWYC8ZFZWxNANCnBu8DjsK5n6hkxCl8Wh5s11JeSHtrpz?=
 =?us-ascii?Q?PDRl/y65h3C2XE8i5TOeUYOdA1MoEg4xTSMaB8fFgqTIjbsmE9pWpIQuRKBO?=
 =?us-ascii?Q?PKpvtPtxl/dLperOHioI2jz1RYMe09FIOYlI9wUyHl6/3gFfj3gTRGpt6iLQ?=
 =?us-ascii?Q?YKtVTE6GWH2UfLWE3LoZ+3rtU4CWAOY87CxkjH4Lb1kUZovE?=
Content-Type: multipart/alternative;
 boundary="_000_MN0PR12MB597811CF4EBFD6222733812595532MN0PR12MB5978namp_"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MN0PR12MB5978.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1ccd401d-7b3a-44b9-14fe-08df57a03435
X-MS-Exchange-CrossTenant-originalarrivaltime: 11 Dec 2026 16:02:49.1321 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: OcHOF1mr+9tXphwt55hqb1VKCen7WNbrIkQzzc6MN02iFZqmAgaHsYPBQp8bcV+v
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

--_000_MN0PR12MB597811CF4EBFD6222733812595532MN0PR12MB5978namp_
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable

Thanks for the review. Replies below.

> - [Medium] drm/amd/pm: uninitialized upper bits in smu_v15_0_0_get_enable=
d_mask()

Will be fixed in v4: the mask will be cleared before it is filled. The
unset upper bits were already there before this series, and DPM_NVE is
only checked on 15.0.5.

> - [Low] drm/amd/pm: missing smu_feature_init() for 96-bit SMU 15.0.5 feat=
ure mask

feature_num stays 64 as for every other ASIC. DPM_NVE is only read from
the live enabled mask (96 bits on 15.0.5), and nothing checks it in the
supported list.

Thanks,
Ruijing
________________________________
From: sashiko-bot@kernel.org <sashiko-bot@kernel.org>
Sent: Thursday, 10 December 2026 19:41:48
To: Dong, Ruijing <Ruijing.Dong@amd.com>; amd-gfx@lists.freedesktop.org <am=
d-gfx@lists.freedesktop.org>
Subject: Re: [PATCH v3 2/9] drm/amd/pm: add NVE slice power control for SMU=
 15.0.5

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/amd/pm: uninitialized upper bits in
  smu_v15_0_0_get_enabled_mask()
- [Low] drm/amd/pm: missing smu_feature_init() for 96-bit SMU 15.0.5
  feature mask
--

commit e00fe3204b5960540b5c0c9e2832e1affa5d0f04
Author: Ruijing Dong <ruijing.dong@amd.com>

drm/amd/pm: add NVE slice power control for SMU 15.0.5

This commit adds NVE slice power control and clock level reporting for
SMU 15.0.5, including reading three dwords of the feature mask for NVE
DPM (bit 67) and turning off the ENC and DEC slices before the base
slice.

> diff --git a/drivers/gpu/drm/amd/pm/swsmu/smu15/smu_v15_0_0_ppt.c b/drive=
rs/gpu/drm/amd/pm/swsmu/smu15/smu_v15_0_0_ppt.c
> index c6ff61f419b27..7d9bcb8d0bed7 100644
> --- a/drivers/gpu/drm/amd/pm/swsmu/smu15/smu_v15_0_0_ppt.c
> +++ b/drivers/gpu/drm/amd/pm/swsmu/smu15/smu_v15_0_0_ppt.c

[ ... ]

> @@ -576,20 +608,26 @@ static int smu_v15_0_0_read_sensor(struct smu_conte=
xt *smu,
>  static int smu_v15_0_0_get_enabled_mask(struct smu_context *smu,
>                                        struct smu_feature_bits *feature_m=
ask)
>  {
> -     uint32_t out[2];
> +     uint32_t out[3] =3D {};
> +     unsigned int nbits =3D SMU_FEATURE_NUM_DEFAULT;
> +     size_t nout =3D 2;
>        int ret;
>
>        if (!feature_mask)
>                return -EINVAL;
>
> +     /* On 15.0.5 NVE DPM is bit 67: read the first three dwords of the =
feature mask. */
> +     if (amdgpu_ip_version(smu->adev, MP1_HWIP, 0) =3D=3D IP_VERSION(15,=
 0, 5)) {
> +             nout =3D 3;
> +             nbits =3D nout * 32;
> +     }

[Severity: Low]
Does smu->smu_feature.feature_num stay at SMU_FEATURE_NUM_DEFAULT (64) on
SMU 15.0.5?

smu_v15_0_0_set_ppt_funcs() never calls smu_feature_init(), so
smu_early_init() leaves feature_num at 64.  smu_smc_hw_setup() then copies
only 64 bits into SMU_FEATURE_LIST_SUPPORTED, dropping bit 67 and making
smu_cmn_feature_is_supported() always return false for DPM_NVE.

This also makes smu_cmn_feature_is_enabled() check smu_feature_bits_full()
over only 64 bits and smu_cmn_get_pp_feature_mask() stop at bit 63.
Calling smu_feature_init(smu, 96) for IP_VERSION(15, 0, 5) in
smu_v15_0_0_set_ppt_funcs() would keep feature_num consistent.

>        ret =3D smu_cmn_send_smc_msg_with_params(smu,
>                                               SMU_MSG_GetEnabledSmuFeatur=
es,
> -                                            NULL, 0, out,
> -                                            ARRAY_SIZE(out));
> +                                            NULL, 0, out, nout);
>
>        if (!ret)
> -             smu_feature_bits_from_arr32(feature_mask, out,
> -                                         SMU_FEATURE_NUM_DEFAULT);
> +             smu_feature_bits_from_arr32(feature_mask, out, nbits);

[Severity: Medium]
Can this leave the upper bits of feature_mask uninitialized?

smu_feature_bits_from_arr32() wraps bitmap_from_arr32(), which only writes
BITS_TO_LONGS(nbits) words of the 128-bit struct smu_feature_bits.  Callers
like smu_v15_0_0_is_dpm_running() and smu_cmn_feature_is_enabled() pass an
uninitialized stack buffer.

On 32-bit builds the 96-bit path leaves bits 96..127 uninitialized, and on
SMU 15.0.0/15.0.9 bits 64..127 remain uninitialized.
smu_v15_0_0_is_dpm_running() tests all 128 bits, and querying the newly
mapped SMU_FEATURE_DPM_NVE_BIT on 15.0.0/15.0.9 reads uninitialized bit 67.

Calling smu_feature_bits_clearall(feature_mask) before
smu_feature_bits_from_arr32() would ensure all 128 bits are initialized.

--
Sashiko AI review * https://sashiko.dev/#/patchset/20261210192156.2354487-1=
-ruijing.dong@amd.com?part=3D2

--_000_MN0PR12MB597811CF4EBFD6222733812595532MN0PR12MB5978namp_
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
&gt; - [Medium] drm/amd/pm: uninitialized upper bits in smu_v15_0_0_get_ena=
bled_mask()<br>
<br>
Will be fixed in v4: the mask will be cleared before it is filled. The<br>
unset upper bits were already there before this series, and DPM_NVE is<br>
only checked on 15.0.5.<br>
<br>
&gt; - [Low] drm/amd/pm: missing smu_feature_init() for 96-bit SMU 15.0.5 f=
eature mask<br>
<br>
feature_num stays 64 as for every other ASIC. DPM_NVE is only read from<br>
the live enabled mask (96 bits on 15.0.5), and nothing checks it in the<br>
supported list.<br>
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
<b>Sent:</b> Thursday, 10 December 2026 19:41:48<br>
<b>To:</b> Dong, Ruijing &lt;Ruijing.Dong@amd.com&gt;; amd-gfx@lists.freede=
sktop.org &lt;amd-gfx@lists.freedesktop.org&gt;<br>
<b>Subject:</b> Re: [PATCH v3 2/9] drm/amd/pm: add NVE slice power control =
for SMU 15.0.5</span><o:p></o:p></p>
<p class=3D"MsoNormal">&nbsp;<o:p></o:p></p>
</div>
<p class=3D"MsoNormal"><span style=3D"font-size:11.0pt">Thank you for your =
contribution! Sashiko AI review found 2 potential<br>
issues to consider:<br>
- [Medium] drm/amd/pm: uninitialized upper bits in<br>
&nbsp; smu_v15_0_0_get_enabled_mask()<br>
- [Low] drm/amd/pm: missing smu_feature_init() for 96-bit SMU 15.0.5<br>
&nbsp; feature mask<br>
--<br>
<br>
commit e00fe3204b5960540b5c0c9e2832e1affa5d0f04<br>
Author: Ruijing Dong &lt;ruijing.dong@amd.com&gt;<br>
<br>
drm/amd/pm: add NVE slice power control for SMU 15.0.5<br>
<br>
This commit adds NVE slice power control and clock level reporting for<br>
SMU 15.0.5, including reading three dwords of the feature mask for NVE<br>
DPM (bit 67) and turning off the ENC and DEC slices before the base<br>
slice.<br>
<br>
&gt; diff --git a/drivers/gpu/drm/amd/pm/swsmu/smu15/smu_v15_0_0_ppt.c b/dr=
ivers/gpu/drm/amd/pm/swsmu/smu15/smu_v15_0_0_ppt.c<br>
&gt; index c6ff61f419b27..7d9bcb8d0bed7 100644<br>
&gt; --- a/drivers/gpu/drm/amd/pm/swsmu/smu15/smu_v15_0_0_ppt.c<br>
&gt; +++ b/drivers/gpu/drm/amd/pm/swsmu/smu15/smu_v15_0_0_ppt.c<br>
<br>
[ ... ]<br>
<br>
&gt; @@ -576,20 +608,26 @@ static int smu_v15_0_0_read_sensor(struct smu_co=
ntext *smu,<br>
&gt;&nbsp; static int smu_v15_0_0_get_enabled_mask(struct smu_context *smu,=
<br>
&gt;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp; struct smu_feature_bits *feature_mask)<br>
&gt;&nbsp; {<br>
&gt; -&nbsp;&nbsp;&nbsp;&nbsp; uint32_t out[2];<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; uint32_t out[3] =3D {};<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; unsigned int nbits =3D SMU_FEATURE_NUM_DEFAU=
LT;<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; size_t nout =3D 2;<br>
&gt;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; int ret;<br>
&gt;&nbsp; <br>
&gt;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; if (!feature_mask)<br>
&gt;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp;&nbsp; return -EINVAL;<br>
&gt;&nbsp; <br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; /* On 15.0.5 NVE DPM is bit 67: read the fir=
st three dwords of the feature mask. */<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; if (amdgpu_ip_version(smu-&gt;adev, MP1_HWIP=
, 0) =3D=3D IP_VERSION(15, 0, 5)) {<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp; nout =3D 3;<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp; nbits =3D nout * 32;<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; }<br>
<br>
[Severity: Low]<br>
Does smu-&gt;smu_feature.feature_num stay at SMU_FEATURE_NUM_DEFAULT (64) o=
n<br>
SMU 15.0.5?<br>
<br>
smu_v15_0_0_set_ppt_funcs() never calls smu_feature_init(), so<br>
smu_early_init() leaves feature_num at 64.&nbsp; smu_smc_hw_setup() then co=
pies<br>
only 64 bits into SMU_FEATURE_LIST_SUPPORTED, dropping bit 67 and making<br=
>
smu_cmn_feature_is_supported() always return false for DPM_NVE.<br>
<br>
This also makes smu_cmn_feature_is_enabled() check smu_feature_bits_full()<=
br>
over only 64 bits and smu_cmn_get_pp_feature_mask() stop at bit 63.<br>
Calling smu_feature_init(smu, 96) for IP_VERSION(15, 0, 5) in<br>
smu_v15_0_0_set_ppt_funcs() would keep feature_num consistent.<br>
<br>
&gt;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; ret =3D smu_cmn_send_smc_msg=
_with_params(smu,<br>
&gt;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; SMU_MSG_GetEnabledS=
muFeatures,<br>
&gt; -&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; NULL, 0, out,<br>
&gt; -&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; ARRAY_SIZE(out));<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; NULL, 0, out, nout);<br>
&gt;&nbsp; <br>
&gt;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; if (!ret)<br>
&gt; -&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp; smu_feature_bits_from_arr32(feature_mask, out,<br>
&gt; -&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp; SMU_FEATURE_NUM_DEFAULT);<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp; smu_feature_bits_from_arr32(feature_mask, out, nbits);<br>
<br>
[Severity: Medium]<br>
Can this leave the upper bits of feature_mask uninitialized?<br>
<br>
smu_feature_bits_from_arr32() wraps bitmap_from_arr32(), which only writes<=
br>
BITS_TO_LONGS(nbits) words of the 128-bit struct smu_feature_bits.&nbsp; Ca=
llers<br>
like smu_v15_0_0_is_dpm_running() and smu_cmn_feature_is_enabled() pass an<=
br>
uninitialized stack buffer.<br>
<br>
On 32-bit builds the 96-bit path leaves bits 96..127 uninitialized, and on<=
br>
SMU 15.0.0/15.0.9 bits 64..127 remain uninitialized.<br>
smu_v15_0_0_is_dpm_running() tests all 128 bits, and querying the newly<br>
mapped SMU_FEATURE_DPM_NVE_BIT on 15.0.0/15.0.9 reads uninitialized bit 67.=
<br>
<br>
Calling smu_feature_bits_clearall(feature_mask) before<br>
smu_feature_bits_from_arr32() would ensure all 128 bits are initialized.<br=
>
<br>
-- <br>
Sashiko AI review &middot; <a href=3D"https://sashiko.dev/#/patchset/202612=
10192156.2354487-1-ruijing.dong@amd.com?part=3D2">
https://sashiko.dev/#/patchset/20261210192156.2354487-1-ruijing.dong@amd.co=
m?part=3D2</a><o:p></o:p></span></p>
</div>
</body>
</html>

--_000_MN0PR12MB597811CF4EBFD6222733812595532MN0PR12MB5978namp_--
