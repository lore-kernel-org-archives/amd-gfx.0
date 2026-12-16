Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92C2C606A31F
	for <amd-gfx@archiver.kernel.org>; Wed, 16 Dec 2026 02:55:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=4si9n1EF
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3320110E277;
	Wed, 16 Dec 2026 02:55:06 +0000 (UTC)
Received: from PH7PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11010016.outbound.protection.outlook.com [52.101.201.16])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4772410E277
 for <amd-gfx@lists.freedesktop.org>; Wed, 16 Dec 2026 02:55:00 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=q65MiN6It8vcLLfeb1U9lJ4fGinzUHIElzvh6LohUvCik3IXOVk7BN808r90KfnI8jAbvupYjxVB/RobSKBohte2YmrS/IoOhkUbvqNYrF7MWiywJtk9SK+DSsiyKdpEnDeGMm9L1XOhG8zNcRdBmz6P52ryW/xPjhCHHSSYNYdJE7DaleC+hdwsONclXVHLmQ7dHkHiiqyt9zYSpt0ikvuBCBalAqv/rSSvK3s8GBIqZpDaTDQ66vA3gNTozjFMzWZbF5kwUAm6dn857VmW3kuhkxhKavGOytr5NsDaS2vd2h5qWE/wl3gLB1vt9MSxCtHvDDzgzniGwV6Q8ce6GQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ssuiCUFn0NwtqgYLfIZ8dLGxLYpOqafakpIuMb6pEpU=;
 b=v2GbVTlrnVIRCn06Bg2EHWUufeU4UtuZB62X2DPLu5zIlsQIhazUqG+OPAfT4M1Y+TQkEIER3BgXeRRz/m5OK36FGwdBrHVajhh7nzo1DgZTuyTNt7h/xUy2ZguPedqvK9Nc7nsdirM46l0d0CmN1ChfWZ/17Cd5yHUUP6MJ1Lx5bjkGIEsnQFqjemroOt7HIyoV8tLBD+CVTs81rO2MLPu4rJRyYREs2SSUwsv6v/MeQUR0LpLslilO2TXrdq3z4aNX5iBD56iv9cPwL5rGPoVSibVUbMJsEwN9rSh/r6buIlx5W7PBw4DTjkuvsFC3I+kmndx/NND0LoDbzAFExA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ssuiCUFn0NwtqgYLfIZ8dLGxLYpOqafakpIuMb6pEpU=;
 b=4si9n1EFuBRIqWXke/x5j/d1G95073Ref6HNoDipLP35koitPr5+tbvyrObrdGOW38OOET/DXdPegv0sgOtWH+ZQQNrAFWnWOZoST872MKVb2fK64aziA1vx0G8XuGFPDUmVJ8xF2/xrYApeojgr+HlNmBlwz6FMxVBktc9HEeQ=
