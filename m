Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BB3A606A31A
	for <amd-gfx@archiver.kernel.org>; Thu, 10 Dec 2026 13:59:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mail.etsu.edu header.i=@mail.etsu.edu header.a=rsa-sha256 header.s=selector2 header.b=ZiN0jxp+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 37BF010EC24;
	Thu, 10 Dec 2026 13:59:42 +0000 (UTC)
Received: from SJ2PR03CU001.outbound.protection.outlook.com
 (mail-westusazon11022110.outbound.protection.outlook.com [52.101.43.110])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D269910E079;
 Thu, 10 Dec 2026 09:12:36 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=VWaQjBQv24LimdKDYSbUt+E/WCVzdMyDScDAACOqssK7kB3ybPKV/NlWZqPXOcizsEUjHhcwEyI0GJ2Z0hv64d92z2uY5rNmTLoce9tldSMeAUJd7QZyqCd6xIQ4LyiKnQUiXckIvX9A1JrPaPs5Tbtm4dcN019xwuHOzWwscpXYczkMdWtj3SFIVHEbayjwwTRHoUcuBzgtmlS9QjkY+NJ0driDD6ZzwcRqrQG3GH2SkGE4VIwx5Ynj1oamzJQQnghtrripBCLVBzRJMftDxdwKdXG2c8AR+8L062leBBGMg0/nykkRgI28McAl3ZrU8as4fiEoyXjOdl7Zy8yajw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=zt94IWS/dzq/AESlZ52e4NfNeDOb7ShyiDZ1gzQJAnY=;
 b=o3l6UtX0Si0eeVp4WdKHia8ZbJJoehznx5m+EC36Or4HIEhKEsDMHbUDEnOKgsT28AcYAh49aXpn0R+i0cEtDzypDoFCVgwr6eyUkt1Cuo2uNhsFRPwHmKOPV10MqfgI2V1VsKjNFArmtJ0MxPk3NyNnE0BnYH7llunz1BeSin3x+ESynzvRPYZZKmuT1yM1uSJGQIDnvxFMponX+gegRSUgsWPOTxe9Ax/xOtIc2HEXF+/LFJyKPQmNjY5xcmU9pkq2qHxUvj9k8ot9b4kSU3XE5cyqn5pRTZovh9ZcDKIV0GLzuHScMsGvERCbuAxa3+Op3LDzVQJDKY4Y6pkZMw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=mail.etsu.edu; dmarc=pass action=none
 header.from=mail.etsu.edu; dkim=pass header.d=mail.etsu.edu; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mail.etsu.edu;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=zt94IWS/dzq/AESlZ52e4NfNeDOb7ShyiDZ1gzQJAnY=;
 b=ZiN0jxp+T5NQWgI9GC41Vg1hcapmUGL5fIPScDF1IMgxC0UrGTa5CdvWXa4O2Q0uo9j62zQ6J8sfSS00+hKSV52j8YQ0LIGZ6dgRLpqsRPdOFQXA2nGo/Vp/RbL738NjIXz1abZHYhh0wCD1/Aq9Zk2PDQ6pBfYEWN1eJHHBBCWTPn/Qh2WKwOmdE0OxxOGe+JadXJR0ymahxVJYCYry1aGpouCsdcpNpbJyqSl10Y65APCLxs9F18q9GfOKVZGzzpYyKf3eY2C2O8PrOwHHhV2F2JdxYokaqPiTzgA+BL/K1KzFXVV/Z5eia9TYIImOufkoU6V64DEHqOJSylkNmw==
Received: from EA2P222MB0664.NAMP222.PROD.OUTLOOK.COM (2603:10b6:303:24f::13)
 by SAWP222MB1371.NAMP222.PROD.OUTLOOK.COM (2603:10b6:806:54a::12)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 09:12:34 +0000
