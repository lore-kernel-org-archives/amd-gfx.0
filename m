Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1508D606A33A
	for <amd-gfx@archiver.kernel.org>; Thu, 17 Dec 2026 18:38:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=gQZCMxeu
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A62C610E3B6;
	Thu, 17 Dec 2026 18:38:28 +0000 (UTC)
Received: from PH7PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11010063.outbound.protection.outlook.com [52.101.201.63])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AD12410E3B6
 for <amd-gfx@lists.freedesktop.org>; Thu, 17 Dec 2026 18:38:22 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=lNui09uKusoBAykb1nIRALZuUlNpnGmM/o5ovrmqi6Ec1pB4zCmu/qyv/UjHYKXVg1o4A66Ts0a8Av3e1Zew3kZIfEP0VgEJR56nTdHyczLCS3rRdAk3PivoqkdvUWcu71zlyTnhm+OXFta7721l53yZ6PK1r8mNyvIOIkKQl4Thw9WEonBJLFI2VT1yyV3Bz32qwi6XPdFwbUiDIvbxV7g1WH9w6jx/dhbW7J4rNrCgNHEMCLjCcsVyaKFF0fltSzH4UFgRpGDtuRPUA9HT0JM/yagsFB6mpdHtnGG5gQfAne9x1lAjMKRDQp3rZ28R5IjcnV7Y7TEdqkSIMwWt2g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+/m/ZSuE4vqb6uX1UTJNnUi8au4SEFUHneScySHKYFU=;
 b=WttBdRxEpu7Qn1VMMOJUyP2KtW+6sl840HRcHjComdDiHW00kNvTbG6j3FGZ8dqJuxJ/FI6sncrLiJmvYejGasqkF/30DEUNKRY8KAq6K6kFkAx69pWypNvU/CKwXqG5JJYCUQAbSIf/yhxUFpb5GzFIHk6nKKBc6iNKDZNXrc9qL6JPk8reWOeqbES+m49kFFoWRVtItaeRr8iqxaqyLHZpRNkVIi6ad46FLnX4JGh5DkkXwXcWqGf/mLdyIhwV9g4NQFN16eVMl8YqIZuQpgXe+eEPLK+Dddi/yDK/r1Bfu+065AtSyhw4LMF0TwGlBQ9xdgt9o4wW+OtvFk+dBw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+/m/ZSuE4vqb6uX1UTJNnUi8au4SEFUHneScySHKYFU=;
 b=gQZCMxeueVlXzMD95xVe3dx7H1ZdqDjkBB3Y9Xi4f2CPvuD4ddXihayXxX3aHf1mBgzW4Tg6Lwj5kaiNNo2D0EDsY8t7UYiviLeZf4Z2b4RxTuVRmPeUlPF6TC5et/MxtghoVi4tShe2bt5GXOMPTtn3F3QG0TkLDsA9iH/qv7k=
Received: from BL1SPRMB0008.namprd12.prod.outlook.com (2603:10b6:208:39e::17)
 by MN2PR12MB4160.namprd12.prod.outlook.com (2603:10b6:208:19a::19)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Thu, 17 Dec
 2026 18:38:15 +0000
Received: from BL1SPRMB0008.namprd12.prod.outlook.com
 ([fe80::1c4c:93d8:45a5:415f]) by BL1SPRMB0008.namprd12.prod.outlook.com
 ([fe80::1c4c:93d8:45a5:415f%5]) with mapi id 15.21.0709.015; Thu, 17 Dec 2026
 18:38:15 +0000
From: "Milinkovic, Dusica" <Dusica.Milinkovic@amd.com>
To: =?utf-8?B?VGltdXIgS3Jpc3TDs2Y=?= <timur.kristof@gmail.com>, "Koenig,
 Christian" <Christian.Koenig@amd.com>, "Lazar, Lijo" <Lijo.Lazar@amd.com>,
 "Deucher, Alexander" <Alexander.Deucher@amd.com>, "Zhang, Jesse(Jie)"
 <Jesse.Zhang@amd.com>
