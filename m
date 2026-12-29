Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3847B606A31F
	for <amd-gfx@archiver.kernel.org>; Tue, 29 Dec 2026 15:18:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=ZsfpbT49
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D432110F6F1;
	Tue, 29 Dec 2026 15:17:58 +0000 (UTC)
Received: from TY3P286CU002.outbound.protection.outlook.com
 (mail-japaneastazolkn19010003.outbound.protection.outlook.com [52.103.43.3])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B00C810F51C;
 Tue, 29 Dec 2026 11:13:40 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=c6Mh1kVLbhwECFUEhXFjNvEHvx/Pyt8SLoDk9hw/xRlen0oene1pgPMEjrsvP1sZS++vomBxAGYGfqJCEjFsxDbuijoDI/NDlZgC2U8vxnnHmq9N+cRMklT6FDY4ZyVQg5OIHFKs4PTsOk63OwuTinQ1mnIDEL/dsqpyveGUQRm5c5yLzythASVnIGsW2dY+TAe2cbRkccGnEAS8VrBHU9LQDVO5OMe0Npx+g59TI50wA0mrFVAWl5MCb0pmZs2u5oCnG6IXJ+PPXECv25IaBjrhKf99Ye+y2dw2MbkMaoR5Pk9huJ+6hAtm2A7/rzRQx2j+u4UmOEav7QBu9V34nQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=502/unJYA1Gc8pDWP0GMVlQlc/tEXmYxBncckvOyvFE=;
 b=CSXOJI1jbuhK/f0E9xeOAM3qPb2nH+CmQxOT5QQrbGxY/Ic8HlRkuLVCg8NWB4JCgNOtBmjz9am5X7zZCW3rgxzyAD6XVGCg0p8j/qzzLnxNze9G5KKJ/UJYBC1TxSFAAFz53htnitb8GRflFe2SO54bEdaVhJOs7cZb+ogKSX8BUX2/BNVDU37tIuJifMwuEKmCULmYvvFkg/ymq8sSJ8VEqQAB2AVLl4kjxhVVh9U77O4ur/9CX7gVmBUdjziwM/Hv5VFHp75FyvbsQ7+OdCiAkv9gAthUe/tmZjnodtKGyhxVX5WbdfuUolMs/0JR8iDhQgzKM7pcAdrHyOjsXA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=502/unJYA1Gc8pDWP0GMVlQlc/tEXmYxBncckvOyvFE=;
 b=ZsfpbT49LxqOb3iObpqNNyPdDGdRgmzRRGMz1jcVHqQ6EWhdBYe3rr1bJ9cL08LEMigPO5qZ5JjvWM6Xb81JKQ9nCXUrX9syv+pakhwjMoHVjMA83KokV1vjJRtvUq6ZLT0b3coe7b3W562XrM61JM9L73FmMod/0DnPBfwmR1znpXwnNAro6muqlAr7hyC8Nonu+o4EaTwLza80hdWBTbnAspVVpb9KHM+SzZLfuz4yQhsF5DosTupx+ScB1uSXFEXt709tyFMI0O/Hy5jxlUExdeY/StLkbLXkKO+l8wbXiL56Obz/B14juzD00NgFJ2N+IcBqi1T0bxf5rm9Qjg==