Received: from EA2P222MB0664.NAMP222.PROD.OUTLOOK.COM
 ([fe80::273:2936:ba29:b9ab]) by EA2P222MB0664.NAMP222.PROD.OUTLOOK.COM
 ([fe80::273:2936:ba29:b9ab%5]) with mapi id 15.21.0688.013; Thu, 10 Dec 2026
 09:12:33 +0000
From: "Horne, Joshua David" <HORNEJD@mail.etsu.edu>
To: =?iso-8859-1?Q?Timur_Krist=F3f?= <timur.kristof@gmail.com>, Alex Deucher
 <alexander.deucher@amd.com>, Kenneth Feng <kenneth.feng@amd.com>
CC: =?iso-8859-1?Q?Christian_K=F6nig?= <christian.koenig@amd.com>, David
 Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, Lijo Lazar
 <lijo.lazar@amd.com>, "amd-gfx@lists.freedesktop.org"
 <amd-gfx@lists.freedesktop.org>, "dri-devel@lists.freedesktop.org"
 <dri-devel@lists.freedesktop.org>, "linux-kernel@vger.kernel.org"
 <linux-kernel@vger.kernel.org>
Subject: Re: [EXTERNAL] Re: [PATCH] drm/amd/pm: keep smu8 sclk level lookups
 within the table
Thread-Topic: [EXTERNAL] Re: [PATCH] drm/amd/pm: keep smu8 sclk level lookups
 within the table
Thread-Index: AQHdh8xDhipqsMfVH0C9p3OINC8DUbdV+eb1
Date: Thu, 10 Dec 2026 09:12:33 +0000
Message-ID: <EA2P222MB0664EBA6DCFFBBF8232C22EDE0542@EA2P222MB0664.NAMP222.PROD.OUTLOOK.COM>
References: <20261205-smu8-sclk-lookup-fix-v1-1-e16f35ce434c@etsu.edu>
 <21994ba70a617f860fb373d348e559ab7b3a0dfd.camel@gmail.com>