CC: "amd-gfx@lists.freedesktop.org" <amd-gfx@lists.freedesktop.org>
Subject: RE: [PATCH v3] drm/amdgpu: force complete HW fences only after the
 engines are stopped
Thread-Topic: [PATCH v3] drm/amdgpu: force complete HW fences only after the
 engines are stopped
Thread-Index: AQHdi8/rUoy6wcLtL0etKE5unfLpPLdd/fIAgAAWPWCAAAb/AIAABYyAgANE3QCAACyYUA==
Date: Thu, 17 Dec 2026 18:38:14 +0000
Message-ID: <BL1SPRMB000874FAC058DF1AF200EA53ED5D2@BL1SPRMB0008.namprd12.prod.outlook.com>
References: <20261211141241.23975-1-Dusica.Milinkovic@amd.com>
 <20261214133415.34718-1-Dusica.Milinkovic@amd.com>
 <b371ad4a-6a15-4390-b016-3fb7bed3f799@amd.com>
 <BL1SPRMB00087702332681D89CD370DAED5F2@BL1SPRMB0008.namprd12.prod.outlook.com>
 <c804c3d1-6046-4909-b0fd-102c4d2dc222@amd.com>
 <b437328e-ff1d-4111-9ae2-29b0c26d401e@amd.com>
 <0e9194b02a32062630327325abfd94edddb4ae99.camel@gmail.com>
