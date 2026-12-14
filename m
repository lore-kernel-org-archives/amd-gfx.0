Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13374606A32F
	for <amd-gfx@archiver.kernel.org>; Mon, 14 Dec 2026 20:27:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=dpnQGxIA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9E27510FA51;
	Mon, 14 Dec 2026 20:27:43 +0000 (UTC)
Received: from BYAPR05CU005.outbound.protection.outlook.com
 (mail-westusazon11010039.outbound.protection.outlook.com [52.101.85.39])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1A4E610FA51
 for <amd-gfx@lists.freedesktop.org>; Mon, 14 Dec 2026 20:27:37 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UuKg5r55omjaI3OqYBwqOZc/Uj9pFZE0yl/m75yrAkN/PeSQIood50OE76ByploqFPEgImuIvyxjn6sLb92Zj7Uw3ZVRygb112xuI/5fbNO39LcFEOPWq4dcU3oH7qM0kpdxa4Bk2SY6Uz3iY+X3SYqsa7OntpMWx1jLZU7yptzPWuq8yZSHuKAurjGVdcPn65vsdhf3AEaoy/z1grIVxCK1GqLJmN90MVAciYL7A6z8ulQDPOEVZJVkC/O2Ede4htE4ue2tKOeZ8CB6BJzWqtaQFXI9Eaj4XgSs3QVO+78xVyjgEkNt1KOLsq9utYHpCD8FUN8ZdBUGjvTb4p5wRQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4a5nmpCT+KIiiueN64N5x59cJG3CWiACL12KV2DBnc8=;
 b=sRYLr88LJaUgIVXQJfLuovpNtSND7asosbzcHPzc7LQgjo2qAtCH1ep2FCMuZ0O272c/uZRkKbfXq3TgV6cMtVwI8aFCcJhWavNM8rOihsiYWztIeZILsz2/7idYEfVhPDr0EDB1LIq3aoN8tLOi197H6P1Pvd7wJOvqF8IfD9XM7tvv5P7YxZ8kPgQSrEGSvGn25BVxdr7AHuLA5hAZ2LfBjmnP6jb/20dCJEgAuOKGVwKjplcw0AF7AVXzYOwRdIy3mktKikM/0OrunthWd00ICM0PHR9e8d2av9pF1myyncS5Cn9nbltczL1N+daZWtg7Mw3ts9ifs49I3CWf7Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=4a5nmpCT+KIiiueN64N5x59cJG3CWiACL12KV2DBnc8=;
 b=dpnQGxIA2WkJ8n/VobBCGlLtl8NGaqDC5FXJWJOTE6OmyUHZyuEkWui6Pa+BJgcVPwap0Aojd7jJaA6eF/R/0yv5iEXuX3tDJ0zKgrJt5L6z0vVPPhWaQTjnUHN5xWD27i1RpUgXF8sL0HJRRu1nid1KuKu+8TouYgDGs2LVWo8=
Received: from SA3PR12MB214768.namprd12.prod.outlook.com
 (2603:10b6:806:53d::12) by LV0PR12MB193244.namprd12.prod.outlook.com
 (2603:10b6:408:3f0::11) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.17; Mon, 14 Dec
 2026 20:27:34 +0000
Received: from SA3PR12MB214768.namprd12.prod.outlook.com
 ([fe80::fece:244b:def:9ab0]) by SA3PR12MB214768.namprd12.prod.outlook.com
 ([fe80::fece:244b:def:9ab0%4]) with mapi id 15.21.0709.015; Mon, 14 Dec 2026
 20:27:34 +0000
From: "Sierra Guiza, Alejandro (Alex)" <Alex.Sierra@amd.com>
To: "Chen, Michael" <Michael.Chen@amd.com>, "amd-gfx@lists.freedesktop.org"
 <amd-gfx@lists.freedesktop.org>
Subject: RE: [PATCH] drm/amdgpu: send MES limit_single_process change on the
 scheduler pipe
Thread-Topic: [PATCH] drm/amdgpu: send MES limit_single_process change on the
 scheduler pipe