Received: from TYCPR01MB11206.jpnprd01.prod.outlook.com
 (2603:1096:400:3c1::10) by TYWPR01MB8744.jpnprd01.prod.outlook.com
 (2603:1096:400:16e::9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Tue, 29 Dec
 2026 11:13:35 +0000
Received: from TYCPR01MB11206.jpnprd01.prod.outlook.com
 ([fe80::3d42:62fc:8944:7ecc]) by TYCPR01MB11206.jpnprd01.prod.outlook.com
 ([fe80::3d42:62fc:8944:7ecc%5]) with mapi id 15.21.0755.013; Tue, 29 Dec 2026
 11:13:35 +0000
From: =?utf-8?B?4oCMIEZ1d2FraQ==?= <fuwaki.me@outlook.com>
To: "amd-gfx@lists.freedesktop.org" <amd-gfx@lists.freedesktop.org>,
 "alexander.deucher@amd.com" <alexander.deucher@amd.com>,
 "christian.koenig@amd.com" <christian.koenig@amd.com>
CC: "timur.kristof@gmail.com" <timur.kristof@gmail.com>,
 "mario.limonciello@amd.com" <mario.limonciello@amd.com>, "leo.liu@amd.com"
 <leo.liu@amd.com>, "ruijing.dong@amd.com" <ruijing.dong@amd.com>,
 "david.rosca@amd.com" <david.rosca@amd.com>,
 "dri-devel@lists.freedesktop.org" <dri-devel@lists.freedesktop.org>
Subject: [PATCH v2] drm/amdgpu: cancel VCE encoding sessions on suspend
Thread-Topic: [PATCH v2] drm/amdgpu: cancel VCE encoding sessions on suspend
Thread-Index: AQHdl4WlYbgIvGdL802V0TVsHxhAHg==
Date: Tue, 29 Dec 2026 11:13:34 +0000
Message-ID: <20261229111317.49518-1-fuwaki.me@outlook.com>
Accept-Language: zh-CN, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: TYCPR01MB11206:EE_|TYWPR01MB8744:EE_
x-ms-office365-filtering-correlation-id: 6fd88426-9e61-4812-9eea-08df659cc7b0
x-microsoft-antispam: BCL:0;
 ARA:14566002|19110799012|261223233016899003|5062599005|15080799012|24021099003|25031999004|12121999013|41001999006|8060799015|8062599012|31061999003|38102599003|25010399006|4140399003|26104999009|440099028|4302099013|3412199025|102099032|40105399003|10035399007|52005399003|1602099012;
x-microsoft-antispam-message-info: =?utf-8?B?Tms1Q0pPWnR3TEZnNzZTS2tTeGFsZlhuaEN0QmY5S1ljT1R3SUN0VEcrTHlN?=
 =?utf-8?B?RTk1cHRSL1lMTkF1ZHdZNDVLalJXclEzbVRNMFVSTE9ydUVyV1o5bXBndlpr?=
 =?utf-8?B?NHJGekFzMW9LM1lpcnpnMFlURDhXOWlRV2ZjQVlUTExLem1TWmR5SGE4dEpE?=
 =?utf-8?B?RUtFL3N4dVZ6SEREY1R1UWdIemovaFhORTRLY1JJMm5HdWtJNVpCd2YrMFNt?=
 =?utf-8?B?QWNPWldtakoybldlU1JRSnh4Z1BUMitJTStCb2NKLy9jZWFYSWl1UTVhRUtY?=
 =?utf-8?B?b0RtNElYZ2JvcndEdDRvbUFuaG9tVFNIcG94RXRsd005WnowSjNCZDJZNVFw?=
 =?utf-8?B?OXA3eElNMXZiQnp6Q0NSL2kzV1R0dHE2Ly8vYTJQc1FKeWU3NXpCYk91TWJN?=
 =?utf-8?B?Sm5jRHRpQlZPenh5dzJyb0NlUkdJN0NlMzZCb0dWNWwzWnFtaWQ3UFg3bnFD?=
 =?utf-8?B?M1NESGxmUHdjMEJZR2dZYUJEZFlYQlB3TUQ2b3pVb09tY2t5YTc1RktZSTJM?=
 =?utf-8?B?M1Fsbjk5ME56djNRWFVDTjVEdTdLekRTaEJpOXMvRWpkdmVGMDFuZU13YTZr?=
 =?utf-8?B?K0ZOdTViNGdYcnlBeitkV1ZGcW0wSWpZQlM1V2IxK2FwSFkzbXp2ZmpKRms1?=
 =?utf-8?B?Q1lGeVd0MVZ3RWlPd3VwNHliR1ZTeWVYSlAzY0MrUHE2UE90c2g5ZVp3T2J2?=
 =?utf-8?B?WFNjLzdoYWJibFBEbk9ZaHh0TFoyQ3VmUWZNWDd1dlBQeEtKSVpndHlOR0F1?=
 =?utf-8?B?aHFCdU9JWlFTOHlsa2o4ZVBDSjdqenVWUGc5YzFKZVdzYzFYUlBQZzZuTWFR?=
 =?utf-8?B?eVhCZ0poRnUvRmovNWhOek9WT2tHbWRoeVdIQ0lQUldvUFVTS2NYOE9vRjVB?=
 =?utf-8?B?dmFIbGIvdUFQcjdNWkwzeUROSFFndWRFalFid0E2Qnc4TDErSk1aOURCK0RV?=
 =?utf-8?B?b0RMbDJvemNyZG02dU5vTEx4d2hiYWs2SEtDdFBCMk9GdUhYKzJhY0JCOXRX?=
 =?utf-8?B?TXFvY3JvcG5JMmRKcmVFeW9RRlhwUmowRFU2YnFZS1NLamxjUDFFRmhpTUEy?=
 =?utf-8?B?VkdsR1RxYjB4VnQwV1ZrOHFXalU1STFXRGhLcmM0WWlIRTFWQnFGTUFMWUVW?=
 =?utf-8?B?N0FCNm9WQmlLSUxCckRTQTdVazFsTWhTdjluU0p4UHduMkNqbUFsSzlJbnZD?=
 =?utf-8?B?U1lsZzZBK0owb0ZsLyt3YTAvVmhodFVTL2tDMEdHTFV4UnYyKzhFcmFYUi91?=
 =?utf-8?B?aGVUek1JNmJXWHI4M0k4aHJBa1VoR0xtMldHUE9OWjZBdWJkS0d3ZHBPUXJG?=
 =?utf-8?B?ZER6ZmRRd0hiZG1maVg5TlJ2TklYQ2NjTDVmSENBVStNaTd0V3dWRU9kMmFu?=
 =?utf-8?B?alFucmNoSDg5MGRZeGFEaHgrS3AxaDk0OXZ5SXdMK1VyQWhQWHU5MmNyZk8x?=
 =?utf-8?B?c3FTZ21KSlFqVnIva3VwUTZTajR6RzRpMVhyZEJLZE5wK2VPRkpvb3NPdGVa?=
 =?utf-8?Q?pzF6U7QRyE5jFuEOvMAySTPIxd2?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?bzZYMGFrVzYwWjFaZGFNdEFaYUlyR2p3MWNTOTRTYi9pUVdJVTIvcUlRVUw5?=
 =?utf-8?B?ak9kaWdiUnVFdjErSmhZQjZkY3Q2bGp3M0EyRjhER1dxM1NMU2J3WnBIQlNF?=
 =?utf-8?B?VFRtcENMUjhzOW95eURiT0g5eThneTlVT3VNRjF6dWkrM0tJYTlsL0U3NktJ?=
 =?utf-8?B?WlBkMmRrb1pOcW1DWW9iRXNNVTlURW1GTERocUltSWdzVW5VSy9CZ1VkM0NL?=
 =?utf-8?B?eGRMcVpWaUN3ZlNyT3pNSnFlQnJnSnlIWk1yWDNtNXRXNGFHSWxCMWFnYnhM?=
 =?utf-8?B?S3hyTVhjK2FHNVhGMk9NSFV5ZnNBSHo4eGwwK2J5SWRXcHpFNnpDMnQrSFY3?=
 =?utf-8?B?Nmt3L2Q4RFpOemRITllnbjFVUVhvdjBWdFJEQjh0cE53Tm9zVVRHdVh5a2xn?=
 =?utf-8?B?dUVNWmFNNWVCZS9pUTVRZm9HcDdOY2lrTzlVb0RhZm5HWW8wK3Iva3JpbXNJ?=
 =?utf-8?B?SjJtZGY3UlhVcjQzdmZpb3RPaTJaaTFQVkZvWXpFRjhOTXhQYWYyWDVENjM1?=
 =?utf-8?B?KzMzRmFZS0ROc2l2NGdtUitMK051eVJXRTRaUFd1MGY4SnhlNXdyMUFSOWMx?=
 =?utf-8?B?ZUw1L2xEU1lVQWMyYlNNRk04bFpwbGM4NHNwUTJsUHRsb0VpbE5zZXpSaUFv?=
 =?utf-8?B?cGZHNmQ2dUZZL0xKSTdXS3JYMHpNYzB2S21nM0ZKdXZzQW9ITTJNc3liWFVr?=
 =?utf-8?B?SWdTU29VeTVhTjVwaEt3eG9iMjAyTjR1SWlVejFVU0JycDdBY3luZVU5amEy?=
 =?utf-8?B?cm1ScE10ckIvV000VFNONnJidnYzSzMwZU41Wm95UXVGNDQrS21pdmt2SG1T?=
 =?utf-8?B?ek9TdmsvK2t0SmRNRkR1Q1J6dzVaRy9TOG8xK0x5TXNHUEVFZjgzV2UrRy96?=
 =?utf-8?B?VnVjUkF5TFdSZ0EwdkpxNVJXQ2Zsa1hycEJVUUVaajZReDhKN0lwbUx5RXNp?=
 =?utf-8?B?OWxMNkVJSFBCRTFXQnFlQjNQOE1vUDFRa2pFSjBkR0l5SHpCNlozOGJSclpQ?=
 =?utf-8?B?QnQyZGpGZytiUFg2cVNNQTlTZW1oRnJnTUkyNENNdjRxWFdFLzZVNWVnbWFx?=
 =?utf-8?B?MzQ5MVBmVWF1T29vTHZZSHZSTFNFNDlnWWY3QkVGTVZMWEpNa1lqazVyNHdm?=
 =?utf-8?B?QVBVR2F4R2hQOHZwdmFyOFZ1ZEhUU0RSbkkvK1Y3ZHFMZEF4MHNydFlWT3dj?=
 =?utf-8?B?OHoxbUMwN2NNbVFqbVhKelNMbUNURTZHQm5WdDRyVUVoZ3cwcHUxQjVHN0dr?=
 =?utf-8?B?Z1VNV2F0MXZBVUNBTEFuWjU3bXp0cTFGL0pJelRmM1RpNVgrZmovT21xNTl1?=
 =?utf-8?B?eUtNSkNZZ011MGpsRUU0T3hrbmlwYlZ6UUEyTUVHMVBienZMaFNTQWJXdnp4?=
 =?utf-8?B?Z2VVQjZhTWVRWVRlbHdIODNJcHhsSWQ2WU5rSkxyaVVIZEkrV0lWTUYwLzR0?=
 =?utf-8?B?TllVQnVQN0ZnY0NmMlAxbGRSejcxbWxMZVJrNkVDMUxVMXlwVWFRc2JQTDhO?=
 =?utf-8?B?KzRtWm5yTU1NakRoSDh2OXZldjY5Ky9JQmxTZmpaNEkxSEZJczhnSENZbFhi?=
 =?utf-8?B?UWpzRzk3cy8rRVVDZkRydEZwYnlZaEpjbHRISi8yN2tlbGJIOWUwY3dZUHBU?=
 =?utf-8?B?TmRuc3dzY2hxSzJKUnlWNUNSdGZZOUlpVC9jbWIvNkpYN2xjNFUvM0tIeXhK?=
 =?utf-8?B?MWFEcEtMUTdteEZ3NkplelE2OW1ZblBFMEVSNGkzRTArK0l4TG82SFFHZnE1?=
 =?utf-8?B?TTIwakhENytGd0VqYlR0OXRSV3k3YUUyZSs2eVVBQU5ldWpCSllpNmw3Ukxm?=
 =?utf-8?Q?RcM/9bPHYyTlcabYcrKcyLaxNGex9SKkJLzjo=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <745660E602701B4D8E9212C74A1CA819@jpnprd01.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TYCPR01MB11206.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-CrossTenant-Network-Message-Id: 6fd88426-9e61-4812-9eea-08df659cc7b0
X-MS-Exchange-CrossTenant-originalarrivaltime: 29 Dec 2026 11:13:34.9213 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYWPR01MB8744
X-Mailman-Approved-At: Tue, 29 Dec 2026 15:17:57 +0000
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
X-Spam-Status: No, score=-12.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

YW1kZ3B1X3ZjZV9zdXNwZW5kKCkgcmV0dXJucyAtRUlOVkFMIHdoZW4gYSBWQ0Ugc2Vzc2lvbiBo
YW5kbGUgaXMgb3BlbiwNCmFuZCB2Y2VfdipfMF9zdXNwZW5kKCkgY2FsbHMgaXQgYWZ0ZXIgdmNl
X3YqXzBfaHdfZmluaSgpIGhhcyBhbHJlYWR5DQpzdG9wcGVkIHRoZSBWQ0UgaGFyZHdhcmUuDQoN
ClNpbmNlIGNvbW1pdCAxNzMzNjBmZTQ5YzIgKCJkcm0vYW1kOiBQYXNzIElQIHN1c3BlbmQgZXJy
b3JzIHVwIHRvDQpjYWxsZXJzIiksIGFtZGdwdV9kZXZpY2VfaXBfc3VzcGVuZF9waGFzZTIoKSBz
dG9wcyBhbmQgdW53aW5kcyBvbiB0aGF0DQplcnJvciBpbnN0ZWFkIG9mIGlnbm9yaW5nIGl0LiBU
aGlzIGJyZWFrcyBib3RoIEdQVSByZXNldCBhbmQgc3lzdGVtDQpzdXNwZW5kIHdoZW4gYSBWQ0Ug
c2Vzc2lvbiBpcyBvcGVuLg0KDQpEdXJpbmcgYSBHUFUgcmVzZXQgb24gVmVnYSAxMCwgcGhhc2Ug
MiB0cmllcyB0byBzdXNwZW5kIHZjZV92NF8wIGZpcnN0DQphbmQgc3RvcHMgYmVmb3JlIHN1c3Bl
bmRpbmcgUFNQLCBTTVUsIEdGWCBhbmQgU0RNQSwgc28gdGhlaXIgc3RhdHVzLmh3DQpmbGFncyBz
dGF5IHNldC4gVGhlIEFTSUMgcmVzZXQgc3RpbGwgcnVucy4gT24gcmVzdW1lLCB0aGUgZHJpdmVy
IHNraXBzDQpQU1AgYmVjYXVzZSBzdGF0dXMuaHcgaXMgc3RpbGwgc2V0LCBhbmQgU01VIGZpcm13
YXJlIGxvYWRpbmcgZmFpbHMgd2l0aA0KLUVJTlZBTC4gQWZ0ZXIgdGhhdCwgdGhlIEdQVSBpcyB1
bnVzYWJsZS4NCg0KRHVyaW5nIFMzIHN5c3RlbSBzdXNwZW5kLCByZXR1cm5pbmcgYW4gZXJyb3Ig
ZnJvbSB2Y2VfdipfMF9zdXNwZW5kKCkNCmxlYXZlcyBzdGF0dXMuaHcgc2V0IG9uIFZDRS4gVGhl
IHVud2luZCBwYXRoIHRoZW4gc2tpcHMgcmVzdW1pbmcgVkNFLA0KZXZlbiB0aG91Z2ggaXRzIGhh
cmR3YXJlIGlzIGFscmVhZHkgc3RvcHBlZC4gT25jZSB1c2Vyc3BhY2UgcmVzdW1lcywNCnRoZSBu
ZXh0IGVuY29kZSBzdWJtaXNzaW9uIGhpdHMgYSB2Y2UwIHJpbmcgdGltZW91dCBhZnRlciBhYm91
dCAyDQpzZWNvbmRzIGFuZCB0cmlnZ2VycyBhIGZ1bGwgR1BVIHJlc2V0Lg0KDQpSdW5uaW5nIFZD
RSBlbmNvZGluZyBzZXNzaW9ucyBjYW5ub3QgYmUgcHJlc2VydmVkIGFjcm9zcyBzdXNwZW5kIG9y
IGENCkdQVSByZXNldC4gQ2xlYXIgaGFuZGxlc1tdLCBmaWxwW10gYW5kIGltZ19zaXplW10gaW4N
CmFtZGdwdV92Y2Vfc3VzcGVuZCgpIHRvIGNhbmNlbCBhY3RpdmUgc2Vzc2lvbnMgYW5kIHJldHVy
biAwLg0KDQpUZXN0ZWQgb24gYSBSYWRlb24gUlggVmVnYSA1NiAoVkNFIDQuMCkgcnVubmluZyBh
bWQtc3RhZ2luZy1kcm0tbmV4dA0Kd2l0aCBhY3RpdmUgaDI2NF92YWFwaSBmZm1wZWcgZW5jb2Rp
bmcuIEFsbCAxOCBjb25zZWN1dGl2ZSBmdWxsIEdQVQ0KcmVzZXRzIHRyaWdnZXJlZCB2aWEgYW1k
Z3B1X2dwdV9yZWNvdmVyIHN1Y2NlZWRlZCwgYW5kIG5ldyBoMjY0X3ZhYXBpDQplbmNvZGVzIHdv
cmtlZCBhZnRlcndhcmRzLiBEZWVwIFMzIHN1c3BlbmQgYW5kIHJlc3VtZSB3aGlsZSBlbmNvZGlu
Zw0KYWxzbyBjb21wbGV0ZWQgd2l0aG91dCB2Y2UwIHJpbmcgdGltZW91dHMgb3IgR1BVIHJlc2V0
czsgYWZ0ZXIgcmVzdW1lLA0KdGhlIG5leHQgc3VibWlzc2lvbiBmcm9tIHRoZSBvbGQgc2Vzc2lv
biBmYWlsZWQgd2l0aCAtRU5PRU5ULCBhbmQgYSBuZXcNCmgyNjRfdmFhcGkgZW5jb2RlIHN1Y2Nl
ZWRlZC4NCg0KRml4ZXM6IDE3MzM2MGZlNDljMiAoImRybS9hbWQ6IFBhc3MgSVAgc3VzcGVuZCBl
cnJvcnMgdXAgdG8gY2FsbGVycyIpDQpDbG9zZXM6IGh0dHBzOi8vZ2l0bGFiLmZyZWVkZXNrdG9w
Lm9yZy9kcm0vYW1kLy0vaXNzdWVzLzU4MTANClN1Z2dlc3RlZC1ieTogVGltdXIgS3Jpc3TDs2Yg
PHRpbXVyLmtyaXN0b2ZAZ21haWwuY29tPg0KQ2M6IHN0YWJsZUB2Z2VyLmtlcm5lbC5vcmcgIyA2
LjE5Kw0KU2lnbmVkLW9mZi1ieTogSmlhanVuIExpIDxmdXdha2kubWVAb3V0bG9vay5jb20+DQot
LS0NCkNoYW5nZXMgaW4gdjI6DQpJbnN0ZWFkIG9mIG9ubHkgYnlwYXNzaW5nIHRoZSBjaGVjayBk
dXJpbmcgcmVzZXQsIGFtZGdwdV92Y2Vfc3VzcGVuZCgpDQpub3cgY2xlYXJzIGhhbmRsZXNbXSwg
ZmlscFtdIGFuZCBpbWdfc2l6ZVtdIGFuZCByZXR1cm5zIDAgZm9yIGJvdGgNCnN5c3RlbSBzdXNw
ZW5kIGFuZCBHUFUgcmVzZXQsIGJhc2VkIG9uIGZlZWRiYWNrIGZyb20gVGltdXIgYW5kIFNhc2hp
a28uDQpJIGFsc28gYWRkZWQgQ2xvc2VzOiBmb3IgR2l0TGFiICM1ODEwICh3aGVyZSBjbGVhcmlu
ZyBoYW5kbGVzW10gYW5kDQpmaWxwW10gZHVyaW5nIHJlc2V0IHdhcyBhbHNvIHZlcmlmaWVkIG9u
IFBvbGFyaXMgMTAgLyBWQ0UgMy4wKSwgdXBkYXRlZA0KdGhlIGNvbW1pdCBtZXNzYWdlIHRvIGNv
dmVyIFMzIHN1c3BlbmQsIGFuZCByZS10ZXN0ZWQgb24gUlggVmVnYSA1Ng0Kd2l0aCAxOCByZXNl
dHMgYW5kIGRlZXAgUzMuDQoNCnYxOiBodHRwczovL2xvcmUua2VybmVsLm9yZy9hbWQtZ2Z4L1RZ
M1BSMDFNQjExMjExOUUxMDJFQTY0RTM2NEI0ODFEMThGRDI2QUBUWTNQUjAxTUIxMTIxMS5qcG5w
cmQwMS5wcm9kLm91dGxvb2suY29tLw0KDQpPbmx5IFZDRSA0LjAgd2FzIHRlc3RlZCBoZXJlLiBU
aGUgZmZtcGVnIHNlc3Npb25zIHRlcm1pbmF0ZWQgYWZ0ZXINCi1FQ0FOQ0VMRUQgKHJlc2V0KSBv
ciAtRU5PRU5UIChTMyByZXN1bWUpLCBzbyBJIGRpZCBub3QgdGVzdCBjbGllbnRzDQp0aGF0IGtl
ZXAgdGhlIHNhbWUgRFJNIGZkIG9wZW4gYWNyb3NzIG11bHRpcGxlIHJlc2V0cyBvciBzdXNwZW5k
cywgb3INCm11bHRpcGxlIGNvbmN1cnJlbnQgVkNFIHNlc3Npb25zLg0KDQogZHJpdmVycy9ncHUv
ZHJtL2FtZC9hbWRncHUvYW1kZ3B1X3ZjZS5jIHwgMTkgKysrKysrKysrKystLS0tLS0tLQ0KIDEg
ZmlsZSBjaGFuZ2VkLCAxMSBpbnNlcnRpb25zKCspLCA4IGRlbGV0aW9ucygtKQ0KDQpkaWZmIC0t
Z2l0IGEvZHJpdmVycy9ncHUvZHJtL2FtZC9hbWRncHUvYW1kZ3B1X3ZjZS5jIGIvZHJpdmVycy9n
cHUvZHJtL2FtZC9hbWRncHUvYW1kZ3B1X3ZjZS5jDQppbmRleCBlMmNkZDVhNDYuLmYyMTdjMDJk
YyAxMDA2NDQNCi0tLSBhL2RyaXZlcnMvZ3B1L2RybS9hbWQvYW1kZ3B1L2FtZGdwdV92Y2UuYw0K
KysrIGIvZHJpdmVycy9ncHUvZHJtL2FtZC9hbWRncHUvYW1kZ3B1X3ZjZS5jDQpAQCAtMzA4LDE1
ICszMDgsMTggQEAgaW50IGFtZGdwdV92Y2Vfc3VzcGVuZChzdHJ1Y3QgYW1kZ3B1X2RldmljZSAq
YWRldikNCiAJaWYgKGFkZXYtPnZjZS52Y3B1X2JvID09IE5VTEwpDQogCQlyZXR1cm4gMDsNCiAN
Ci0JZm9yIChpID0gMDsgaSA8IEFNREdQVV9NQVhfVkNFX0hBTkRMRVM7ICsraSkNCi0JCWlmIChh
dG9taWNfcmVhZCgmYWRldi0+dmNlLmhhbmRsZXNbaV0pKQ0KLQkJCWJyZWFrOw0KLQ0KLQlpZiAo
aSA9PSBBTURHUFVfTUFYX1ZDRV9IQU5ETEVTKQ0KLQkJcmV0dXJuIDA7DQorCS8qDQorCSAqIFJ1
bm5pbmcgVkNFIGVuY29kaW5nIHNlc3Npb25zIGNhbm5vdCBiZSBwcmVzZXJ2ZWQgYWNyb3NzIHN1
c3BlbmQgb3INCisJICogR1BVIHJlc2V0LCBzbyBjYW5jZWwgYWxsIHRyYWNrZWQgaGFuZGxlcyBp
bnN0ZWFkIG9mIGZhaWxpbmcgc3VzcGVuZA0KKwkgKiBhZnRlciB0aGUgVkNFIGhhcmR3YXJlIGhh
cyBhbHJlYWR5IGJlZW4gc3RvcHBlZC4NCisJICovDQorCWZvciAoaSA9IDA7IGkgPCBBTURHUFVf
TUFYX1ZDRV9IQU5ETEVTOyArK2kpIHsNCisJCWF0b21pY19zZXQoJmFkZXYtPnZjZS5oYW5kbGVz
W2ldLCAwKTsNCisJCWFkZXYtPnZjZS5maWxwW2ldID0gTlVMTDsNCisJCWFkZXYtPnZjZS5pbWdf
c2l6ZVtpXSA9IDA7DQorCX0NCiANCi0JLyogVE9ETzogc3VzcGVuZGluZyBydW5uaW5nIGVuY29k
aW5nIHNlc3Npb25zIGlzbid0IHN1cHBvcnRlZCAqLw0KLQlyZXR1cm4gLUVJTlZBTDsNCisJcmV0
dXJuIDA7DQogfQ0KIA0KIC8qKg0KDQpiYXNlLWNvbW1pdDogZTdiNjFlODQ4YWRiZmU3MGExOWE5
NTA1ODUyZDg1M2NkOWM4ZmZkZQ0KLS0gDQoyLjU2LjENCg==