In-Reply-To: <0e9194b02a32062630327325abfd94edddb4ae99.camel@gmail.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Enabled=True;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_SiteId=3dd8961f-e488-4e60-8e11-a82d994e183d;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_SetDate=2026-12-17T18:32:00.0000000Z;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Name=AMD General
 v26; MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_ContentBits=3;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Method=Standard
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: BL1SPRMB0008:EE_|MN2PR12MB4160:EE_
x-ms-office365-filtering-correlation-id: 91c4a88f-a163-42d9-ace8-08df5c6ce945
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|23010399003|366016|376014|1800799024|18002099003|22082099003|38070700021|10067099003|261022075727099003|261022105027099003|261021121427099003|261026140227099003|261026121527099003|261028144727099003|261102123227099003|261009221227099003|4143699003|11063799006|56012099006|261009223027099003;
x-microsoft-antispam-message-info: IM81XQYGF2uINjangUUZl/RirIFBGYinQ4V7TJPSROPQlZ50LJ9euPAkTTHEvQzGM7aAuGmcTg6X7n3Dqq/wkmJf9mNZ/CAxIVGH6or6TiEuo0P92aEMAoOCyxvbhPevtaI0EJRLs/mz8dOcOtHTeZjpalLU+8/7GNOiMPRLF+CDf0itBKuQ32cu5SBKJsMGjRfLWXOITAP7L0jWZI7NpFGb9IbfZYIHsOMmcPp+JkJvhPXNA0PXbryvEvnVg5VicxlG/w4qCG6V5yTN7rtQQq+4fPQgxUGbW3qM6NhH6iriwq/wQcCQ0jJXHKcjsLbGPMuX3t/SV4Wx8TYBxEGDoHzy+g1Fntr5gS5g3oPbYcH1UWpuohFlwuAe0Z+YZhKxOfZvA1P4Hkt0eyo/kV6jvU8S6njZq6kz09srdFt68xV1kcn91RRpG3IHHLn96scctTgKa1nYHvCEQc1fQVGCYsOX9sVWsCxj6wRDhUz/o5B0VMlycxggLajHsPsToFA642LAZrMUO6rWTtai6iF+HNJyvbdqV14DhBOuEmIHg/PXXUN5UnJEsVbWvjY5DeKDUxjmqYQrvb6QDghypzodVumlHLZtz3TXW3X8eqesvr8Y6hdQ7FH/P++bl24r9TR5JXuK9tiwDwF2/VVQ0uxIKAb5PgV5Ks8N+1fLy875QoE+2j9Bp78s8CCoZTqAD8BwjHqlrJbXZhNIPebftb0xpgTXK8d+d07HYFUs/zj8ot8=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BL1SPRMB0008.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(18002099003)(22082099003)(38070700021)(10067099003)(261022075727099003)(261022105027099003)(261021121427099003)(261026140227099003)(261026121527099003)(261028144727099003)(261102123227099003)(261009221227099003)(4143699003)(11063799006)(56012099006)(261009223027099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?cCthdzI2OERWMk5FdGgyNGxQenBKd2paUEZzKzVKNmEwdkRNMStlTFhtOEZ5?=
 =?utf-8?B?Ky9HenBMakt1UG0rTlMzSFM5c3VxWDBINVUzZnBzejYzSFlpWnNOemZlK2x1?=
 =?utf-8?B?Q2lLcVpQWnJQZ1JUc1BiamJNMnovcHhyK1pxU0h5V3IveG9rTSs0QUpiRkpO?=
 =?utf-8?B?bDNBMk5PellQREJNeTN6M0pNUnpzdUpVUEJaeDRpQUZucjNqRmtqUzRFOEUr?=
 =?utf-8?B?NUtBQ2IxVnU3bHRNR1d4cEpzWGtDL01EN0lJYzZMU1VqZkI2eUE4VklVcUJX?=
 =?utf-8?B?V3BraUJVb0dXUkhGb3NEM0NINStlVkk4TkNVNEJhOXB5b3JtRVBxTlNxK2JS?=
 =?utf-8?B?bFF1bC9PV2tPSTNxWXlZbXI0cWFNbFVlazBBWncyNW9vaEs2MlZDSXMrVS9U?=
 =?utf-8?B?RmJjQW1iYkltRWF6NWdEaDhIYUNacDBsbzhZbitMVE1jL0YyUTVhR0ZNdVBz?=
 =?utf-8?B?bGFXS0o0c3hXUTdzMm9sT25ISWpLSWhXSWNMbGZXSEJzTEQ4dkFIODlEb09B?=
 =?utf-8?B?c3h1MEV4RUFRT0NPZnRsc1NzbEFJSXEyUjBycC80TnB0RDNhREdmWGNTRFJY?=
 =?utf-8?B?NitvTlRETjg2V2p1WU1oY1ZubHR2c0I4VzhweEdGWGxPTmt6aklFaTdIem9F?=
 =?utf-8?B?NjZJeVF4TWhUd3dZYTlGZnVqMUtBOHlKRWFPMTVnYzhGYlJwUThQZXpEQVZP?=
 =?utf-8?B?ZzgyYi9LQjFFK1FPSHlUK0l0UXRHQzBLWG1aeEwvWmZ1alBlaEJtdjlmVjlj?=
 =?utf-8?B?RWc3R0ROam45TTVieVZsZWFWRTFvYWpOMHRuOUVXb0tORlRjaWthc1JucnNn?=
 =?utf-8?B?RUVYN2h3aXNYeDFoaUQ4VURWN1VBQ21kVGliODVZdEJzM0VWSmpjQnlTcXlX?=
 =?utf-8?B?YjVmN1JML1dpTFZYYitOcjMvYlA3cXZjVmhLcjlsWmxyUlE2YWExcjRJRjBa?=
 =?utf-8?B?OTN0UitSS3NHR0hoSHpCTWNoN29ZQndORndDNlJXOU9qMHdpMUhxY00rdXNq?=
 =?utf-8?B?em4waFBYVlpWL29JSWZKYzBHZDFncThuNDVMYzlMYmh4K1pyc2hiRkZCTnIr?=
 =?utf-8?B?Sjh3L3d6aktkd3NCYzJXTmdKcU1Ia2lMK05mUWhiV1h5N0lOUjFJcVZLM1RY?=
 =?utf-8?B?L0VPRW1Hd1hqKy9YVUVGMnpSSFpLS3RUMEpxUG94bndWeHhYVDFwM2xLTFB3?=
 =?utf-8?B?NWVKM1dlU2M2MmhmVnVwTDNFRFB4UUFCNkNhL0FWKzFFNkRxcktRSEloc24x?=
 =?utf-8?B?WWRUanZFOVUxaEczZ2s0QzA0TTllNHhIU2VUWXR2V2RabzBzRWhLbVhWWGhw?=
 =?utf-8?B?ejl3Q21BRGRPQlFick1FVWlNdEhrWFozTjJaR2VBVUJCRWFPYjZpK1BFZlhN?=
 =?utf-8?B?SFhDTnJ4WVVMZmYzcCtCbzNMRDdKczVibEROZzN2VWRrYkYzSjJYYmloVzRS?=
 =?utf-8?B?MlZ6Y2o0c0pWdFgxRTFqQTVZRW1pTnNoN1NiNVFJTFVsUkZ6TTViT2RSNkhq?=
 =?utf-8?B?UmRnd1VRRmdTZDMzNTl3L3AyaUtqSmVXZlI2QVEzR1o3SE9UV0gzcWxsQ0xR?=
 =?utf-8?B?L2JhNzkwUm9zNFlMdkpEVUxzSjJaQi9aNnpSbmc5Z1haYkx0ZEZTU1BXcFpU?=
 =?utf-8?B?YnZJbnJzTEwvU09td1RpZDZMRFNFRHdMNVBSQXR5ZGF6bWJySWIwMzAwNFpP?=
 =?utf-8?B?Q1greWRRQ29NaDR2VFNLZVVGWTBRa1ZpNkdmbTZCNEFsQXlrdjZac21KSnNS?=
 =?utf-8?B?UDQ1OWJEOER6clB4ZlFqbUQ4OHVvaDlLeDBQNjZlbXlPY2pFa0NlSW1CNUQ0?=
 =?utf-8?B?RlRhbytxZnlqdVNIYnBOazJSSlp4VGZkeVJLOWNTcWZMTk9WL1diNkZBaW0v?=
 =?utf-8?B?YVdBbGUwV3VyWXRHb0pSbjNWVVAyNFZMTlFqOWtQR1hGbXlCd1B1QWxqQTFT?=
 =?utf-8?B?OGFYWE5MS25vRE50QWRIbFVrWkFQVFJvaTVZNWNHazBsNWhVT25zWW5aWUw4?=
 =?utf-8?B?OVdyeEQwUk5qTk5RdVU0UjZNSVZjSWpUQWJiTVF6eGVyOThZR2txMCtQb0xm?=
 =?utf-8?B?ZHE1Wjg3cXY2YTNzUGN0cjc0YnRWb1lJc1lIbEwzbzNsSlByMXQ4aHhhTEpR?=
 =?utf-8?B?MnJyWEl6T1RGS1FIV3Npc1RNZWIyTlcxM1B4RmozaEI1QkJaczMrQXdhUzV1?=
 =?utf-8?B?QmJndlRjc3JMYThmMlcyalcybmFKVjRucjNYNUF4K3pDQWg5czJDNFVuU3hP?=
 =?utf-8?B?aVpCUGl4MndDVEJxdDFhK0NFMmZ3MEdPcWw3SjNSSE5sMnZYMVQzLzB4eWNt?=
 =?utf-8?Q?CcngaMpwl1D/ksMFSl?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: BL1SPRMB0008.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 91c4a88f-a163-42d9-ace8-08df5c6ce945
X-MS-Exchange-CrossTenant-originalarrivaltime: 17 Dec 2026 18:38:14.9043 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: d6uCMExYsm8vs0UNy81rn/lhzwo/9AzvK5VeU6VP7ap5cUvve+IRRFaoCIe3WzZn7cGXUKiffhaq/35MdLYgSg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN2PR12MB4160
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
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

QU1EIEdlbmVyYWwNCg0KT24gVGh1LCAyMDI2LTEyLTE3IGF0IDE2OjUzICswMTAwLCBUaW11ciBL
cmlzdMOzZiB3cm90ZToNCj4gT24gVHVlLCAyMDI2LTEyLTE1IGF0IDE0OjU3ICswMTAwLCBDaHJp
c3RpYW4gS8O2bmlnIHdyb3RlOg0KPiA+ID4gPiAyLiBLZWVwIHRoaXMgY3VycmVudCBhcHByb2Fj
aCBhbmQgc29tZWhvdyBoYW5kbGUgdGhlIFVWRCBhbmQNCj4gPiA+ID4gbGVnYWN5IERQTSBjYXNl
cz8NCj4gPg0KPiA+IFRoYXQgaXMgdGhlIHdheSB0byBnby4gSSB0aGluayBUaW11ciBjb3VsZCBt
YXliZSBoZWxwIHRlc3RpbmcgdGhvc2UNCj4gPiBvbGRlciBIVyBnZW5lcmF0aW9ucy4NCj4NCj4g
SSBjYW4gaGVscCB0ZXN0Lg0KPg0KPiBDYW4geW91IHBsZWFzZSBleHBsYWluIHdoYXQgYXJlIHRo
ZSBjb25jZXJucyB3aXRoIFVWRCBhbmQgbGVnYWN5IERQTT8NCg0KSGkgVGltdXIsDQp0aGFua3Mg
Zm9yIGhlbHBpbmchDQoNClBsZWFzZSBoYXZlIGEgbG9vayBhdCB2NSwgIltQQVRDSCB2NV0gZHJt
L2FtZGdwdTogZm9yY2UgY29tcGxldGUgSFcNCmZlbmNlcyBvbmx5IGFmdGVyIHRoZSBlbmdpbmVz
IGFyZSBzdG9wcGVkIiBvbiBhbWQtZ2Z4LiBXZSBhcmUgc3RpbGwgZGlzY3Vzc2luZywgYnV0IHdl
J2QgcmVhbGx5IGFwcHJlY2lhdGUgeW91ciByZXZpZXcgYXMgd2VsbCwgc2luY2UgeW91IGhhdmUg
YmVlbiB3b3JraW5nIG9uIHRoZSBHUFUgcmVzZXQgdG9vLg0KDQpUaGUgY29uY2VybnMgYXJlOg0K
VVZEOiB1bmxpa2UgdGhlIG90aGVyIHJpbmdzLCB0aGUgVVZEIGZlbmNlIGlzbid0IGluIHRoZSB3
cml0ZWJhY2sgbWVtb3J5IGJ1dCBpbiBWUkFNLCByaWdodCBiZWhpbmQgdGhlIFVWRCBmaXJtd2Fy
ZS4gQWZ0ZXIgYSBmdWxsIEFTSUMgcmVzZXQgVlJBTSBjYW4ndCBiZSBhY2Nlc3NlZCB1bnRpbCB0
aGUgQVNJQyBpcyBwb3N0ZWQgYWdhaW4sIHdoaWxlIHdpdGggdGhpcyBwYXRjaCB0aGUgZmVuY2Vz
IGFyZSBvbmx5IGZvcmNlIGNvbXBsZXRlZCBhZnRlciB0aGUgcmVzZXQuDQpTbyB2NSBzaWduYWxz
IHRoZSBVVkQgZmVuY2VzIGluIHNvZnR3YXJlIG9ubHksIHdpdGhvdXQgdG91Y2hpbmcgdGhlIGZl
bmNlIG1lbW9yeSwgYW5kIGtlZXBzIHRoZSBmYWxsYmFjayB0aW1lciBmcm9tIHJlYWRpbmcgaXQg
ZHVyaW5nIHRoZSByZXNldC4gYW1kZ3B1X3V2ZF9yZXN1bWUoKSB3cml0ZXMgdGhlIGZlbmNlIG1l
bW9yeSBhZ2FpbiBkdXJpbmcgdGhlIHJlc3VtZS4NCg0KTGVnYWN5IERQTTogYW1kZ3B1X2RwbV9j
b21wdXRlX2Nsb2NrcygpIChsZWdhY3kgRFBNIGFuZCBwb3dlcnBsYXksIHNvIFNJL0NJSy9WSSkg
d2FpdGVkIGZvciB0aGUgZmVuY2VzIG9mIGFsbCByaW5ncyB3aXRob3V0IGEgdGltZW91dC4gSXQn
cyBjYWxsZWQgZnJvbSBkaXNwbGF5IGNvbW1pdHMgYW5kIHRoZSBTSSBVVkQvVkNFIGlkbGUgd29y
ayBhbmQgc3VzcGVuZC4gU2luY2UgdGhlIGZlbmNlcyBhcmUgbm93IG9ubHkgc2lnbmFsZWQgYWZ0
ZXIgdGhlIHJlc2V0LCBhIHdhaXRlciB0aGVyZSBjb3VsZCBibG9jayB0aGUgcmVzZXQuIHY1IHN0
b3BzIHdhaXRpbmcgb25jZSBhIHJlc2V0IHN0YXJ0cyBhbmQgc2tpcHMgdGhlIGNsb2NrIHVwZGF0
ZSB0aGVuLg0KDQpXaGF0IHdvdWxkIGhlbHAgbW9zdCBpcyBhIEdQVSByZXNldCwgZS5nLiB0aHJv
dWdoIC9zeXMva2VybmVsL2RlYnVnL2RyaS88Tj4vYW1kZ3B1X2dwdV9yZWNvdmVyLCBvbiBhIEdQ
VSB3aXRoIFVWRCBhbmQgbGVnYWN5IERQTSBvciBwb3dlcnBsYXkgKFNJL0NJSy9WSSksIGlkZWFs
bHkgd2hpbGUgYSBVVkQgdmlkZW8gZGVjb2RlIGlzIHJ1bm5pbmcsIGFuZCBjaGVja2luZyB0aGF0
IHRoZSByZXNldCBzdWNjZWVkcyBhbmQgdmlkZW8gZGVjb2RlIHN0aWxsIHdvcmtzIGFmdGVyd2Fy
ZHMuDQoNClRoYW5rcywNCkR1c2ljYSBNaWxpbmtvdmljDQoNCg0KLS0tLS1PcmlnaW5hbCBNZXNz
YWdlLS0tLS0NCkZyb206IFRpbXVyIEtyaXN0w7NmIDx0aW11ci5rcmlzdG9mQGdtYWlsLmNvbT4N
ClNlbnQ6IFRodXJzZGF5LCBEZWNlbWJlciAxNywgMjAyNiA0OjUyIFBNDQpUbzogS29lbmlnLCBD
aHJpc3RpYW4gPENocmlzdGlhbi5Lb2VuaWdAYW1kLmNvbT47IExhemFyLCBMaWpvIDxMaWpvLkxh
emFyQGFtZC5jb20+OyBNaWxpbmtvdmljLCBEdXNpY2EgPER1c2ljYS5NaWxpbmtvdmljQGFtZC5j
b20+OyBEZXVjaGVyLCBBbGV4YW5kZXIgPEFsZXhhbmRlci5EZXVjaGVyQGFtZC5jb20+OyBaaGFu
ZywgSmVzc2UoSmllKSA8SmVzc2UuWmhhbmdAYW1kLmNvbT4NCkNjOiBhbWQtZ2Z4QGxpc3RzLmZy
ZWVkZXNrdG9wLm9yZw0KU3ViamVjdDogUmU6IFtQQVRDSCB2M10gZHJtL2FtZGdwdTogZm9yY2Ug
Y29tcGxldGUgSFcgZmVuY2VzIG9ubHkgYWZ0ZXIgdGhlIGVuZ2luZXMgYXJlIHN0b3BwZWQNCg0K
T24gVHVlLCAyMDI2LTEyLTE1IGF0IDE0OjU3ICswMTAwLCBDaHJpc3RpYW4gS8O2bmlnIHdyb3Rl
Og0KPiBPbiAxMi8xNS8yNiAxNDozNywgTGF6YXIsIExpam8gd3JvdGU6DQo+ID4gT24gMTUtRGVj
LTI2IDY6NTQgUE0sIE1pbGlua292aWMsIER1c2ljYSB3cm90ZToNCj4gPiA+IEFNRCBHZW5lcmFs
DQo+ID4gPg0KPiA+ID4gPiBHaXZlbiB0aGF0IHByb2Nlc3NlcyBhcmUgbm90IGV4cGVjdGVkIHRv
IGNvbnRpbnVlIG9yIHVzZSBzdGFsZQ0KPiA+ID4gPiBidWZmZXJzIGFmdGVyIHRoZSBkZXZpY2Ug
cmVzZXQsIHdoeSBub3QganVzdCByZXN5bmMgdGhlIHNlcQ0KPiA+ID4gPiB2YWx1ZSAoZXg6IHdp
dGgNCj4gPiA+IGFtZGdwdV9mZW5jZV93cml0ZSkgYWZ0ZXIgYSByZXNldD8NCj4gPiA+DQo+ID4g
PiBUaGF0IGlzIHdoYXQgbXkgZmlyc3QgdmVyc2lvbiBkaWQuIEJ1dCwgQ2hyaXN0aWFuIHBvaW50
ZWQgb3V0IHRoYXQNCj4gPiA+IHRoZSBmZW5jZXMgY2FuIG9ubHkgYmUgZm9yY2Ugc2lnbmFsZWQg
YWZ0ZXIgdGhlIEhXIGlzIHN0b3BwZWQuDQo+ID4gPiBTaWduYWxpbmcgdGhlbSBlYXJseSBhbHNv
IHNpZ25hbHMgdGhlIHNjaGVkdWxlcidzIGZpbmlzaGVkIGZlbmNlcywNCj4gPiA+IHNvIFRUTSBh
bmQgb3RoZXIgd2FpdGVycyBtYXkgZnJlZSBvciByZXVzZSB0aGUgbWVtb3J5IG9mIHRob3NlDQo+
ID4gPiBqb2JzIHdoaWxlIHRoZSBlbmdpbmVzIHdoaWNoIHdlcmUgbm90IGh1bmcgYXJlIHN0aWxs
IHJ1bm5pbmcuIFRoYXQNCj4gPiA+IGRvZXNuJ3QgZGVwZW5kIG9uIHRoZSBwcm9jZXNzZXMgY29u
dGludWluZyBhZnRlciB0aGUgcmVzZXQsIHdoaWNoDQo+ID4gPiBpcyB3aHkgdGhpcyBwYXRjaCBt
b3ZlcyB0aGUgZm9yY2UgY29tcGxldGlvbiBpbnN0ZWFkLg0KPiA+ID4NCj4gPg0KPiA+IEFib3V0
IHRoZSByZXN5bmMgLSB3aGF0IEkgbWVudGlvbmVkIGlzIHRvIGRvIHRoaXMgZHVyaW5nIGlwX3Jl
c3VtZQ0KPiA+IGZvciByaW5ncyBvZiB0aGUgb25seSBhZmZlY3RlZCBJUHMuIEl0J3Mgbm90IGFm
ZmVjdGluZyB1bmFmZmVjdGVkDQo+ID4gSVBzIGR1cmluZyBhIHJlc2V0LiBBbHNvLCBubyBjaGFu
Z2UgdG8gdGhlIGV4aXN0aW5nIGZvcmNlDQo+ID4gY29tcGxldGlvbiwgbW92aW5nIGl0IHNlZW1z
IHRvIGJlIGNyZWF0aW5nIHRvbyBtYW55IG90aGVyIHByb2JsZW1zDQo+ID4gdGhvdWdoIHRoZSBy
aWdodCB0aGluZyB0byBkbyBpcyB0byBmb3JjZSB0aGVtIGFmdGVyIEhXIHVud2luZC4NCj4gPg0K
PiA+IEZvciBjb21wdXRlLCBleHBlY3RhdGlvbiBpcyBubyBjbGllbnQgaXMgd2FpdGluZyBvbiB0
aG9zZSB1bmZpbmlzaGVkDQo+ID4gb25lcy4gVGhleSB3b3VsZCBoYXZlIGFscmVhZHkgZXhpdGVk
IHNpbmNlIGEgcmVzZXQgZXZlbnQgaXMgc2VudCB0bw0KPiA+IHRoZW0uIEkgZG9uJ3Qga25vdyBh
Ym91dCBnZnggb3Igb3RoZXIgSVAgcmVsYXRlZCBwcm9jZXNzZXMuDQo+ID4NCj4gPiBUaGFua3Ms
DQo+ID4gTGlqbw0KPiA+DQo+ID4gPiBUaGUgZG93bnNpZGUgaXMgdGhhdCBtb3ZpbmcgaXQgdG91
Y2hlcyBtb3JlIHRoYW4gSSBleHBlY3RlZC4NCj4gPiA+IFNhc2hpa28gQUkgZm91bmQgbW9yZSBw
cm9ibGVtcyBpbiB2MywgYWxsIG9uIG9sZGVyIEFTSUNzOiB0aGUgVVZEDQo+ID4gPiBmZW5jZSBs
aXZlcyBpbiBWUkFNLCBhbmQgdGhlIGxlZ2FjeSBEUE0gY29kZSB3YWl0cyBmb3IgdGhlIGZlbmNl
cw0KPiA+ID4gb2YgYWxsIHJpbmdzIGR1cmluZyB0aGUgcmVzZXQgc3VzcGVuZCwgd2hpY2ggY2Fu
IG5vdyBkZWFkbG9jay4NCj4NCj4gVGhhdCBjb3VsZCBkZWFkbG9jayBiZWZvcmUgYXMgd2VsbC4g
V2FpdGluZyBmb3IgZmVuY2VzIGluc2lkZSB0aGUNCj4gcmVzZXQgaGFuZGxlciBpcyBhIG1hc3Np
dmUgTk8tR08uDQo+DQo+IEZpeGluZyB0aG9zZSBwcm9wZXJseSBuZWVkcyBtb3JlIGNoYW5nZXMg
d2hpY2ggSSBjYW4ndCB0ZXN0Lg0KPiA+ID4NCj4gPiA+IGhpIEBLb2VuaWcsIENocmlzdGlhbiwg
QExhemFyLCBMaWpvIEknZCByZWFsbHkgYXBwcmVjaWF0ZSB5b3VyDQo+ID4gPiBvcGluaW9uIG9u
IGhvdyB0byBjb250aW51ZS4gSSBzZWUgYSBmZXcgb3B0aW9uczoNCj4gPiA+DQo+ID4gPiAxLiBP
bmx5IHJlc3luYyB0aGUgc2VxIHZhbHVlIGFmdGVyIHRoZSByZXNldC4gVGhhdCB3b3VsZCBiZSBh
DQo+ID4gPiBzbWFsbCBjaGFuZ2Ugd2hpY2ggZml4ZXMgdGhlIElCIHRlc3QgZmFpbHVyZSwgYWx0
aG91Z2ggdGhlIGZlbmNlcw0KPiA+ID4gd291bGQgc3RpbGwgYmUgc2lnbmFsZWQgZWFybHkuDQo+
DQo+IENsZWFyIE5BSyBmcm9tIG15IHNpZGUgdG8gdGhhdC4NCj4NCj4gPiA+IDIuIEtlZXAgdGhp
cyBjdXJyZW50IGFwcHJvYWNoIGFuZCBzb21laG93IGhhbmRsZSB0aGUgVVZEIGFuZA0KPiA+ID4g
bGVnYWN5IERQTSBjYXNlcz8NCj4NCj4gVGhhdCBpcyB0aGUgd2F5IHRvIGdvLiBJIHRoaW5rIFRp
bXVyIGNvdWxkIG1heWJlIGhlbHAgdGVzdGluZyB0aG9zZQ0KPiBvbGRlciBIVyBnZW5lcmF0aW9u
cy4NCj4NCj4gVGhhbmtzIGZvciBsb29raW5nIGludG8gdGhhdCwNCj4gQ2hyaXN0aWFuLg0KDQpJ
IGNhbiBoZWxwIHRlc3QuDQoNCkNhbiB5b3UgcGxlYXNlIGV4cGxhaW4gd2hhdCBhcmUgdGhlIGNv
bmNlcm5zIHdpdGggVVZEIGFuZCBsZWdhY3kgRFBNPw0KDQpUaGFua3MsDQpUaW11cg0KDQoNCg0K
Pg0KPiA+ID4gMy4gTWF5YmUgYSBjb21iaW5hdGlvbjogdGhlIHJlc3luYyBmaXJzdCB0byBmaXgg
dGhlIHJlc2V0IGZhaWx1cmUsDQo+ID4gPiBhbmQgbW92aW5nIHRoZSBmb3JjZSBjb21wbGV0aW9u
IGxhdGVyIGFzIGEgc2VwYXJhdGUgY2hhbmdlPw0K
