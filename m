Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A95A606A31F
	for <amd-gfx@archiver.kernel.org>; Wed, 16 Dec 2026 01:40:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=xlrjAJ35
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0BAC610E041;
	Wed, 16 Dec 2026 01:40:01 +0000 (UTC)
Received: from SJ2PR03CU001.outbound.protection.outlook.com
 (mail-westusazon11012014.outbound.protection.outlook.com [52.101.43.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6984310E041
 for <amd-gfx@lists.freedesktop.org>; Wed, 16 Dec 2026 01:39:54 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ZympHhpUiScVpYlzvt67c6/J5EQwNAyKk3KWDIndT9KVlQy4Iy5DH///uxKDMEEX4tHTxS9faEGXVYZU/3pIhJsqXo48odQuzKDW0OYQ29q8wuafp4DOvdfOaoBYDjjls0eG5StD7DbYK/j4b65rhxJF1qg/5rNWIwOryNTBv3RvkcFGh9NNcP0yV9Rc98NhpdFRu8kR6ijr1ivJIAxPhhPt0nSsXGonkcD2IwyN47xHpO8MHZkH8/4sjtad14kil8NtGzTF9CvCxS6TgnlS+wnCbCpsW6VKq8hCErpP6Ap/nTZXXB2wuD6BC9NGJoPA0RNmJJdTx5O+Z+JykgSO3w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=xR100SKIaBwrd2a2ise9cHDT5LJSPKTXpG7dQJ1GNPs=;
 b=jgljrlyVnShqt+m6Ldt2N1xEEcvaeqTZpjr6xXnRRi96MGhkpeiUxgmVtiCrjIrSBUU+btRn3KSNVP+hSvNWO9T+3j2MxukkMZvBvxLq+PWaYUpeN1obpp/9MIjV16oVkoqnbYZQ6rOfqfEf7xLZu5wCC9VzIW4OV8oP0uSEsKc2AZ4MBqWj/12uMta2qkYzaB0RIBhl74IKB9Mfjsb/RlxuFk94O6jOVR0ebxVQiLnKbG0Vx9dYICLeuSMtJKhRRadwfiGsEHi8C0x0NMrDvpDBqJCujoTnC3jYM9EzwM/Ax9dX/BbxIax8zY78aMGhlgf1dlRf61ujbFdTrbpC0A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=xR100SKIaBwrd2a2ise9cHDT5LJSPKTXpG7dQJ1GNPs=;
 b=xlrjAJ35wTHVXWCBAU7/+ez8y8RAR9kY+TuIeqiovh3yzUs6/b3FowlSb9dowSIxUVOGFd23Fwh+oxNr2vMI+NPSDAU3/VZlFtci9UlGAzI6Da+p2NYrcirJsgkpf/p3PPt/A+hruZw1F4xzaqporUQsi2h4aeJt1H6ECA0DBxI=
Received: from DM4PR12MB5152.namprd12.prod.outlook.com (2603:10b6:5:393::16)
 by SN7PR12MB6741.namprd12.prod.outlook.com (2603:10b6:806:26f::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.17; Wed, 16 Dec
 2026 01:39:50 +0000
Received: from DM4PR12MB5152.namprd12.prod.outlook.com
 ([fe80::8874:ea43:ba4a:e73d]) by DM4PR12MB5152.namprd12.prod.outlook.com
 ([fe80::8874:ea43:ba4a:e73d%3]) with mapi id 15.21.0688.018; Wed, 16 Dec 2026
 01:39:50 +0000
From: "Zhang, Jesse(Jie)" <Jesse.Zhang@amd.com>
To: Alex Deucher <alexdeucher@gmail.com>, "sashiko-reviews@lists.linux.dev"
 <sashiko-reviews@lists.linux.dev>, =?utf-8?B?VGltdXIgS3Jpc3TDs2Y=?=
 <timur.kristof@gmail.com>
CC: "amd-gfx@lists.freedesktop.org" <amd-gfx@lists.freedesktop.org>
Subject: RE: [PATCH v5 02/15] drm/amdgpu/ring: During multi-queue reset, only
 call begin helper if needed
Thread-Topic: [PATCH v5 02/15] drm/amdgpu/ring: During multi-queue reset, only
 call begin helper if needed
Thread-Index: AQHdfYlZPnI36lDwMEqkELNaUjFrqLdAHJuAgB4urwCAAABmAIAAtY4w
Date: Wed, 16 Dec 2026 01:39:50 +0000
Message-ID: <DM4PR12MB51526CE31406A86F64E007E5E35E2@DM4PR12MB5152.namprd12.prod.outlook.com>
References: <20261126093417.192538-1-Jesse.Zhang@amd.com>
 <20261126093417.192538-2-Jesse.Zhang@amd.com>
 <sashiko-outbox-235187@kernel.org>
 <CADnq5_PLjisR_34szOrmeg3fCQb-AZMwfLD0z0XaLZQrgUQw4w@mail.gmail.com>
 <CADnq5_Nc5vyP4vaoyyGTdG8wBmjN07FOzTmJL=qMg80OFygiSg@mail.gmail.com>
In-Reply-To: <CADnq5_Nc5vyP4vaoyyGTdG8wBmjN07FOzTmJL=qMg80OFygiSg@mail.gmail.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Enabled=True;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_SiteId=3dd8961f-e488-4e60-8e11-a82d994e183d;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_SetDate=2026-12-16T01:38:32.0000000Z;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Name=AMD General
 v26; MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_ContentBits=3;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Method=Standard
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DM4PR12MB5152:EE_|SN7PR12MB6741:EE_
x-ms-office365-filtering-correlation-id: 8787a0a1-de42-47f6-f5b4-08df5b1579c3
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|1800799024|366016|23010399003|376014|56012099006|4143699003|11063799006|6133799003|3023799007|38070700021|18002099003|22082099003|261022075727099003|261026121527099003|261021121427099003|261028144727099003|261026140227099003|261022105027099003|261009221727099003|261009223027099003|261009223327099003|261102123227099003|261009220027099003|261009221227099003|10067099003;
x-microsoft-antispam-message-info: MGtB50b86B5vDBjaBSEBLAo2NPGIKp4ftpCqgOB19lFMB4ipLQYdQvgJ8r0WtEko4Ok9mFUntyL1vpnvnk0G9ZANv2CivFIDQ76WsjfhWbxp4Sk0FNRxMsVyYnzN0axqViIYIJ7WvXbyvOhiCtp8kNgYI89u6TgBem5LIFi8q09hSqPAM6fZqUhciKhRxyNCFQsgApn3LGKSwZbu1/1DyVteoUSoH43nauIFlKDpzksLoUuZ2Oj31P9vQcV34sXeYX/LV0ZgrSLGdalatOULjUj2NxJCvlExJLXn+5imlFCuPen626/EnSqabl/4yqiLbQ2IAXt+FvzOmyIJVy8OuNP29aWmC9je4dGQKoWJrLHVguy0iTYxNMdJ0x8qBvcqNFnT22AM97MZ+MAQ4LfoGHHuCDIVLPamEAZYu0SmLb5Di+oYZ9R5/cnL9dszkV9ngk3yEJwcckSdffefO2WmilSRYkRZVlTasI7by90rT2iaSIn81RcWeaB3ZqoMbHbfxenZHF0pH9OFohvTygslAwk2IC0XbIGad/0s0DPlHbg1X3QyYuJCxtdl+0Ig03balrm18vel/Yvp9p7vKTYz6+OCIk46mAVs+iHhCpBsHmkikuouYEXuM5O5ScrkIQrQ+lA2DmIsL4x0q0ecQMtAwJZ0RZivHYOeSF0BBAlAXQ8=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM4PR12MB5152.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(56012099006)(4143699003)(11063799006)(6133799003)(3023799007)(38070700021)(18002099003)(22082099003)(261022075727099003)(261026121527099003)(261021121427099003)(261028144727099003)(261026140227099003)(261022105027099003)(261009221727099003)(261009223027099003)(261009223327099003)(261102123227099003)(261009220027099003)(261009221227099003)(10067099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?TFhnQXNGcDQ3YzNLQmxSYlRVR1NibVJvUWNrS0J4bVpVSUdPUGxSU1lEcnJJ?=
 =?utf-8?B?cStDc003dEdMZ29GUnBrQTZmQ05lY3dqMnl1ZGpyS0RoUjBEVkJlSExTaVJI?=
 =?utf-8?B?TGQ3aGxYQ3YydzhzMC95OEUxMHdpRFFVUnNyVFBxUDVKUnBLM3Z5c3ZUZGZY?=
 =?utf-8?B?TW1ONHVwY2VVa1lqalhNS0dhc2ZoM1ZWMTM3ZjRCOGdyZWxDZTZIamZHYy83?=
 =?utf-8?B?WHlQK25WdlJQeXAyRUpsVXZVY3h5UkovRmhMdjQ5c1A2cjdEbUk2S1ZtTnNM?=
 =?utf-8?B?SXhKSVFEUy9aSmVkZTA3L04wMVRqUUM0eEt3QWo1eU5nRS9NZmppRDZiR1Qv?=
 =?utf-8?B?a2RZSWRvVHA3QXFNM011Mll1dnd4eHAvMUlZaDMwQ3FlaDQwaHNad3M3YVNQ?=
 =?utf-8?B?dmJTMFh5MWpUZjdJNzEwREhoN3RWUEdQSDcyV2Vaci9Yc1JtV1RBTWhhajVK?=
 =?utf-8?B?dW5HL1ZReFBLNVA3d3ZGZmZNV1QrMThZN3BsRmdSSE1xTlhiUU9hZG9Qc05t?=
 =?utf-8?B?UVRUZS9ROGRTS1ZwNU81elZNRU5QTysvbDd4d3ZFaUY4Vy9DV1M4Tm5mR0NS?=
 =?utf-8?B?SHpWaDh6R1lXVG83S1dvSWpTaXBQQWlJYVFtYWdQN2FIZFMvYW5YdTZONnVk?=
 =?utf-8?B?dFJsdWU3QytjalJXQW1WVmxtdll5WUdmOHNBVzZSL0FkTENrWTd2azQwUzIy?=
 =?utf-8?B?dnJieWFFbm5jK3dINndzQVNkTHFkREM4bmM0NU1zZjYzeHUzMk1WQmVJUDFB?=
 =?utf-8?B?VWk3STU5bkU4NzVFWElmVnphM0NTNUNuOVJ0U0VyVnZoQ2VWYk1STzZER3Nq?=
 =?utf-8?B?U2pJNnNkY0M4SXVhSWhkc1h6c1l4SDNXa3pvbEU0a2JSZFM5NzFEbE5uSG1U?=
 =?utf-8?B?bTgzVCtqWSs4aGZpR0U5c2YyZmhqN3BIenEyZkNkSUVSU2h2WHlvS2FreVdB?=
 =?utf-8?B?bE1PeU5RKzR0V1RINVQyOVVuMWloaVZKeTRNUk1pa1ZaSkN6S1l6YjQzOGUw?=
 =?utf-8?B?MHhRSlloUzFacklqclNQMmFmN01HOThiNlp3S0dFTjRrR1JYTFNKRTM5MzNi?=
 =?utf-8?B?RmZZUno0d1JyR0pRanNYYjdUT0s1N0poS29JbU4wak9BUjNESHVMWVlhS2FC?=
 =?utf-8?B?UnliNEdjZzl3d2ZsYXdtVzRPbE5lcTB6aUV2SXpDTG5BalFNYmNyMlFsSXBy?=
 =?utf-8?B?a0U1eWxqS3d4cGRFeTFiWldIdEdrWEZLTDR1L3F5YklSNGRnemlSZ25VVFBu?=
 =?utf-8?B?dUlpRkNvaURVZ09hbXB4aXpvN2tCSlZtNndUTGFFSlVLREtUUkhORXFqeGp4?=
 =?utf-8?B?YnVIc1QvSkp3U3Zid05UVFRCS0g0UTJPcWpyZjV6S2ZKRkphdFgrbTRuUDly?=
 =?utf-8?B?d0dMNklQaU1YSzZla0FkN1MyT01qUGdhNFlzQXBlWFNxc3ZaMllpL04wOXgw?=
 =?utf-8?B?TzZnZVd4Y1RBcUE4YXg3SE4vN2dWbjVyQ09uVzdxK2N6Q0I3RGx5OUtlUVRM?=
 =?utf-8?B?aGNaUHhwOTl0YnI3SDhoWDhoNG4zQ1J1TGw4Vk15aG5XcDdkRHlNcHdlWDd6?=
 =?utf-8?B?QXlGbDBhMU9CZ2Nib09kZWdKVjQ5YzhMa0QvNkRmdThKbDFXSVZOUkxCM3pl?=
 =?utf-8?B?aWdSd1VWVERLdHNIRDJsR2UwYUFRTkVpOEVCU0RlblV0Zkl4aEN5UlRLdjF5?=
 =?utf-8?B?UWZNdWYxYzE5bFU0QUR3THdMbmVDWGVEUGYxZmRwVWNvbU5uQ2NkNGlMWWU3?=
 =?utf-8?B?WXUyZmc0VEFyZVF2aEx2N1lIdUJTSXJQUElWSFdZMFlEZHl2MHpXM0p3V2xR?=
 =?utf-8?B?L3ZWOFVadFBMRGhvZkNpM0o1dUFWeFQyWXdWL0Jycm5EbUpPK0oyK3NiQWNm?=
 =?utf-8?B?c2pGeFc3WkdPTXYzdCszelBMV2I0cVMybGpmQVBuUTkzOVZlb09EQmhadHdz?=
 =?utf-8?B?cDJIN25XbEtyOW4ybHQ0WjdGcFc4dkYvYnlhTnpiQThpK1ZhZ2poSVV6bmNp?=
 =?utf-8?B?eTIydEJqS0xobnRoMHFaUm5UaS9VZnpzNHo3eWxzSGZLWWNYUmNWRktiNzJk?=
 =?utf-8?B?TW05UlZPMFZ0ak5jSTRnTDkveGM3SzZpNFlVd3F5VDZEQWs3THJZQVJPMDcx?=
 =?utf-8?B?WFJmQ0ZyMldtZ0d0TDhWcFB5TDNkR2ZlL25LNDFlLytOZ2wyLzJ5Rjl5Y2hD?=
 =?utf-8?B?dVd6ZmdHRjFCek1zL25QbDkrOWt4ajNCSWZUUlRWYVJrOW1IcVJKZFF0QVJY?=
 =?utf-8?B?YmRIUkxXK3FsWkgvZ1M4eGs5WXVWZWJKd2NqYWlkb3pSNkhVL1dscUs4cUti?=
 =?utf-8?Q?FNWddL3BNtfWBM67AQ?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DM4PR12MB5152.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8787a0a1-de42-47f6-f5b4-08df5b1579c3
X-MS-Exchange-CrossTenant-originalarrivaltime: 16 Dec 2026 01:39:50.5031 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: seQXyEC+s5bU7Chivy2QWFw6YVtDkMOczYMF8DzAfGylBT1bMK1tDGxkMHVd1Z9TxQeh0+kzoun5Pexb7lDCkQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR12MB6741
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

QU1EIEdlbmVyYWwNCg0KPiAtLS0tLU9yaWdpbmFsIE1lc3NhZ2UtLS0tLQ0KPiBGcm9tOiBBbGV4
IERldWNoZXIgPGFsZXhkZXVjaGVyQGdtYWlsLmNvbT4NCj4gU2VudDogVHVlc2RheSwgRGVjZW1i
ZXIgMTUsIDIwMjYgMTA6NDkgUE0NCj4gVG86IHNhc2hpa28tcmV2aWV3c0BsaXN0cy5saW51eC5k
ZXY7IFRpbXVyIEtyaXN0w7NmIDx0aW11ci5rcmlzdG9mQGdtYWlsLmNvbT4NCj4gQ2M6IFpoYW5n
LCBKZXNzZShKaWUpIDxKZXNzZS5aaGFuZ0BhbWQuY29tPjsgYW1kLQ0KPiBnZnhAbGlzdHMuZnJl
ZWRlc2t0b3Aub3JnDQo+IFN1YmplY3Q6IFJlOiBbUEFUQ0ggdjUgMDIvMTVdIGRybS9hbWRncHUv
cmluZzogRHVyaW5nIG11bHRpLXF1ZXVlIHJlc2V0LA0KPiBvbmx5IGNhbGwgYmVnaW4gaGVscGVy
IGlmIG5lZWRlZA0KPg0KPiArIFRpbXVyDQo+DQo+IE9uIFR1ZSwgRGVjIDE1LCAyMDI2IGF0IDk6
NDfigK9BTSBBbGV4IERldWNoZXIgPGFsZXhkZXVjaGVyQGdtYWlsLmNvbT4NCj4gd3JvdGU6DQo+
ID4NCj4gPiBPbiBUaHUsIE5vdiAyNiwgMjAyNiBhdCA1OjE24oCvQU0gPHNhc2hpa28tYm90QGtl
cm5lbC5vcmc+IHdyb3RlOg0KPiA+ID4NCj4gPiA+IFRoYW5rIHlvdSBmb3IgeW91ciBjb250cmli
dXRpb24hIFNhc2hpa28gQUkgcmV2aWV3IGZvdW5kIDEgcG90ZW50aWFsDQo+ID4gPiBpc3N1ZSB0
byBjb25zaWRlcjoNCj4gPiA+IC0gW0hpZ2hdIGRybS9hbWRncHU6IHJpbmctPmd1aWx0eV9mZW5j
ZSBjaGVjayBpbg0KPiA+ID4gICBhbWRncHVfbXVsdGlfcmluZ19yZXNldF9oZWxwZXJfYmVnaW4o
KQ0KPiA+ID4gLS0NCj4gPiA+DQo+ID4gPiBjb21taXQgMTQyNzI5ZWZhMmU2ZGIwOWVhNDVlMTAx
NDdlZTA3ZjJlZTEzMWM4OA0KPiA+ID4gQXV0aG9yOiBUaW11ciBLcmlzdMOzZiA8dGltdXIua3Jp
c3RvZkBnbWFpbC5jb20+DQo+ID4gPg0KPiA+ID4gZHJtL2FtZGdwdS9yaW5nOiBEdXJpbmcgbXVs
dGktcXVldWUgcmVzZXQsIG9ubHkgY2FsbCBiZWdpbiBoZWxwZXIgaWYNCj4gPiA+IG5lZWRlZA0K
PiA+ID4NCj4gPiA+IFRoaXMgY29tbWl0IHNraXBzIGNhbGxpbmcgYW1kZ3B1X3JpbmdfcmVzZXRf
aGVscGVyX2JlZ2luKCkgaW4NCj4gPiA+IGFtZGdwdV9tdWx0aV9yaW5nX3Jlc2V0X2hlbHBlcl9i
ZWdpbigpIHdoZW4gcmluZyA9PSBndWlsdHlfcmluZyBhbmQNCj4gPiA+IHJpbmctPmd1aWx0eV9m
ZW5jZSA9PSBndWlsdHlfZmVuY2UsIHRvIHByZXNlcnZlIHRoZSByaW5nIGJhY2t1cCBmcm9tDQo+
ID4gPiByaW5nLT5hDQo+ID4gPiBwcmlvciBmYWlsZWQgcGVyLXF1ZXVlIHJlc2V0Lg0KPiA+ID4N
Cj4gPiA+ID4gZGlmZiAtLWdpdCBhL2RyaXZlcnMvZ3B1L2RybS9hbWQvYW1kZ3B1L2FtZGdwdV9y
aW5nLmMNCj4gPiA+ID4gYi9kcml2ZXJzL2dwdS9kcm0vYW1kL2FtZGdwdS9hbWRncHVfcmluZy5j
DQo+ID4gPiA+IGluZGV4IGVkYWU3NjRlYjBjNDIuLmM3MWUxYzNiNmQ3YmIgMTAwNjQ0DQo+ID4g
PiA+IC0tLSBhL2RyaXZlcnMvZ3B1L2RybS9hbWQvYW1kZ3B1L2FtZGdwdV9yaW5nLmMNCj4gPiA+
ID4gKysrIGIvZHJpdmVycy9ncHUvZHJtL2FtZC9hbWRncHUvYW1kZ3B1X3JpbmcuYw0KPiA+ID4g
PiBAQCAtMTAyNyw4ICsxMDI3LDEwIEBAIHZvaWQNCj4gYW1kZ3B1X211bHRpX3JpbmdfcmVzZXRf
aGVscGVyX2JlZ2luKHN0cnVjdCBhbWRncHVfZGV2aWNlICphZGV2LA0KPiA+ID4gPiAgICAgICAg
ICAgICAgICAqIEJhY2t1cCBjdXJyZW50IGNvbnRlbnRzIG9mIHRoZSByaW5nLg0KPiA+ID4gPiAg
ICAgICAgICAgICAgICAqIFRoZSBoZWxwZXIgdGFrZXMgY2FyZSB0byBvbmx5IHJlZW1pdCB1bnNp
Z25hbGxlZCBmZW5jZXMNCj4gPiA+ID4gICAgICAgICAgICAgICAgKiBzbyB3ZSBkb24ndCBoYXZl
IHRvIHdvcnJ5IGFib3V0IHRoYXQgaGVyZS4NCj4gPiA+ID4gKyAgICAgICAgICAgICAgKiBBIGZh
aWxlZCByaW5nIHJlc2V0IG9mIHRoZSBzYW1lIGpvYiBhbHJlYWR5IGJhY2tlZCBpdCB1cC4NCj4g
PiA+ID4gICAgICAgICAgICAgICAgKi8NCj4gPiA+ID4gLSAgICAgICAgICAgICBhbWRncHVfcmlu
Z19yZXNldF9oZWxwZXJfYmVnaW4ocmluZywgcmluZ19ndWlsdHlfZmVuY2UpOw0KPiA+ID4gPiAr
ICAgICAgICAgICAgIGlmIChyaW5nICE9IGd1aWx0eV9yaW5nIHx8IHJpbmctPmd1aWx0eV9mZW5j
ZSAhPSBndWlsdHlfZmVuY2UpDQo+ID4gPiA+ICsgICAgICAgICAgICAgICAgICAgICBhbWRncHVf
cmluZ19yZXNldF9oZWxwZXJfYmVnaW4ocmluZywNCj4gPiA+ID4gKyByaW5nX2d1aWx0eV9mZW5j
ZSk7DQo+ID4gPiA+ICAgICAgIH0NCj4gPiA+ID4gIH0NCj4gPiA+DQo+ID4gPiBbU2V2ZXJpdHk6
IEhpZ2hdDQo+ID4gPiBDYW4gY2hlY2tpbmcgcmluZy0+Z3VpbHR5X2ZlbmNlID09IGd1aWx0eV9m
ZW5jZSBkaXN0aW5ndWlzaCBhbg0KPiA+ID4gdW5jb25zdW1lZCBiYWNrdXAgZnJvbSBhIGZhaWxl
ZCBxdWV1ZSByZXNldCBpbiB0aGUgY3VycmVudCB0aW1lb3V0DQo+ID4gPiBmcm9tIGEgcHJpb3Ig
cmVzZXQgb2YgdGhlIHNhbWUgZmVuY2UgdGhhdCBhbHJlYWR5IGNvbXBsZXRlZD8NCj4gPg0KPiA+
IEBaaGFuZywgSmVzc2UoSmllKSBDYW4geW91IGRvdWJsZSBjaGVjayB0aGlzPyAgSXQgbG9va3Mg
bGlrZSBpdCBjb3VsZCBoYXBwZW4uDQpZZXMsIHRoaXMgaXMgYSB2YWxpZCBpc3N1ZS4gcmluZy0+
Z3VpbHR5X2ZlbmNlIHRyYWNrcyByZXBsYXkgaGlzdG9yeSwgc28gaXQgY2Fubm90IHJlbGlhYmx5
IGlkZW50aWZ5IGEgcGVuZGluZyBiYWNrdXAgZnJvbSB0aGUgY3VycmVudCBmYWlsZWQgcXVldWUg
cmVzZXQuDQpJ4oCZbGwgdXBkYXRlIHRoZSBwYXRjaCB0byB0cmFjayBiYWNrdXAgcHJlcGFyYXRp
b24gZXhwbGljaXRseSBwZXIgcmluZywgcHJlc2VydmluZyBpdCBhY3Jvc3MgZmFsbGJhY2sgYW5k
IGNsZWFyaW5nIGl0IHdoZW4gY29uc3VtZWQgb3IgZGlzY2FyZGVkLg0KDQpUaGFua3MNCkplc3Nl
DQo+ID4NCj4gPiBUaGFua3MsDQo+ID4NCj4gPiBBbGV4DQo+ID4NCj4gPiA+DQo+ID4gPiBhbWRn
cHVfcmluZ19zZXRfZmVuY2VfZXJyb3JzX2FuZF9yZWVtaXQoKSBsZWF2ZXMgcmluZy0+Z3VpbHR5
X2ZlbmNlDQo+ID4gPiBhbmQNCj4gPiA+IHJpbmctPnJpbmdfYmFja3VwX2VudHJpZXNfdG9fY29w
eSB1bmNoYW5nZWQgYWZ0ZXIgcmUtZW1pdHRpbmcgYSByaW5nDQo+ID4gPiByaW5nLT5zbw0KPiA+
ID4gdGhhdCBhbWRncHVfcmluZ19iYWNrdXBfdW5wcm9jZXNzZWRfY29tbWFuZHMoKSBjYW4gZGV0
ZWN0IGEgc2Vjb25kDQo+ID4gPiB0aW1lb3V0IG9mIHRoZSBzYW1lIGZlbmNlIGFuZCBzdG9wIHJl
cGxheWluZzoNCj4gPiA+DQo+ID4gPg0KPiBkcml2ZXJzL2dwdS9kcm0vYW1kL2FtZGdwdS9hbWRn
cHVfZmVuY2UuYzphbWRncHVfcmluZ19iYWNrdXBfdW5wcg0KPiBvY2Vzc2VkX2NvbW1hbmRzKCkg
ew0KPiA+ID4gICAgICAgICAuLi4NCj4gPiA+ICAgICAgICAgcmluZy0+cmluZ19iYWNrdXBfZW50
cmllc190b19jb3B5ID0gMDsNCj4gPiA+DQo+ID4gPiAgICAgICAgIGlmIChndWlsdHlfZmVuY2Ug
JiYgcmluZy0+Z3VpbHR5X2ZlbmNlID09IGd1aWx0eV9mZW5jZSkgew0KPiA+ID4gICAgICAgICAg
ICAgICAgIHJpbmctPmd1aWx0eV9mZW5jZSA9IE5VTEw7DQo+ID4gPiAgICAgICAgICAgICAgICAg
cmV0dXJuOw0KPiA+ID4gICAgICAgICB9DQo+ID4gPiAgICAgICAgIHJpbmctPmd1aWx0eV9mZW5j
ZSA9IGd1aWx0eV9mZW5jZTsNCj4gPiA+ICAgICAgICAgLi4uDQo+ID4gPiB9DQo+ID4gPg0KPiA+
ID4gV2hlbiBhIHNvZnQgcmVzZXQgc3VjY2VlZHMgYW5kIHRoZSByZS1lbWl0dGVkIGNvbW1hbmQg
c3RyZWFtIHRpbWVzDQo+ID4gPiBvdXQgYWdhaW4gYmVmb3JlIGd1aWx0eV9mZW5jZSBzaWduYWxz
LCByaW5nLT5ndWlsdHlfZmVuY2UgaXMgc3RpbGwNCj4gPiA+IGd1aWx0eV9mZW5jZS4gU2tpcHBp
bmcgYW1kZ3B1X3JpbmdfcmVzZXRfaGVscGVyX2JlZ2luKCkgYnlwYXNzZXMNCj4gPiA+IHRoYXQg
Y2hlY2sgYW5kIGxlYXZlcyByaW5nLT5yaW5nX2JhY2t1cF9lbnRyaWVzX3RvX2NvcHkgYXQgaXRz
DQo+ID4gPiBwcmV2aW91cyBub24temVybyBjb3VudCwgc28gYW1kZ3B1X211bHRpX3JpbmdfcmVz
ZXRfaGVscGVyX2VuZCgpDQo+ID4gPiBrZWVwcyByZS1lbWl0dGluZyB0aGUgc3RhbGUgYmFja3Vw
IGluIGFuIGluZmluaXRlIHNvZnQtcmVzZXQgbG9vcC4NCj4gPiA+IElmIG5ldyBqb2JzIHdlcmUg
c3VibWl0dGVkIGFmdGVyDQo+ID4gPiBkcm1fc2NoZWRfd3F1ZXVlX3N0YXJ0KCkgYXQgdGhlIGVu
ZCBvZiB0aGUgZmlyc3QgcmVzZXQsIHRoZWlyIGZlbmNlcw0KPiA+ID4gYWR2YW5jZSByaW5nLT5m
ZW5jZV9kcnYuc3luY19zZXEgd2l0aG91dCBiZWluZyBiYWNrZWQgdXA7DQo+ID4gPiBhbWRncHVf
cmluZ19zZXRfZmVuY2VfZXJyb3JzX2FuZF9yZWVtaXQoKSB0aGVuIGFsbG9jYXRlcyB0aGUgc21h
bGxlcg0KPiA+ID4gc3RhbGUgcmluZ19iYWNrdXBfZW50cmllc190b19jb3B5IERXb3JkIGNvdW50
IHdoaWxlIHJlLWVtaXR0aW5nIGFsbA0KPiA+ID4gdW5zaWduYWxlZCBmZW5jZXMgdXAgdG8gc3lu
Y19zZXEsIHVuZGVyZmxvd2luZyByaW5nLT5jb3VudF9kdyBhbmQNCj4gPiA+IHJlLWVtaXR0aW5n
IHN0YWxlIGNvbW1hbmRzIGZyb20gcmluZy0+cmluZ19iYWNrdXBbMC4uXSBmb3IgdGhlIG5ldyBq
b2JzLg0KPiA+ID4NCj4gPiA+IENvbnZlcnNlbHksIGlmIGEgc2Vjb25kIHRpbWVvdXQgcnVucyBh
IHBlci1xdWV1ZSByZXNldCBmaXJzdCwNCj4gPiA+IGFtZGdwdV9yaW5nX2JhY2t1cF91bnByb2Nl
c3NlZF9jb21tYW5kcygpIHNlZXMgcmluZy0+Z3VpbHR5X2ZlbmNlDQo+ID09DQo+ID4gPiBndWls
dHlfZmVuY2UgYW5kIGNsZWFycyByaW5nLT5ndWlsdHlfZmVuY2UgdG8gTlVMTDsgaWYgdGhhdA0K
PiA+ID4gcGVyLXF1ZXVlIHJlc2V0IHRoZW4gZmFpbHMgYW5kIGZhbGxzIGJhY2sgdG8NCj4gPiA+
IGFtZGdwdV9kZXZpY2VfaXBfc29mdF9yZXNldCgpLCB0aGlzIGNvbmRpdGlvbiBzZWVzDQo+ID4g
PiByaW5nLT5ndWlsdHlfZmVuY2UgIT0gZ3VpbHR5X2ZlbmNlIGFuZCBiYWNrcyB1cCB0aGUgcmlu
ZyBhZ2Fpbg0KPiA+ID4gaW5zdGVhZCBvZiB0ZXJtaW5hdGluZyB0aGUgcmVwbGF5IGxvb3AuIEFs
c28sIGlmIGFuIGVuZ2luZS13aWRlDQo+ID4gPiBwZXItcmluZyByZXNldCBjYWxsYmFjayAoc3Vj
aCBhcyBhbWRncHVfc2RtYV9yZXNldF9xdWV1ZV9sZWdhY3koKSBvcg0KPiA+ID4gYW1kZ3B1X3Zj
bl9yaW5nX3Jlc2V0KCkpIGZhaWxzIGFmdGVyIGNhbGxpbmcNCj4gPiA+IGFtZGdwdV9yaW5nX3Jl
c2V0X2hlbHBlcl9iZWdpbigpIG9uIGEgY29sbGF0ZXJhbCByaW5nIHdpdGggYQ0KPiA+ID4gbm9u
LU5VTEwgcmluZ19ndWlsdHlfZmVuY2UsIHRoaXMgY29uZGl0aW9uIHN0aWxsIGNhbGxzDQo+ID4g
PiBhbWRncHVfcmluZ19yZXNldF9oZWxwZXJfYmVnaW4oKSBmb3IgcmluZyAhPSBndWlsdHlfcmlu
ZyBhbmQgY2xlYXJzDQo+ID4gPiB0aGF0IGNvbGxhdGVyYWwgcmluZydzIGJhY2t1cC4NCj4gPiA+
DQo+ID4gPiAtLQ0KPiA+ID4gU2FzaGlrbyBBSSByZXZpZXcgwrcNCj4gPiA+IGh0dHBzOi8vc2Fz
aGlrby5kZXYvIy9wYXRjaHNldC8yMDI2MTEyNjA5MzQxNy4xOTI1MzgtMS0NCj4gSmVzc2UuWmhh
bmdAYQ0KPiA+ID4gbWQuY29tP3BhcnQ9Mg0K
