Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BB33606A327
	for <amd-gfx@archiver.kernel.org>; Mon, 14 Dec 2026 16:06:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=P0KQ3YmH
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B4CF710F789;
	Mon, 14 Dec 2026 16:06:16 +0000 (UTC)
Received: from BL0PR03CU003.outbound.protection.outlook.com
 (mail-eastusazon11012040.outbound.protection.outlook.com [52.101.53.40])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 12C1410F796;
 Mon, 14 Dec 2026 16:06:10 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=THJosZg0SpWxTnd6wuLzoIXkui83sfAViYUfLmBK/6PEwEirHM93GxXwNN13zbZxOh9nMCApuM2SXMrRcMD3DE243evHqHZBSM2X4BpJtIU9pA2Bf1Hbl+qsWWKw3KVlCQFSQYkSDLMxzDbtnvu/cBT8jPGto/9KTlTNvQCJHzdsufDnCPNrsosWaSYk8+K0siao1/eDaFTsizDXAnTCoFu1+Wy7KhbOB169ue6XiVgdCh65JVD74fcIoNGl5dZrEYVTvRkdNQHH6jDuY8WGzw3jGweLI2QUJ2dBq9McQ58mf/noMlVa5/1CGXF8jUeJYoYj7cEKxSOR6657Q/TH+w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=YDDNRMCiO9fsJk0/HSlVLIvIM4+A40q3f/EPfog7pHI=;
 b=GuZm/TdFIsph0KtQ7ha0D0qZ9KKv5YOmHWvMtzTLQem5K0tUcA0BT1rf2NTW4UWSvc5TpU9TVxyvO9jlz4Ml+Amqwg+NwUM7WA6oVVwNZhZhNGKdm1Hd+ps3wYkRwCFMVsDfjKk/0sxmS0cABZv6jUMfbr2sJVn4iP+W2pVCAltfuGCaCtb35hE/g38PUl1AONgCdOTvsDtra29eJOO0YbzfzwmlGnkl+x7qS3+kiXSRe9riKuTctsXXDZPpW4XFR3VrKJYcRiufOk3GfgUgrSiIS1uXf4LCoAvEIwU4h/Nzomd8uXTWrYdl8IUPDBwGWO+QOdT2gt98PDiXBZ51uQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=YDDNRMCiO9fsJk0/HSlVLIvIM4+A40q3f/EPfog7pHI=;
 b=P0KQ3YmHYrnwFjpLHbUKGpUVtk8/76vgdn0hmlps1YNypVjzHP51gyA8EC48ETo+QXY9l+t6l02RuJkpPpjVTB+6UKJk8BKos+cuOc/Q4bgAvip1joztdZe2jtP/YWzsgDDEdFYl8p7xUZnDRzI76jmi+DgPUe6ikfvNeaRY1QM=