Thread-Index: AQHdjAk8LlIa+2vtcUCe2sdLzkumMbdc+uuQ
Date: Mon, 14 Dec 2026 20:27:34 +0000
Message-ID: <SA3PR12MB21476836791559815B721DB1D3FD502@SA3PR12MB214768.namprd12.prod.outlook.com>
References: <20261214202456.259178-1-michael.chen@amd.com>
In-Reply-To: <20261214202456.259178-1-michael.chen@amd.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Enabled=True;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_SiteId=3dd8961f-e488-4e60-8e11-a82d994e183d;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_SetDate=2026-12-14T20:27:10.0000000Z;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Name=AMD General
 v26; MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_ContentBits=3;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Method=Standard
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SA3PR12MB214768:EE_|LV0PR12MB193244:EE_
x-ms-office365-filtering-correlation-id: bbec4be3-5ab7-4442-3d44-08df5a20afd5
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|22082099003|18002099003|38070700021|10067099003|261009223027099003|261102123227099003|261026140227099003|261021121427099003|261022105027099003|261028144727099003|261022075727099003|11063799006|56012099006;
x-microsoft-antispam-message-info: SBaPOg1YF9aaIlXm6hXHEh00LG+4U4Ur3Z6tKCJ6dqk36DN3U4r2mKI7Guz19GzrPAkI7ksvVTaoMo8HGq7D6+IQbscGFBDfNGRRZ9iXSlGg4th6JDyoQj/dT3Q5kbHAoKlSyHnSr658k3TG2WD+utZA5BlatSfY7KWXbaBlz5jBXTdYtVCWkwkRgXONI6QyfJ3XZJnPJLbXANxjSKqtXmZesn6jahGa+wAWkVGPIxlAb70XD43FxxXJF56qR9GeE/1D9D0w9kNJpoGW+FYlEhvMyTybVOF5SA8Op1Tv6FM4OZnNAKk+BpPNDnc/3RrqIbX1jeLt60ODGj5BLZ2C1rl9WUYCS56NpNhyjMYjPxtJyu6osnM3SsIbN+i6itmSAIlcBw73N23Kc/ChEeGi/HmwDHDdBQOE71Kfmtl88w1p8g7DraJz7/bA9Ya95DzdjbJFOGyjTi8qwYiunLSJfGcVcG2m71cO+HkyoDX4mKxM5qrHDt1pzA5SzFbOFDEp+wUHJGGKiD1B1UA+19JjK49hKV6t67xAOMT7qiQAMO9sfa0C1WlKI68yCm5AFwu70zRJIeu2Njn7C/cvDAIH6MOkTNDuynpveb3H1M/15Tae9WjIW50LyypS1W7pzexJsUOiDQvFpGX+y51o3on2qyK39ZhmBLU5Ix6VXIrutPLnR/HFL4Ef1dZ9yaIi8mwb+Ev6ldI+6bzONrRVMQ/pCOvzgXewm06cGeF953ULtVk=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SA3PR12MB214768.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(22082099003)(18002099003)(38070700021)(10067099003)(261009223027099003)(261102123227099003)(261026140227099003)(261021121427099003)(261022105027099003)(261028144727099003)(261022075727099003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?BC7Uuqjmw+K2Sp7aeJT2H5Xid7LhPOdSzzirB8J785XWO4f9pa/BBspqjQ2g?=
 =?us-ascii?Q?cMVebVuRJUjMY+SBc5KO3lWkXtir44qqXDKmNmz5le3k9uEHidJYgRf98AvO?=
 =?us-ascii?Q?iBZjE3anNbK51IdIwySleTC1TrY+z4Ytad+l9XziVQ/jq7usUPyhUcsr5KoW?=
 =?us-ascii?Q?GigHq6yKF+LZxBW9ELdarKwfKtlVdVfcG8y6NC2OmVynDP4DkkKKhypFH3gV?=
 =?us-ascii?Q?iRcxPFe07dS0oDRCf9yYm6YM+kLgtWsYmHdzgAqOZBh5GL9DtZTR+sERcaCf?=
 =?us-ascii?Q?k6adRHXDdHtie3SZgxeLso5uNiWLRKY4c2EJIXIzA1JVD0N1SQZC56CThh/N?=
 =?us-ascii?Q?E9e79gLuKskp9gEqseDMHoEsxq3dNzUnOyhwTNuPrg6ZAlmqYH9QczdugH4Y?=
 =?us-ascii?Q?OZ3tTwPaz5AvvhNyoCjCzSTJPNe7UXsupmqtI0LejcVrUNsyvoW/TfTij2i2?=
 =?us-ascii?Q?ggv1N//60E5qTavXmkNItlM81FtkEpWaI++LAC5jIYJZceFO2YM2FYf6Kysy?=
 =?us-ascii?Q?1Sm+NUYGX3ptO1FGH5YnKf7S5ewWlwmCadw6c8EXdHR6WIf+Nhz3C5G60oDh?=
 =?us-ascii?Q?8hhJfWXE5PdTTGYXzQj0X6kEjjdQitYdm1Uun2jVM48cTb1jkgpzvfu4rKLN?=
 =?us-ascii?Q?qLxz4he6QB6Ek1w0bHMNdnUf18kP7OP0W1obyOp6OEPym3WPUNZoxVKbSKPD?=
 =?us-ascii?Q?qRszOoS1aIoaRO0qVB6zOTW8MBMRIXUv2nbUPxbyMh7biHfOaOto+RMcz7pZ?=
 =?us-ascii?Q?x5hQr81aYnt8PVpxHjFsW2GUsLorWnLyCsdzybpFjGft6B8M7Vqe8o+1h6SM?=
 =?us-ascii?Q?tVMoJIaBEt1Ne9YUo+VFOjZx700Eo7nMiqBzolxKmHAFUVAeQSF7N7k79pMV?=
 =?us-ascii?Q?Ft3G/XwvuxwCfdrS5IXq1Re/NVvMaL5/n7kj4RHaIXwhIpsM2OjOURQDPeQv?=
 =?us-ascii?Q?JDDKjm31pldwbzfwZm/qWA5Z+1WdnWzIt1mB2u8wZ47ktbOXJBw4XiBNhoWM?=
 =?us-ascii?Q?Y9fumDFsEzPrUR5lqAZIORWDZDAAGtxTUj+11W7jH5ZHCnPEFJID7Dnz5rMR?=
 =?us-ascii?Q?ddKRFaLxWJ8Dyp8hOJvVvab+QNp8s3kRElc2mZRtN1rkLewJ8nysihx1hCk+?=
 =?us-ascii?Q?jgFFD0367eO/OpQ463EpeBTpcsVW02UAjwsdyrQeEEJxn+P/oawfN0X7jcmP?=
 =?us-ascii?Q?C84M6iCAi2jnTGJRdk+8MO3fZ/Z7pve26+aVL/wIXzejM7f2XIIj0sZyH58a?=
 =?us-ascii?Q?NHEr8LadptnmOfX95xG+SJ+kCTyY5TD61LAnzjr4DluOC9/kYHqUZR+enYR3?=
 =?us-ascii?Q?JVQbbmIZdQ+iaNzQALezsdjzO2U4Rl9XA/VbCVHnywz45Jd7qszJy0Rmk7uW?=
 =?us-ascii?Q?5nlkAYn4RqVQC74rIHvuZUDw17yYKwhBABdNXV4mQVpD5APT40l6DgpwPIL1?=
 =?us-ascii?Q?FF78N1WNdwUu8pnyeJp/hl99xOpzUSq6xhkp/kL4uL5NC0Vv4z02yLHh8fxX?=
 =?us-ascii?Q?W2DS750SCdugSW6ByLx7chP4dw839CaFU89N/iFtyTHfiAFVWHaUM0oTIeT2?=
 =?us-ascii?Q?GSsmNs2QDftNvwhnI9MQMF88zkEiS388oZUlt27qnkcJ/oEeNmXREdn97Oxw?=
 =?us-ascii?Q?stxkc+UyRF3djLc2c+D2rayVBVr5ER0siscDHNCnDtgjgvWUVaSAoMSeaDmH?=
 =?us-ascii?Q?s63VvRB/2vpeYc0MXk7uoLBAZucK/wRlZQjV1/kghem12M5C?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SA3PR12MB214768.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: bbec4be3-5ab7-4442-3d44-08df5a20afd5
X-MS-Exchange-CrossTenant-originalarrivaltime: 14 Dec 2026 20:27:34.5295 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 5kM5z4mF4VjzkaoXno7a9pMXP/ktgf6QSPQ47SWM2DigLPPXgdkGXOBHPAJrphlEhCQR1zsoU++kOTP5eNc4IA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV0PR12MB193244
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

AMD General

Reviewed-by: Alex Sierra <alex.sierra@amd.com>

> -----Original Message-----
> From: Chen, Michael <Michael.Chen@amd.com>
> Sent: Monday, December 14, 2026 2:25 PM
> To: amd-gfx@lists.freedesktop.org
> Cc: Sierra Guiza, Alejandro (Alex) <Alex.Sierra@amd.com>
> Subject: [PATCH] drm/amdgpu: send MES limit_single_process change on the
> scheduler pipe
>
> MESAPI_MISC__CHANGE_CONFIG was submitted on the KIQ pipe. Force it to
> AMDGPU_MES_SCHED_PIPE, which is the scheduler that enforces
> limit_single_process.
>
> Signed-off-by: Michael Chen <michael.chen@amd.com>
> ---
>  drivers/gpu/drm/amd/amdgpu/mes_v12_1.c | 2 ++
>  1 file changed, 2 insertions(+)
>
> diff --git a/drivers/gpu/drm/amd/amdgpu/mes_v12_1.c
> b/drivers/gpu/drm/amd/amdgpu/mes_v12_1.c
> index 54657c958dc5..a64dc96a01c8 100644
> --- a/drivers/gpu/drm/amd/amdgpu/mes_v12_1.c
> +++ b/drivers/gpu/drm/amd/amdgpu/mes_v12_1.c
> @@ -660,6 +660,8 @@ static int mes_v12_1_misc_op(struct amdgpu_mes
> *mes,
>
>       MESAPI_MISC__CHANGE_CONFIG_OPTION_LIMIT_SINGLE_PROCESS;
>               misc_pkt.change_config.option.bits.limit_single_process =3D
>                       input->change_config.option.limit_single_process;
> +             /* The scheduler pipe is the one that enforces this. */
> +             pipe =3D AMDGPU_MES_SCHED_PIPE;
>               break;
>       case MES_MISC_OP_SETUP_MES_DBGEXT:
>               /* The log buffer attaches to the pipe that receives this p=
acket.
> */
> --
> 2.34.1