In-Reply-To: <21994ba70a617f860fb373d348e559ab7b3a0dfd.camel@gmail.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=mail.etsu.edu;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: EA2P222MB0664:EE_|SAWP222MB1371:EE_
x-ms-office365-filtering-correlation-id: 8f46aa55-4561-4841-dc72-08df569db9d6
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|786006|23010399003|366016|1800799024|376014|7416014|18002099003|22082099003|10067099003|38070700021|56012099006|261102123227099003|261022105027099003|261021121427099003|261028144727099003|261026121527099003|261026140227099003|261009223027099003|4143699003|11063799006;
x-microsoft-antispam-message-info: 7+F1tUIhY4QI8mBI3g+aSQ5/Goc2CYVhU2yWLs6yIujSNE/6k7mbdfQ/46CymPk3ok2+YhUnDKu3qFJmGUVIJnuEvcSyyFlI5Wh/nE7vMKygtomgOhmKbbgxBKUAASn2bD2zhcMJbHcybDWrnBTlb08sqfqdiNW2jH3APwAd3SMw9cUUYW8yviywrpmG76+KyvoQng8vREW+3u+skFXg8kyuTSZfEGQafJoDthb9Igno43xH7/MPLG/5UEDKSC8kHj+3lUNY4MfCsb+xCdH6ypnE4/UnDA6JeYjC7Lp9e2+gb7ts8u4Af7nTIbP1ryhxpzV+n1GwateYwR6ajM3VjH+Ra8S5vbvc5sDKxGtmKLen5QsOJHyuT3gJ7NdehGWKV/GO6mvEOuqk9ao3c5WLaVosymT8xvmzMiLoXMBAUeJ4bBCi/vnKrBz6wyMio++etRu4P9ECQAwt+Sk9+GpuZsse7IcKaKBTThOmoY/0cO3Kt2FtEcbY5Y1X62XARBQnR6UEVSc6vk9ssY70VTXkJ96qlyou1rayfa1V//5gP6pHE+eQISGEV28dntEOlzd0rLcsGcKErE/o11no5p/Zcz06pAWsbff79l+brcjR2wCae3EmVhHc/xB08y0gfIYt4etWCa+FXHQ6yN8aJKrjimxcX17YgR1V0dNuUhylZewHFEsLoQ8xL/vit55wBuv1LaIxqD4+G0TNZdaD/eZIh1BoNaSu2X9aulqr5R+0l3k=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:EA2P222MB0664.NAMP222.PROD.OUTLOOK.COM; PTR:; CAT:NONE;
 SFS:(13230040)(786006)(23010399003)(366016)(1800799024)(376014)(7416014)(18002099003)(22082099003)(10067099003)(38070700021)(56012099006)(261102123227099003)(261022105027099003)(261021121427099003)(261028144727099003)(261026121527099003)(261026140227099003)(261009223027099003)(4143699003)(11063799006);
 DIR:OUT; SFP:1102; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-8859-1?Q?+dgPVsGgAX3v0ZsZPB/wnmpaDuj9MrJe+rrYGHNooxYaajE2wq5JrvrXsR?=
 =?iso-8859-1?Q?0hgSnBxuaTAQ9gQuIqMy2uUqwOjj6QKMH0us06rCYBYnbe/T/cII6Whhxa?=
 =?iso-8859-1?Q?t5RfymP0glSWlfZZ1bJMczTOKHVRphhzzkiVnYO430cz2jHhkBWNyc4+FQ?=
 =?iso-8859-1?Q?Ef94iG1ZNCp/PIlYHQgKPqBWAb2gJaLs8t0CoKUmyzbwKN4jdV492a8hZY?=
 =?iso-8859-1?Q?1q2OdCyGoF8UdgHaF/chAKC74vwMgDR9cp9CULSzyBD6Meycyt0x4ALJAC?=
 =?iso-8859-1?Q?diTHqBSStdZ05dfY2ncgMTDD5OES2NHF3YXcG8JAoONeKzPk4xvXWbvdlN?=
 =?iso-8859-1?Q?xnO2HrOB26mvC6C34uhxtsuwtbLQWMBA2lcFT1xg72+fIvkvoZCqZ0dp1Z?=
 =?iso-8859-1?Q?Un1d1gzpTK+ZD5pwM85AciW8BqrA6bwocNyiW2Y6sU0InxXrvRES2lV6VX?=
 =?iso-8859-1?Q?c65g23aeAzTj9zphe5CP0qdF5MXhkp7egT6/+2D/mphywXiH7y0YV3b9EW?=
 =?iso-8859-1?Q?uv38f1DvrjP8AtYCCUfrJN30wGJZy2ZGEgzji5yrm5sFobouBwDzRRTDXi?=
 =?iso-8859-1?Q?+HkD6n+neWigYPolH6kG3yfmuuAPKdZ+fFLF6UuX7BOQw1Ret4/crmGyeF?=
 =?iso-8859-1?Q?fIijG1DCh2HznnHE+tMOfninOK6EglbpOSz3bODRhWThEI6v2FBqKVgVIS?=
 =?iso-8859-1?Q?Fa8fympECzXwXGnPz3ygqBucqKdYyVI9Boz2a4VSZ4qZMKX7JeJMdoM2az?=
 =?iso-8859-1?Q?V47KUphnHagf2cyUulji4VdEjoD16vGUkRrOzqf5a4tVhPkIppqWqdI5uR?=
 =?iso-8859-1?Q?as0/dmoAkSv24nDpPR1+ori2WeN2MUwB3vhnokM+qjiRQQqYptJ9zwfnUP?=
 =?iso-8859-1?Q?YIAk6U6FI8RH5keWOjjEImmVl+3pavo4E7omKY47MYJlkoHogK/C3E7ko8?=
 =?iso-8859-1?Q?6c0yN4sRGhOCE7uemAHNKGc5bzDqeSCQ54no8EVKftDbuEQO68cQJ4MjhS?=
 =?iso-8859-1?Q?RMQDewcHYScJ/RSMjqvd601KMto32J7HgQ5R7M+WEg2KDcNxR6pgwPjMdm?=
 =?iso-8859-1?Q?U3wk2EorR/9fBnKgdJpAhhZ2ftQnaop2hh/rTrQJDo9SedPqcgp9Ha+tOc?=
 =?iso-8859-1?Q?NgercewMuZ6eI47LmwB/K3ZNLv9Tf9LWIa4hILSe3zc5DJkSvYEcllUFbj?=
 =?iso-8859-1?Q?jGIBQJFpxBC31TY6t5Iu3M3rn6x4K1JUlEeLnnmwLfU9NAXKSfipGR6nHS?=
 =?iso-8859-1?Q?fJR0N0vA33UvzOBpVmW+31SMQaeR7El4hU5y8U8SoihzHnI3w57y2+OgAK?=
 =?iso-8859-1?Q?DX3wucvBTaVwuo5nmBWqRwmVAmDvEzFtzjMkWP42b7E/VW9vV9kds42nGb?=
 =?iso-8859-1?Q?BiUAZVM2Mafa3IyudsQDbuxXAjSDe2N2Xnr2xIst/AndOH4/CHFJApvzG8?=
 =?iso-8859-1?Q?IFG1QQWVaYQzNvmEjRTs5Cxwu5+XUBMmV+PunzUnR9TbHvTtcGDZ7Kqruw?=
 =?iso-8859-1?Q?iG5jIzzi2ZLQHUmyxc6jQPkIqtH8uvI9SCT93uN9BJBasFFiyng/RUP3++?=
 =?iso-8859-1?Q?W1JQE+0PTNt3+1viFh3sAcnWk64EKZR2MRiCjepqLZ/Ay+cZ3Y0JNlq1C5?=
 =?iso-8859-1?Q?BYDS1QeMK7hzRt3LDypgMOwi9UA+CbZVqrMqPxyxzBC+9O4tvb5O1FeeaR?=
 =?iso-8859-1?Q?FQvAjI5G2TDJaUm4MxHunnpBR/bbTBUgvWq5Pyv83JzVKwUrYqXrOQ6IUg?=
 =?iso-8859-1?Q?dwUQYDMYZ9VjRh1L/FlXnzzF2viugbjBcJzEiOKWqrYjkH?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: mail.etsu.edu
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: EA2P222MB0664.NAMP222.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 8f46aa55-4561-4841-dc72-08df569db9d6
X-MS-Exchange-CrossTenant-originalarrivaltime: 10 Dec 2026 09:12:33.7040 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 962441d5-5055-4349-bad3-baec43c3d741
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: dBdWdFlpy6e/LYhZte7XcCRJEnL/9VPirFmGSL1bV6PEAIt9BZs6ypxcTkSJWByxNUTDmvb58q/z44Ajyrbp2w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SAWP222MB1371
X-Mailman-Approved-At: Thu, 10 Dec 2026 13:59:41 +0000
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Why are you mentioning the display engine's minimum clock?=0A=
> How does this patch affect that?=0A=
=0A=
With the VBIOS levels it doesn't. DC rounds the display's minimum=0A=
engine clock up to one of the sclk levels it gets from powerplay=0A=
(determine_sclk_from_bounding_box()), so it never exceeds the table.=0A=
From the code, it can once the levels change after DC has read them,=0A=
after an overdrive underclock of the top level; the overdrive series=0A=
covers that case and names this fix as a dependency. Here the sentence=0A=
is wrong, and v2 drops it. The case this patch fixes is the bootup=0A=
clock (200 MHz here, below the 300 MHz lowest level). A trace after a=0A=
resume shows: 6.18 sends SetSclkSoftMax with level 0xffffffff, and v2=0A=
sends level 0.=0A=
=0A=
> Why do you cast the table count to int? Is that necessary?=0A=
=0A=
Yes, without it clamp() fails to build with a "signedness error": i is=0A=
a signed int and can be -1, table->count is unsigned. v2 uses=0A=
clamp_t(int, i, 0, table->count - 1) instead.=