Received: from SN7PR12MB8769.namprd12.prod.outlook.com (2603:10b6:806:34b::12)
 by DS7PR12MB8274.namprd12.prod.outlook.com (2603:10b6:8:da::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.18; Mon, 14 Dec
 2026 16:05:53 +0000
Received: from SN7PR12MB8769.namprd12.prod.outlook.com
 ([fe80::e094:b6a7:4598:8f1a]) by SN7PR12MB8769.namprd12.prod.outlook.com
 ([fe80::e094:b6a7:4598:8f1a%4]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 16:05:53 +0000
From: "Deucher, Alexander" <Alexander.Deucher@amd.com>
To: Matt Turner <mattst88@gmail.com>, "Koenig, Christian"
 <Christian.Koenig@amd.com>, David Airlie <airlied@gmail.com>, Simona Vetter
 <simona@ffwll.ch>, "Pelloux-Prayer, Pierre-Eric"
 <Pierre-eric.Pelloux-prayer@amd.com>, "Ma, Le" <Le.Ma@amd.com>, "Lazar, Lijo"
 <Lijo.Lazar@amd.com>, "Xiao, Jack" <Jack.Xiao@amd.com>, "Zhang, Hawking"
 <Hawking.Zhang@amd.com>
CC: "amd-gfx@lists.freedesktop.org" <amd-gfx@lists.freedesktop.org>,
 "dri-devel@lists.freedesktop.org" <dri-devel@lists.freedesktop.org>,
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, Jatin Kataria
 <jkataria@netflix.com>
Subject: RE: [PATCH v3 2/2] drm/amdgpu: don't unmap legacy queues through MES
 during reset
Thread-Topic: [PATCH v3 2/2] drm/amdgpu: don't unmap legacy queues through MES
 during reset
Thread-Index: AQHdi9bHu87b5SyNTk2Xs5qFj5vz6LdcscdA
Date: Mon, 14 Dec 2026 16:05:52 +0000
Message-ID: <SN7PR12MB8769562AE73A95BB07D48E88F7502@SN7PR12MB8769.namprd12.prod.outlook.com>
References: <20261214-amdgpu-devcoredump-fixes-v3-0-27bdb51dc5af@gmail.com>
 <20261214-amdgpu-devcoredump-fixes-v3-2-27bdb51dc5af@gmail.com>
In-Reply-To: <20261214-amdgpu-devcoredump-fixes-v3-2-27bdb51dc5af@gmail.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: MSIP_Label_2d0b1989-8fc8-4a69-bcac-d46889461ba5_Enabled=True;
 MSIP_Label_2d0b1989-8fc8-4a69-bcac-d46889461ba5_SiteId=3dd8961f-e488-4e60-8e11-a82d994e183d;
 MSIP_Label_2d0b1989-8fc8-4a69-bcac-d46889461ba5_SetDate=2026-12-14T16:04:06.0000000Z;
 MSIP_Label_2d0b1989-8fc8-4a69-bcac-d46889461ba5_Name=AMD Public
 v26; MSIP_Label_2d0b1989-8fc8-4a69-bcac-d46889461ba5_ContentBits=3;
 MSIP_Label_2d0b1989-8fc8-4a69-bcac-d46889461ba5_Method=Privileged
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SN7PR12MB8769:EE_|DS7PR12MB8274:EE_
x-ms-office365-filtering-correlation-id: cfd66f91-e5dd-4dbe-71e3-08df59fc210a
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|376014|23010399003|366016|1800799024|4143699003|5023799004|11063799006|261021121427099003|261026140227099003|261022105027099003|261022075727099003|261026121527099003|261009223027099003|261021123027099003|921020|18002099003|22082099003|56012099006|261028144727099003|261102123227099003|38070700021|10067099003;
x-microsoft-antispam-message-info: ZVS1Jrkf8m3LXK/LhSrMrcH5G6OscF11T1vrmwdwz1WIwU5mo9D3MmThoDXlH3+oV689sBI7QdqWOB+AlKBJEDIO3/blLEU6j9Q7djapI8XSZRJl8YRTlVDZTnawjBGGXwToAipWGNfqtShRRhOYlldFe2SvUdail7S60R3aUwx/jQeckk0iuPMbT8XvxOE0aXb3lUopI5lbayfGBthMBx01pl12o4F+Qc+zpVbXfspre92MbTdfoViGZTfGgEfbDsljj0u/D7k673AUnwVSsoW1okOSPr8JYAWkod6HXtyTT5c0Rd+xS2V68kVGFVSRRrMqYtYZSt2LAhMPXikqdjrEA6naA20jv9c6IMGhKAIiWkZmJvidGOvnt/lT6FMyDcL8vY0VUi6GHl+QZaCWX7dKe4rBXZ0ho4BSCiy6yv2MXI8Gye8FqRWIrzgpphpav6YakHdku1iBVSPXI2carQVeCIVDKOHycaugEqDp6dnLG929Vv3aVWbMPBJn7yaZUWScXAqAzDZHggJHToJl5wbG5DNKX2HjSCO8R52mhh6yB7JLKAJkjLuRrmIk+kk0L0NuYQ24Vrta5EcqeRP7SjzkA+sFWWMJ7mb+F154ppRSIXoNoy8okQikB69NDfRyI3b+MhqUxJcT7ScHyyvZRHoq1KPlYyUZPd18vXBUVoUyLJN9OfJSYEDM03BVYzT4vQQW5HNTGndwe8F8pKPZEYj2DjH9B10eW6YqQ4DVEVVAnS2HwFqmog08aJd3j51G
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SN7PR12MB8769.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(4143699003)(5023799004)(11063799006)(261021121427099003)(261026140227099003)(261022105027099003)(261022075727099003)(261026121527099003)(261009223027099003)(261021123027099003)(921020)(18002099003)(22082099003)(56012099006)(261028144727099003)(261102123227099003)(38070700021)(10067099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?UG5WZUcvYzdidi8vRlVhUVlYZGs2Mzk0ckp4VkFJc25hd0c0eGljRU1nTk5n?=
 =?utf-8?B?STVnOUQ3dmlsMGJNd1pvZjhKa2hQUWx3R25OMklnZjhPY3lTT1FZSlp2WlRH?=
 =?utf-8?B?Q0M3cjhVVTRKSmhpTkRSMXllZWErbDBPQmFmYTY5OU1wcTNvejhrL20wdlNO?=
 =?utf-8?B?YjVtdzZhaTNzZzBDUzV2VlJ3Lzl4MzZiUTN1MVpVc1dTMU1sWU5VaGtMYXp1?=
 =?utf-8?B?ek1vcHF3ZS9jSitDdlQ1NllIUU1UTURZaExsSjM0N1BGT0FNMm1YL0FvaURC?=
 =?utf-8?B?bTFhZmF0QXpKOU9VdHFySTZiclZDeVVNSDhJcS9QRTNmYzZYS1FyZDNwMkd0?=
 =?utf-8?B?SEVzRnFGZEtINzlVeHhRYk5LdTlJTTZrV1BzZlM3ajQrcG0vTEIzempyZVZC?=
 =?utf-8?B?Z1FOZHducVhNWGtlblBWcVVvZ2pwU3NLamtWUFFaSTZPUkUrUXc3ZlBIZldI?=
 =?utf-8?B?OG0wcG52bmp1RkwwN0pRL01aUFVOTHB1UENDVW9tOFNMdnMva1ZZUEZIT1Z3?=
 =?utf-8?B?cGkxREhMdW1rdXlVbmxzQTJYWW9JL3U1VzdUenphNzRPclVFVXcrVG1ITlk3?=
 =?utf-8?B?T0lDcU92QzF1OWEveXVYYkZWWG4vblZQUi9GZ0x3MHUycyt6YjZiYWd0QzBH?=
 =?utf-8?B?RFpUS1BpeTFQeERVYjI4eG9BS2piUk56clpUV3lwQ0NUa0M5TG5vZ3Z2NC9B?=
 =?utf-8?B?N0FuN013Zkt0TmpzWWdRQkR3QUlpUjByRmtqaVdkL3NuRUt3dnFiY0JYV0Ux?=
 =?utf-8?B?REZyY2V4Vmx4STdCK0tCWnhvQnJRSzc1RytFQVBiVTBsV0xLczh3N2ljZ0E2?=
 =?utf-8?B?NExULzFTdXYwVkF4OEpxK1VqWmRNWklPbDkrUDI3UTNmWFlnUFAyTmFJOWhG?=
 =?utf-8?B?ZEJKbWJ1OTFyL0lXTWg1akh5UjAwS1VuZ0RjSldFME1yeXpsNUdBbWNHT1JE?=
 =?utf-8?B?SFg0MkdmSFZJZGNTT0xRRnBadExmYUphd3ZJYW9IRGt0SitkYk9jREg2QkQx?=
 =?utf-8?B?Zkpac0lhbGkxWVhyTFNONjFTUmEvK2FibERsQnhiYlZNRzNjTmRkWXJsRVJM?=
 =?utf-8?B?UkY1cUFYNFFrWTc1QWFyNGtHMThocEtHbXVXS2kveEwvZVB3My8yVmFVYW5n?=
 =?utf-8?B?QXVhMGdsVEZaZmhIMXQ1TkV0Z1J6V215MFJsZDZudGZOYjkwUFJDcmdURzl1?=
 =?utf-8?B?bXdWSS93d0JXa1pTYTRTRUw5anpqblp5Wi9lUG1zaFZkZkU5TExRbGNQamd2?=
 =?utf-8?B?S2hhdFBYRDZJQUd1bUI5MXZnL2tUMDlON2tTRDUvRVBTYkRFbS9IeXhoMEFY?=
 =?utf-8?B?Qi9oVkU4elBjZkNQd0xLZ2o1dmtxeVpUQ2g0TlRJNjdKMGd2c2VUV2wrZGpR?=
 =?utf-8?B?YzVOb09SQzFYR1JoR2tUT1RxRWF3UU04RGljSStJNjZlc0wvM2lpOFJFMk9U?=
 =?utf-8?B?SXI3ZFp4Kyt6aUJmeGNkUnZvalhJbGw3WUJhSUtXRDBLT0huMUJTbk43RHpt?=
 =?utf-8?B?amNhN3NCd3BMRTJxWmlwTWJjMlAxRUdnN3lvMDFJSHMveUh4bWpYaStGSTc4?=
 =?utf-8?B?azJoQUJ5V1paT2k2TTg5M2FZWU9lcjlWWTRyTkdlZEFUaUpaWi9wSTRvb3Rz?=
 =?utf-8?B?RXJZNk80OHBjcDVwZi8zYUovcFlPRmsvNGFjYjJqUDhZTTdqTlBoOUVPOSt6?=
 =?utf-8?B?QmZMdThWbWE5aWxGcUJGcHlPelh4eUdWQ3lyZXdMZGtaS2JBcExWUEZVNlpL?=
 =?utf-8?B?cXM2VWdaL1dvdmlpTmlyUjRCYWwxUXFkc0JiOFpWMWdOUENGSDFiSm80T2dJ?=
 =?utf-8?B?TUQ5c292Z3k5Sm5WZEl1UTBtUnh4UGtuNlpVZnlYbFpOUXA3MU92Q3ZueVBz?=
 =?utf-8?B?VEZjbG1rbTJNWndyV1NUcGFGM1VjM3p5cFk3VW9EclcyM1hacnNLUlNLdmto?=
 =?utf-8?B?K0s3QTVNOFdYazE5L0xxNithNEVQalhxZytFeThxNkFTMm8rL2NFaUQ5OHpH?=
 =?utf-8?B?dzcrUU12YTRpR3VYNVFvMjFOOUYwMktiN0FjU1BBSDQzVkx1cmUwTkthV3J5?=
 =?utf-8?B?d3VOeEN1VFdtbXNtckZCbkhDVGs1NGpSb3BlV25uaGVxVTRwQVBtdEFvT21S?=
 =?utf-8?B?Uk5RNzkzUkZrYlB3VTA0Z2h2QVZrMnFHa1pNVk9Mc1NMZ2tKUHAwcnNEb1FJ?=
 =?utf-8?B?Ym5BdTBGMWw3TEVXUFV6QjNzMmhKS3BvOHRNaU9wY2pTWTNzdVYrd29ZOElM?=
 =?utf-8?B?ZmV5RGU4K00xeFdITUExb0ZRUnAvRXZ0bFNENFowMjFTM3ZpUTNWQTJNakR0?=
 =?utf-8?Q?pKn4br2YmiaDEOJevF?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SN7PR12MB8769.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: cfd66f91-e5dd-4dbe-71e3-08df59fc210a
X-MS-Exchange-CrossTenant-originalarrivaltime: 14 Dec 2026 16:05:53.0490 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 8IfyxXNOteWQLdWURlUfr0uacjyoXRVbO7K92j2WosrTuDM6zUHYjC0A0YxjNOSzwc0oImZHK2ldpWxxCVwMUg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR12MB8274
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
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

UHVibGljDQoNCj4gLS0tLS1PcmlnaW5hbCBNZXNzYWdlLS0tLS0NCj4gRnJvbTogTWF0dCBUdXJu
ZXIgPG1hdHRzdDg4QGdtYWlsLmNvbT4NCj4gU2VudDogTW9uZGF5LCBEZWNlbWJlciAxNCwgMjAy
NiA5OjI0IEFNDQo+IFRvOiBEZXVjaGVyLCBBbGV4YW5kZXIgPEFsZXhhbmRlci5EZXVjaGVyQGFt
ZC5jb20+OyBLb2VuaWcsIENocmlzdGlhbg0KPiA8Q2hyaXN0aWFuLktvZW5pZ0BhbWQuY29tPjsg
RGF2aWQgQWlybGllIDxhaXJsaWVkQGdtYWlsLmNvbT47IFNpbW9uYQ0KPiBWZXR0ZXIgPHNpbW9u
YUBmZndsbC5jaD47IFBlbGxvdXgtUHJheWVyLCBQaWVycmUtRXJpYyA8UGllcnJlLWVyaWMuUGVs
bG91eC0NCj4gcHJheWVyQGFtZC5jb20+OyBNYSwgTGUgPExlLk1hQGFtZC5jb20+OyBMYXphciwg
TGlqbw0KPiA8TGlqby5MYXphckBhbWQuY29tPjsgWGlhbywgSmFjayA8SmFjay5YaWFvQGFtZC5j
b20+OyBaaGFuZywgSGF3a2luZw0KPiA8SGF3a2luZy5aaGFuZ0BhbWQuY29tPg0KPiBDYzogYW1k
LWdmeEBsaXN0cy5mcmVlZGVza3RvcC5vcmc7IGRyaS1kZXZlbEBsaXN0cy5mcmVlZGVza3RvcC5v
cmc7IGxpbnV4LQ0KPiBrZXJuZWxAdmdlci5rZXJuZWwub3JnOyBNYXR0IFR1cm5lciA8bWF0dHN0
ODhAZ21haWwuY29tPjsgSmF0aW4gS2F0YXJpYQ0KPiA8amthdGFyaWFAbmV0ZmxpeC5jb20+DQo+
IFN1YmplY3Q6IFtQQVRDSCB2MyAyLzJdIGRybS9hbWRncHU6IGRvbid0IHVubWFwIGxlZ2FjeSBx
dWV1ZXMgdGhyb3VnaCBNRVMNCj4gZHVyaW5nIHJlc2V0DQo+DQo+IENvbW1pdCBmN2ZiOWQ2Nzdm
YWYgKCJkcm0vYW1kZ3B1L21lczEyOiBmaXggc3VzcGVuZCBpc3N1ZSIpIGFkZGVkIGEgTUVTDQo+
IGJyYW5jaCB0byBhbWRncHVfZ2Z4X2Rpc2FibGVfa2NxKCkgYW5kIGFtZGdwdV9nZnhfZGlzYWJs
ZV9rZ3EoKSB0aGF0DQo+IHVubWFwcyB0aGUgbGVnYWN5IHF1ZXVlcyB0aHJvdWdoIE1FUyBhbmQg
cmV0dXJucyBiZWZvcmUgdGhlIEtJUSBwYXRoLA0KPiBieXBhc3NpbmcgaXRzIGNoZWNrIHRoYXQg
c2tpcHMgdGhlIHVubWFwIGFmdGVyIGEgam9iIGhhbmcuIFRoYXQgY2hlY2sgbGF0ZXINCj4gYmVj
YW1lIGFtZGdwdV9pbl9yZXNldCgpLCBpbiBjb21taXQgN2IxZWJiZTg1NmZjDQo+ICgiZHJtL2Ft
ZGdwdTogQXZvaWQga2NxIGRpc2FibGUgZHVyaW5nIHJlc2V0IikgZm9yDQo+IGFtZGdwdV9nZnhf
ZGlzYWJsZV9rY3EoKSBhbmQgaW4gY29tbWl0IDExODE1YmIwZTMwOSAoImRybS9hbWRncHU6DQo+
IHBhcnRpYWxseSByZXZlcnQgInJlZHVjZSByZXNldCB0aW1lIiIpIGZvciBhbWRncHVfZ2Z4X2Rp
c2FibGVfa2dxKCksIHNpbmNlIHRoZQ0KPiByZXNldCB0ZWFycyBkb3duIGFuZCByZWJ1aWxkcyB0
aGUgcXVldWVzIGFueXdheS4gVGhlIE1FUyBicmFuY2ggbmV2ZXIgZ290IGENCj4gY2hlY2sgYXQg
YWxsLg0KPg0KPiBXaGVuIE1FUyBpcyBodW5nLCBlYWNoIG9mIHRob3NlIHVubWFwIHJlcXVlc3Rz
IHdhaXRzIG91dCB0aGUgTUVTIHN1Ym1pc3Npb24NCj4gdGltZW91dCBvZiBhYm91dCAyLjEgc2Vj
b25kcyBiZWZvcmUgZmFpbGluZywgYW5kIHRoZSBmYWlsdXJlIGlzIGlnbm9yZWQsIHNvDQo+IHJl
Y292ZXJ5IHN0YWxscyBmb3IgdGhhdCBsb25nIHBlciBxdWV1ZSBmb3Igbm90aGluZy4NCj4NCj4g
U2tpcCB0aGUgTUVTIHVubWFwIGR1cmluZyByZXNldCBhcyB3ZWxsLCBtYXRjaGluZyB0aGUgS0lR
IHBhdGguDQo+DQo+IFdpdGggYW1kZ3B1X3VzZXJfcXVldWU9MiwgZ2Z4X3YxMV8wX2NwX3Jlc3Vt
ZSgpIG1hcHMgYSBnZnggcmluZyBmb3IgYQ0KPiBtb21lbnQgdG8gc2V0IHVwIHRoZSBjbGVhciBz
dGF0ZSwgdGhlbiB1bm1hcHMgaXQgYWdhaW4gc28gdGhhdCBpdHMgSFFEIGlzIGZyZWUNCj4gZm9y
IHVzZXIgcXVldWVzLiBUaGF0IHJ1bnMgYWZ0ZXIgYSByZXNldCB0b28sIHdoZW4gTUVTIGlzIGJh
Y2sgdXAsIGFuZCBoYXMgdG8NCj4gaGFwcGVuIHRoZW4gYXMgd2VsbCwgc28gZG8gaXQgdGhyb3Vn
aCBNRVMgZGlyZWN0bHkuDQo+DQo+IEZpeGVzOiBmN2ZiOWQ2NzdmYWYgKCJkcm0vYW1kZ3B1L21l
czEyOiBmaXggc3VzcGVuZCBpc3N1ZSIpDQo+IFN1Z2dlc3RlZC1ieTogSmF0aW4gS2F0YXJpYSA8
amthdGFyaWFAbmV0ZmxpeC5jb20+DQo+IEFja2VkLWJ5OiBQaWVycmUtRXJpYyBQZWxsb3V4LVBy
YXllciA8cGllcnJlLWVyaWMucGVsbG91eC1wcmF5ZXJAYW1kLmNvbT4NCj4gU2lnbmVkLW9mZi1i
eTogTWF0dCBUdXJuZXIgPG1hdHRzdDg4QGdtYWlsLmNvbT4NCj4gLS0tDQo+ICBkcml2ZXJzL2dw
dS9kcm0vYW1kL2FtZGdwdS9hbWRncHVfZ2Z4LmMgfCAgOCArKysrKysrKw0KPiBkcml2ZXJzL2dw
dS9kcm0vYW1kL2FtZGdwdS9nZnhfdjExXzAuYyAgfCAxMiArKysrKysrKysrKy0NCj4gIDIgZmls
ZXMgY2hhbmdlZCwgMTkgaW5zZXJ0aW9ucygrKSwgMSBkZWxldGlvbigtKQ0KPg0KPiBkaWZmIC0t
Z2l0IGEvZHJpdmVycy9ncHUvZHJtL2FtZC9hbWRncHUvYW1kZ3B1X2dmeC5jDQo+IGIvZHJpdmVy
cy9ncHUvZHJtL2FtZC9hbWRncHUvYW1kZ3B1X2dmeC5jDQo+IGluZGV4IGM1YTJkY2ZmNTA1OC4u
MGU5NDU2YjU3NTc3IDEwMDY0NA0KPiAtLS0gYS9kcml2ZXJzL2dwdS9kcm0vYW1kL2FtZGdwdS9h
bWRncHVfZ2Z4LmMNCj4gKysrIGIvZHJpdmVycy9ncHUvZHJtL2FtZC9hbWRncHUvYW1kZ3B1X2dm
eC5jDQo+IEBAIC01ODYsNiArNTg2LDEwIEBAIGludCBhbWRncHVfZ2Z4X2Rpc2FibGVfa2NxKHN0
cnVjdCBhbWRncHVfZGV2aWNlDQo+ICphZGV2LCBpbnQgeGNjX2lkKQ0KPiAgICAgICBpbnQgajsN
Cj4NCj4gICAgICAgaWYgKGFkZXYtPmVuYWJsZV9tZXMpIHsNCj4gKyAgICAgICAgICAgICAvKiBB
cyBiZWxvdyBmb3IgS0lROiB0aGUgcmVzZXQgdGVhcnMgZG93biBhbmQgcmVidWlsZHMgdGhlDQo+
IHF1ZXVlcy4gKi8NCj4gKyAgICAgICAgICAgICBpZiAoYW1kZ3B1X2luX3Jlc2V0KGFkZXYpKQ0K
PiArICAgICAgICAgICAgICAgICAgICAgcmV0dXJuIDA7DQo+ICsNCj4gICAgICAgICAgICAgICBm
b3IgKGkgPSAwOyBpIDwgYWRldi0+Z2Z4Lm51bV9jb21wdXRlX3JpbmdzOyBpKyspIHsNCj4gICAg
ICAgICAgICAgICAgICAgICAgIGogPSBpICsgeGNjX2lkICogYWRldi0+Z2Z4Lm51bV9jb21wdXRl
X3JpbmdzOw0KPiAgICAgICAgICAgICAgICAgICAgICAgYW1kZ3B1X21lc191bm1hcF9sZWdhY3lf
cXVldWUoYWRldiwNCj4gQEAgLTYzNiw2ICs2NDAsMTAgQEAgaW50IGFtZGdwdV9nZnhfZGlzYWJs
ZV9rZ3Eoc3RydWN0IGFtZGdwdV9kZXZpY2UNCj4gKmFkZXYsIGludCB4Y2NfaWQpDQo+ICAgICAg
IGludCBqOw0KPg0KPiAgICAgICBpZiAoYWRldi0+ZW5hYmxlX21lcykgew0KPiArICAgICAgICAg
ICAgIC8qIEFzIGJlbG93IGZvciBLSVE6IHRoZSByZXNldCB0ZWFycyBkb3duIGFuZCByZWJ1aWxk
cyB0aGUNCj4gcXVldWVzLiAqLw0KPiArICAgICAgICAgICAgIGlmIChhbWRncHVfaW5fcmVzZXQo
YWRldikpDQo+ICsgICAgICAgICAgICAgICAgICAgICByZXR1cm4gMDsNCj4gKw0KPiAgICAgICAg
ICAgICAgIGlmIChhbWRncHVfZ2Z4X2lzX21hc3Rlcl94Y2MoYWRldiwgeGNjX2lkKSkgew0KPiAg
ICAgICAgICAgICAgICAgICAgICAgZm9yIChpID0gMDsgaSA8IGFkZXYtPmdmeC5udW1fZ2Z4X3Jp
bmdzOyBpKyspIHsNCj4gICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgaiA9IGkgKyB4Y2Nf
aWQgKiBhZGV2LT5nZngubnVtX2dmeF9yaW5nczsgZGlmZiAtLQ0KPiBnaXQgYS9kcml2ZXJzL2dw
dS9kcm0vYW1kL2FtZGdwdS9nZnhfdjExXzAuYw0KPiBiL2RyaXZlcnMvZ3B1L2RybS9hbWQvYW1k
Z3B1L2dmeF92MTFfMC5jDQo+IGluZGV4IDU3MGYwZjNhMmVhNS4uMDlhMGNkOGY3MjU0IDEwMDY0
NA0KPiAtLS0gYS9kcml2ZXJzL2dwdS9kcm0vYW1kL2FtZGdwdS9nZnhfdjExXzAuYw0KPiArKysg
Yi9kcml2ZXJzL2dwdS9kcm0vYW1kL2FtZGdwdS9nZnhfdjExXzAuYw0KPiBAQCAtNDY2MSw3ICs0
NjYxLDE3IEBAIHN0YXRpYyBpbnQgZ2Z4X3YxMV8wX2NwX3Jlc3VtZShzdHJ1Y3QNCj4gYW1kZ3B1
X2RldmljZSAqYWRldikNCj4gICAgICAgICAgICAgICAgICAgICAgIGlmIChyKQ0KPiAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICByZXR1cm4gcjsNCj4gICAgICAgICAgICAgICB9DQo+IC0g
ICAgICAgICAgICAgYW1kZ3B1X2dmeF9kaXNhYmxlX2tncShhZGV2LCAwKTsNCj4gKyAgICAgICAg
ICAgICAvKg0KPiArICAgICAgICAgICAgICAqIGFtZGdwdV9nZnhfZGlzYWJsZV9rZ3EoKSBza2lw
cyB0aGUgTUVTIHVubWFwIGR1cmluZyBhDQo+IHJlc2V0LA0KPiArICAgICAgICAgICAgICAqIGJ1
dCB0aGlzIGFsc28gcnVucyBhZnRlciB0aGUgcmVzZXQsIHdoZW4gTUVTIGlzIGJhY2sgdXAsIGFu
ZA0KPiArICAgICAgICAgICAgICAqIHRoZSBIUUQgYmVsb25ncyB0byB0aGUgdXNlciBxdWV1ZXMu
DQo+ICsgICAgICAgICAgICAgICovDQo+ICsgICAgICAgICAgICAgaWYgKGFkZXYtPmVuYWJsZV9t
ZXMpDQo+ICsgICAgICAgICAgICAgICAgICAgICBhbWRncHVfbWVzX3VubWFwX2xlZ2FjeV9xdWV1
ZShhZGV2LA0KPiArICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgJmFkZXYtPmdmeC5nZnhfcmluZ1swXSwNCj4gKyAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgIFBSRUVNUFRfUVVFVUVTLCAwLCAwLA0KPiAwKTsN
Cj4gKyAgICAgICAgICAgICBlbHNlDQo+ICsgICAgICAgICAgICAgICAgICAgICBhbWRncHVfZ2Z4
X2Rpc2FibGVfa2dxKGFkZXYsIDApOw0KDQpZb3UgY2FuIGRyb3AgdGhlIGVuYWJsZV9tZXMgYW5k
IGNoZWNrIGFuZCBlbHNlIGNsYXVzZS4gIEdmeDExIG9ubHkgc3VwcG9ydHMgTUVTLiAgVGhlcmUg
aXMgbm8gbGVnYWN5IEhXUy9LSVEgc3VwcG9ydC4gIE90aGVyIHRoYW4gdGhhdCwgdGhlIHBhdGNo
IGxvb2tzIGdvb2QgdG8gbWUuDQoNClRoYW5rcywNCg0KQWxleA0KDQoNCj4gICAgICAgfSBlbHNl
IHsNCj4gICAgICAgICAgICAgICBmb3IgKGkgPSAwOyBpIDwgYWRldi0+Z2Z4Lm51bV9nZnhfcmlu
Z3M7IGkrKykgew0KPiAgICAgICAgICAgICAgICAgICAgICAgcmluZyA9ICZhZGV2LT5nZnguZ2Z4
X3JpbmdbaV07DQo+DQo+IC0tDQo+IDIuNTYuMQ0KDQo=