Received: from MW4SPRMB0025.namprd12.prod.outlook.com (2603:10b6:303:18f::13)
 by CH2PR12MB4085.namprd12.prod.outlook.com (2603:10b6:610:79::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Wed, 16 Dec
 2026 02:54:57 +0000
Received: from MW4SPRMB0025.namprd12.prod.outlook.com
 ([fe80::8743:fbd4:589c:9ed3]) by MW4SPRMB0025.namprd12.prod.outlook.com
 ([fe80::8743:fbd4:589c:9ed3%6]) with mapi id 15.21.0709.015; Wed, 16 Dec 2026
 02:54:57 +0000
From: "Liang, Prike" <Prike.Liang@amd.com>
To: "Koenig, Christian" <Christian.Koenig@amd.com>,
 "amd-gfx@lists.freedesktop.org" <amd-gfx@lists.freedesktop.org>
CC: "Deucher, Alexander" <Alexander.Deucher@amd.com>, "Zhang, Jesse(Jie)"
 <Jesse.Zhang@amd.com>, "Khatri, Sunil" <Sunil.Khatri@amd.com>
Subject: RE: [PATCH] drm/amdgpu/userq: wait for cross-device fences in the
 kernel
Thread-Topic: [PATCH] drm/amdgpu/userq: wait for cross-device fences in the
 kernel
Thread-Index: AQHdjGPAm8oxKoUS+EKniq0DFN4ovbddwJiAgAE0t3A=
Date: Wed, 16 Dec 2026 02:54:56 +0000
Message-ID: <MW4SPRMB002576316171550780A92597FB5E2@MW4SPRMB0025.namprd12.prod.outlook.com>
References: <20261215071241.1167346-1-Prike.Liang@amd.com>
 <cc6ffdd4-d517-473d-b200-e26413e55b5f@amd.com>
In-Reply-To: <cc6ffdd4-d517-473d-b200-e26413e55b5f@amd.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: MSIP_Label_2d0b1989-8fc8-4a69-bcac-d46889461ba5_Enabled=True;
 MSIP_Label_2d0b1989-8fc8-4a69-bcac-d46889461ba5_SiteId=3dd8961f-e488-4e60-8e11-a82d994e183d;
 MSIP_Label_2d0b1989-8fc8-4a69-bcac-d46889461ba5_SetDate=2026-12-16T02:42:20.0000000Z;
 MSIP_Label_2d0b1989-8fc8-4a69-bcac-d46889461ba5_Name=AMD Public
 v26; MSIP_Label_2d0b1989-8fc8-4a69-bcac-d46889461ba5_ContentBits=3;
 MSIP_Label_2d0b1989-8fc8-4a69-bcac-d46889461ba5_Method=Privileged
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MW4SPRMB0025:EE_|CH2PR12MB4085:EE_
x-ms-office365-filtering-correlation-id: 60043d9f-86ab-4369-8195-08df5b1ff7de
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|366016|23010399003|376014|1800799024|22082099003|18002099003|38070700021|10067099003|261022075727099003|261021121427099003|261026140227099003|261022105027099003|261021123027099003|261028144727099003|261102123227099003|261009223027099003|6133799003|4143699003|11063799006|56012099006;
x-microsoft-antispam-message-info: o4ptRQVvQK2/l8Ct8bZ27bdMKQuUuMGbGw6tXgzyjH60bZTyua7janRv2ZvMMomphZ3ByE+c+PkzGfuqTkqSf+zMDTn6AnJ1uuqLfbZ5j71t6RNtUq91AURNzFYzuM3agG9z8BMHdLRq0Dxeh+HEn4lHSrx13Izn1Cq6B1fmfVwulbSy+7PGiiKC5dBD17Z8lii46ibEPSAVekdQ2jdCgDz/7dh2bmtrR4KYGvBMf70YvvDH0CXg1PtpucPYOPIrcpI2gLAzJ6820uO71UZ+P9qXyu9BkXUSA9bNHp1YhpSzJYpkBazQlvBAEATtjaC0cxizo84PkxoBwQgFGZiDBNFDUUHgNOucTRFu7NxB9/nXs/u6kYECse3Z3m4E7dqpRDR9CGv/t7qS8GnezbyyI6veZSYpWlCpNHIQS3Km5K8COsvxCmpn5sAnySm7+aH+IDH+n5Q5tkLSHW+ScAuzyslqFzDZGZQajL2wPpNWIx+5gFv57E7uhz+uHlDwqAq5StI0Wih+j0YUm+pirO05h0HgYytupG8qM17+GX6hrXK0F01p6CSOWdblAvLEs5+4YxIxYnR2sZ4uW631b27KrmgJJYIFFROi3YVbT9AoJLftXUaYYa3hccg9Nad0H1Ovwmg+8sWRwPXhLMJw/Wh68s3oC20GsI3ZmjtlhMk3FUgcuWEin1D950dciStvNdmxMts08K5Hzgkh84fYRWsRi/U94GRm3k9PYIo4vcQuZog=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MW4SPRMB0025.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(22082099003)(18002099003)(38070700021)(10067099003)(261022075727099003)(261021121427099003)(261026140227099003)(261022105027099003)(261021123027099003)(261028144727099003)(261102123227099003)(261009223027099003)(6133799003)(4143699003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?Y3U5cXZSYVBmcUxRNkNoM3hhZTBCSmtkWnNld3RVckZ4c0FvcnpiMzY1Mm5n?=
 =?utf-8?B?MmIvdmFDQ0NlTU0veUIwSGNWWnA0ZVhSQzdYUjQ0ZUhTVkRES245UGw3MnhZ?=
 =?utf-8?B?a0VWYTRiTUhrVS9GaS9vQitJbXZ1TUpCazBKSzdJQ1VNbVVxL2RkbWk3K3lu?=
 =?utf-8?B?MjVsUzVIRWR5M0NJalhLTUtxUWkwNUs3NGI4dXk4YXRhWWc2Vmdwd0lNdW9i?=
 =?utf-8?B?OU52UWFsKzJ2K0ZrN2cvbzZmaWdFK3RrZ0twa0VrNFB4MmdnNE5sbHlPajdK?=
 =?utf-8?B?YlYwU1ZIUTNEOVFJKzdaWEhDN2NJbUlHSWtRSzBUazg1djBwL3RCRVdxM1Zp?=
 =?utf-8?B?eGN0YUVLN1hXMmhVVFo5QkRXZEhYK1FVRVE4UXg1Wmp4L2N4Tk1yN2pWUTVk?=
 =?utf-8?B?OXFYbFArOWNRUncyY0pKQUozRkNlenlWcG9Ob0dMbHRkMzYrNWZ3MXFCUXpm?=
 =?utf-8?B?THU2K2RIcy9WZThEZWs2SlA5SlFQb0JHM1RWYXA2Y0hudDRUbW9neXpBaEx3?=
 =?utf-8?B?UmVVRHkzWDh6SHpUUzBQNEs5WGFXQmQzNkEzRHlZM0ZGWHpVZmNqSHFGOFM4?=
 =?utf-8?B?TytIQkovcm8yQXZDMXFMTm83WVl4ZUdScW9oeGxZUEtSOWx3MXMzbGNQOERo?=
 =?utf-8?B?dDBZYzgxUndmRHZUYk10dm9aREpUOHR6aW00ZFEzZm9PSzFITDUydTNtZG0r?=
 =?utf-8?B?YWZnMm1PbmgrK214OWJ4M2dJRTZ2MmZubkNobUlHZ0RFVWpuMisrWG1TU1V4?=
 =?utf-8?B?N0Y3aFVUeHpvanpSaHFRVUVYWi9OdnBRd1BTZkhaSkJUQkRkRWYxbTkwWHdm?=
 =?utf-8?B?OHBQeHNzdUphNm1UU0dveFFWOVpRV3lXK3kwbUJPbFdzREcyNnJuSHNSUEtl?=
 =?utf-8?B?UEl3Y0lsZ0lvM2Q3VSt2Z056N2tEc1BuN24vUHFtTW9VTzVWb1h2NlpveCtn?=
 =?utf-8?B?eHRldjFHdHROZktjVHhEV2JLYVdIZnNQTUxWd2RFQ05vVk1IREthbHFzY3U5?=
 =?utf-8?B?Zm02NDhhL0x5ejh5TkxQVGozK0E1Ukh6SksrWWhTL1FKWHdvWlBlckdoaFNq?=
 =?utf-8?B?Z2tSWnYrZW55NjFCWkJVVWJyb3FYa1AwcUxxUnJCU2F4aytJMDVMdlN2Zkx6?=
 =?utf-8?B?WDVBSHFrS21sY2tyVDI0M0dyUEkrN3ExeHdZQWNNUmZjcjVxYkhsV3lYdXdD?=
 =?utf-8?B?bnB6OTMzdUJhajBabHlrazJiQlRkSHFOUWN6TkcwTWhvZTZmRnZvZ0lzc0JD?=
 =?utf-8?B?OWl3cDNWSU40c3MzQWoyRnB2THJ0YjlMQ0N6MllnK2Z2ZDVNWEg0MC82RlhU?=
 =?utf-8?B?QnBWZkMrbFVsVm42MmxUN2hMYkNGY3ZrZXZ0MjJVSkhtNkZ3L1dHRnFkaW5M?=
 =?utf-8?B?R1A3WjVoSUpZMnFMRVJRc3Bja0RYOXRxSmFNVnJCdzA2cTZsWVBGYUxWTWNh?=
 =?utf-8?B?MlIyUzY5MW9tRk1ETkRmaDRYaUhBYXlkRm9pZmFhZzhGYTZBY05NUXdSUXZY?=
 =?utf-8?B?TkNFallLWnp0RWZQancraTNRam5CTzg1S0d2VlFTbUkxNy9ZRnlXVVUxYjkw?=
 =?utf-8?B?blI3cUd0dGlWdVQwbEhKTk5CdlJxTXJ5aTRWR0RBam0yK1V4ZmlVTjVOVU5R?=
 =?utf-8?B?cUdSdkVRaFZkcldQOEJlNklJbFZBeG5EbWNYcjhVSGZERHg0MWozTEJ6U3g0?=
 =?utf-8?B?NEd0QlBaOHYrQk9HYlJTWkR3alF5ZlJJaDY1RnNrMUxLa1o0cHUzd05VVnFV?=
 =?utf-8?B?ZEwxSVNCTUtOWVpaNzg1UzRpU3Q2c0F3YmY3bjdyaUdUZzF6VFcrUnJqK0pS?=
 =?utf-8?B?aGJQV3BpZWwwTVVVbmhGbGdVcDhjNlJVSlBVSFFaQlp4NklEY1ZsRkdHeFZJ?=
 =?utf-8?B?UXBrUW5CUnNjTm5uKzEvMFQvV0pLS0JkUUp2ay9QUEx6VnFIa0pWczQxUVI5?=
 =?utf-8?B?enFEc0xVMGlrR2hMRHV4eEwxWXg5TXhnN3J1c2xwaDUrVWNOWi9RVGIvN2lY?=
 =?utf-8?B?Wm1RYkdUbUFxcmdpTXAramVYb3FOZHVZSURuTGhxUVVaaUVJbnY2Tk4zMlFt?=
 =?utf-8?B?dlRlQ21OeE1MaVlJWmZJaHNBT3pXa3MxcUV0STRUbWlPQUNLUjl4eWQwcVRT?=
 =?utf-8?B?RjBDclZnUmNONDBRVzFlbHRmckFlOWNic1U0WmRWSmVGdGluaWUyNTN2QUlX?=
 =?utf-8?B?WHNRUjc2QVh4bnFGTGZiT2V6ZkxyU1BWZlpYUjNabjg2MG9rbHBpVXpRRDUr?=
 =?utf-8?B?bGh3U3VPVmxjd3FmT1c0NzJ4c1htUEI1enhTbmQ0RzA5UEdWWGdKajVBOEhG?=
 =?utf-8?Q?LyGX7dhPElDQ+SUDsv?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MW4SPRMB0025.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 60043d9f-86ab-4369-8195-08df5b1ff7de
X-MS-Exchange-CrossTenant-originalarrivaltime: 16 Dec 2026 02:54:56.9610 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: HZ9/rL1VP5J0rWSd5ajXuAHqm38UJlFU1qwhxLGrOqm299CBSae7NhPLyQF2xm57
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH2PR12MB4085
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

UHVibGljDQoNCj4gLS0tLS1PcmlnaW5hbCBNZXNzYWdlLS0tLS0NCj4gRnJvbTogS29lbmlnLCBD
aHJpc3RpYW4gPENocmlzdGlhbi5Lb2VuaWdAYW1kLmNvbT4NCj4gU2VudDogVHVlc2RheSwgRGVj
ZW1iZXIgMTUsIDIwMjYgNDoxNyBQTQ0KPiBUbzogTGlhbmcsIFByaWtlIDxQcmlrZS5MaWFuZ0Bh
bWQuY29tPjsgYW1kLWdmeEBsaXN0cy5mcmVlZGVza3RvcC5vcmcNCj4gQ2M6IERldWNoZXIsIEFs
ZXhhbmRlciA8QWxleGFuZGVyLkRldWNoZXJAYW1kLmNvbT47IFpoYW5nLCBKZXNzZShKaWUpDQo+
IDxKZXNzZS5aaGFuZ0BhbWQuY29tPjsgS2hhdHJpLCBTdW5pbCA8U3VuaWwuS2hhdHJpQGFtZC5j
b20+DQo+IFN1YmplY3Q6IFJlOiBbUEFUQ0hdIGRybS9hbWRncHUvdXNlcnE6IHdhaXQgZm9yIGNy
b3NzLWRldmljZSBmZW5jZXMgaW4gdGhlIGtlcm5lbA0KPg0KPiBPbiAxMi8xNS8yNiAwODoxMiwg
UHJpa2UgTGlhbmcgd3JvdGU6DQo+ID4gVVNFUlFfV0FJVCBjYW4gcGljayB1cCBhIHVzZXIgcXVl
dWUgZmVuY2UgZnJvbSBhbm90aGVyIEdQVSB0aHJvdWdoIGENCj4gPiBzaGFyZWQgQk8gb3Igc3lu
Y29iai4gVGhlIHdhaXRpbmcgcXVldWUncyBWTSBtYXBzIGl0cyBvd24gR1BVJ3Mgc2VxNjQNCj4g
PiBCTywgc28gdGhlIHByb2R1Y2VyJ3MgdmlydHVhbCBhZGRyZXNzIGNhbiByZWZlciB0byBhbiB1
bnJlbGF0ZWQgc2xvdC4NCj4gPiBBIEdQVSB3YWl0IG9uIHRoYXQgc2xvdCBjYW4gY29tcGxldGUg
dG9vIGVhcmx5IG9yIG5ldmVyIGZpbmlzaC4NCj4gPg0KPiA+IFVzZSBkbWFfZmVuY2Vfd2FpdCgp
IGZvciBmZW5jZXMgZnJvbSBvdGhlciBHUFVzLiBPbmx5IHJldHVybiBhIHNlcTY0DQo+ID4gYWRk
cmVzcyBhbmQgdmFsdWUgdG8gdXNlcnNwYWNlIHdoZW4gdGhlIGZlbmNlIGFuZCB0aGUgd2FpdGlu
ZyBxdWV1ZQ0KPiA+IGJlbG9uZyB0byB0aGUgc2FtZSBkZXZpY2UuDQo+ID4NCj4gPiBGaXhlczog
YTI5MmZkZWNkNzI4ICgiZHJtL2FtZGdwdTogSW1wbGVtZW50IHVzZXJxdWV1ZSBzaWduYWwvd2Fp
dA0KPiA+IElPQ1RMIikNCj4gPiBTaWduZWQtb2ZmLWJ5OiBQcmlrZSBMaWFuZyA8UHJpa2UuTGlh
bmdAYW1kLmNvbT4NCj4NCj4gUmV2aWV3ZWQtYnk6IENocmlzdGlhbiBLw7ZuaWcgPGNocmlzdGlh
bi5rb2VuaWdAYW1kLmNvbT4NCj4NCj4gR29vZCBjYXRjaCwgaG93IHdhcyB0aGlzIGZvdW5kPw0K
DQogSSBvYnNlcnZlZCB0aGlzIGlzc3VlIHdoaWxlIHJldmlld2luZyB0aGUgVXNlclEgc3luY2hy
b25pemF0aW9uIHBhdGggZm9yIFBSSU1FIGJ1ZmZlciBzaGFyaW5nIGluIG11bHRpLUdQVQ0KIGNv
bmZpZ3VyYXRpb25zLiBXZSBtYXkgbmVlZCB0byBhZGQgYW4gSUdUIHJlZ3Jlc3Npb24gdGVzdCB0
byBjb3ZlciB0aGlzIHNjZW5hcmlvIGluIHRoZSBmdXR1cmUuDQoNClJlZ2FyZHMsDQogICBQcmlr
ZQ0KDQo+IFRoYW5rcywNCj4gQ2hyaXN0aWFuLg0KPg0KPiA+IC0tLQ0KPiA+ICBkcml2ZXJzL2dw
dS9kcm0vYW1kL2FtZGdwdS9hbWRncHVfdXNlcnFfZmVuY2UuYyB8IDcgKystLS0tLQ0KPiA+ICAx
IGZpbGUgY2hhbmdlZCwgMiBpbnNlcnRpb25zKCspLCA1IGRlbGV0aW9ucygtKQ0KPiA+DQo+ID4g
ZGlmZiAtLWdpdCBhL2RyaXZlcnMvZ3B1L2RybS9hbWQvYW1kZ3B1L2FtZGdwdV91c2VycV9mZW5j
ZS5jDQo+ID4gYi9kcml2ZXJzL2dwdS9kcm0vYW1kL2FtZGdwdS9hbWRncHVfdXNlcnFfZmVuY2Uu
Yw0KPiA+IGluZGV4IGRkOTc2YTUwZTA1My4uMGQ4YmVlODRmOWNmIDEwMDY0NA0KPiA+IC0tLSBh
L2RyaXZlcnMvZ3B1L2RybS9hbWQvYW1kZ3B1L2FtZGdwdV91c2VycV9mZW5jZS5jDQo+ID4gKysr
IGIvZHJpdmVycy9ncHUvZHJtL2FtZC9hbWRncHUvYW1kZ3B1X3VzZXJxX2ZlbmNlLmMNCj4gPiBA
QCAtODkwLDExICs4OTAsOCBAQCBhbWRncHVfdXNlcnFfd2FpdF9yZXR1cm5fZmVuY2VfaW5mbyhz
dHJ1Y3QNCj4gZHJtX2RldmljZSAqZGV2LCBzdHJ1Y3QgZHJtX2ZpbGUgKmZpbA0KPiA+ICAgICAg
ICAgICAgIHUzMiBpbmRleDsNCj4gPg0KPiA+ICAgICAgICAgICAgIHVzZXJxX2ZlbmNlID0gdG9f
YW1kZ3B1X3VzZXJxX2ZlbmNlKGZlbmNlc1tpXSk7DQo+ID4gLSAgICAgICAgICAgaWYgKCF1c2Vy
cV9mZW5jZSkgew0KPiA+IC0gICAgICAgICAgICAgICAgICAgLyoNCj4gPiAtICAgICAgICAgICAg
ICAgICAgICAqIEp1c3Qgd2FpdGluZyBvbiBvdGhlciBkcml2ZXIgZmVuY2VzIHNob3VsZA0KPiA+
IC0gICAgICAgICAgICAgICAgICAgICogYmUgZ29vZCBmb3Igbm93DQo+ID4gLSAgICAgICAgICAg
ICAgICAgICAgKi8NCj4gPiArICAgICAgICAgICAvKiBUaGUgd2FpdCBxdWV1ZSdzIFZNIG1hcHMg
b25seSBpdHMgb3duIGRldmljZSdzIHNlcTY0IEJPLiAqLw0KPiA+ICsgICAgICAgICAgIGlmICgh
dXNlcnFfZmVuY2UgfHwgdXNlcnFfZmVuY2UtPmZlbmNlX2Rydi0+YWRldiAhPQ0KPiA+ICt1c2Vy
cV9tZ3ItPmFkZXYpIHsNCj4gPiAgICAgICAgICAgICAgICAgICAgIHIgPSBkbWFfZmVuY2Vfd2Fp
dChmZW5jZXNbaV0sIHRydWUpOw0KPiA+ICAgICAgICAgICAgICAgICAgICAgaWYgKHIpDQo+ID4g
ICAgICAgICAgICAgICAgICAgICAgICAgICAgIGdvdG8gcHV0X3dhaXRxOw0KDQo=
