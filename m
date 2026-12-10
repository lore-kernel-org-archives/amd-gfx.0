Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21C05606A325
	for <amd-gfx@archiver.kernel.org>; Thu, 10 Dec 2026 16:46:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=oIXJpSlz
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A7BF710E036;
	Thu, 10 Dec 2026 16:46:15 +0000 (UTC)
Received: from CH5PR02CU005.outbound.protection.outlook.com
 (mail-northcentralusazon11012034.outbound.protection.outlook.com
 [40.107.200.34])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E858110E036
 for <amd-gfx@lists.freedesktop.org>; Thu, 10 Dec 2026 16:46:09 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jxi5TUwwiyKYXx2ECVYeklYJPNmvW+RJ5uBmjXiHr44+01oUoXPO3I+QpGAb6bkjz33TXEFzZj2cBpMtdAXZhyqWnot9WSf5KkDuy8zHv+eyfs2cTBuzKD2UajMiQEGekCoX2G7W+Ny9WOKPdJBOal717ZcVp0YBQiEqqEtLhqNmlQ8G6Zq32Az/VWyjJljtiIQga1yFLtjbAHHL2HMboE4jB7w/NNTEUWRDDuT8Hvf/nk5mEAqJSUei0o3JA1Nm9OKztkviLjg3Ngcppe3+/OsWzLMSNwayS1vFwOePD07qjabnhNZ8YOgJu97McU7Z7gvcl3NMfnBpqZrEFgthVA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=iKKg09I9XXwnOE7HnXDsqNqTLvl6gKB3ep6QdrgrAN4=;
 b=cwd8AgFY2gIcY4k/Wz/rqi+Et6QKudhJlnSirrxVdTVDKFtWDrfjCWYOWqbDKg2EWvprAn+B/hGvDfKh7NOAA4PBgoNsFJv2ECMfGdxbCZvcGQMf9G6pW57m2KS8fkdIsVRnaOX+WZevrUItuoqEffGyRm3SLc8V75ywN0zIpRw896hGThHBQEHNsykK4tw6HTKLlMvCsBmi9ccJ9MSU1ScIg2XW3svPrnOuyAHi6JqshQG+pNIarKP8NiGnw0/d7xbJ5BGH4bgdhPVpfJUrl1b9iMDkL/yjIxTTeCCtmfgBFw0btCciDTXGYRkoZaxizZQKBOrsxuW5LW+Ht8lIxw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=iKKg09I9XXwnOE7HnXDsqNqTLvl6gKB3ep6QdrgrAN4=;
 b=oIXJpSlzeTYNdkn8dQfc1fqV6hzOFhLcGxYZYs3SehNALUAszHtQwxjesUR6QrHryv+02b1ZHAITRWwR74g15fd3zTRqllLTvIvpNQHoJuWrU1DqvMJOlkJj816cqPuFul3L/b0625a6Lj6OjqftUTrTmAL5SE3mpJT4qLIX0e4=
Received: from MN0PR12MB5978.namprd12.prod.outlook.com (2603:10b6:208:37d::10)
 by CH0PR12MB8462.namprd12.prod.outlook.com (2603:10b6:610:190::20)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.11; Thu, 10 Dec
 2026 16:45:56 +0000
Received: from MN0PR12MB5978.namprd12.prod.outlook.com
 ([fe80::df7d:bdcf:b449:407b]) by MN0PR12MB5978.namprd12.prod.outlook.com
 ([fe80::df7d:bdcf:b449:407b%7]) with mapi id 15.21.0688.011; Thu, 10 Dec 2026
 16:45:54 +0000
From: "Dong, Ruijing" <Ruijing.Dong@amd.com>
To: "Koenig, Christian" <Christian.Koenig@amd.com>,
 "amd-gfx@lists.freedesktop.org" <amd-gfx@lists.freedesktop.org>
CC: "Deucher, Alexander" <Alexander.Deucher@amd.com>, "Liu, Leo"
 <Leo.Liu@amd.com>, "Zhang, Boyuan" <Boyuan.Zhang@amd.com>, "Wu, David"
 <David.Wu3@amd.com>, "Cheng, Benjamin" <Benjamin.Cheng@amd.com>, "Yao,
 Yinjie" <Yinjie.Yao@amd.com>
Subject: RE: [PATCH 5/9] drm/amdgpu: add ring ib_begin/ib_end callbacks
Thread-Topic: [PATCH 5/9] drm/amdgpu: add ring ib_begin/ib_end callbacks
Thread-Index: AQHdiCBXzMPQ4g/ohEeSl/VIbThriLdWEeuAgABoW9A=
Date: Thu, 10 Dec 2026 16:45:53 +0000
Message-ID: <MN0PR12MB5978A4FC78B4BE0CD765EFD195542@MN0PR12MB5978.namprd12.prod.outlook.com>
References: <20261209210007.564033-1-ruijing.dong@amd.com>
 <20261209210007.564033-6-ruijing.dong@amd.com>
 <5234dbeb-00b3-4001-8ee9-b0e19f744143@amd.com>
In-Reply-To: <5234dbeb-00b3-4001-8ee9-b0e19f744143@amd.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Enabled=True;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_SiteId=3dd8961f-e488-4e60-8e11-a82d994e183d;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_SetDate=2026-12-10T16:41:11.0000000Z;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Name=AMD General
 v26; MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_ContentBits=3;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Method=Standard
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MN0PR12MB5978:EE_|CH0PR12MB8462:EE_
x-ms-office365-filtering-correlation-id: de830974-76f6-4321-29bf-08df56dd0e80
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|1800799024|366016|23010399003|376014|11063799006|56012099006|4143699003|5023799004|6133799003|22082099003|18002099003|261026121527099003|10067099003|261021121427099003|261102123227099003|261022075727099003|261009223027099003|261021123027099003|38070700021;
x-microsoft-antispam-message-info: rWCYR/MmM1DQP7LjG9dVMBcDFi7QfgQvFUg2AZnxqxK6v8Rc1Ooh/1vW8Yws4n/hdcCvoHZi3lG/TAsckWE4tV/nVXQ4PaFYk2JIr/kftnU+LQpF1QehHlcsBS5uWdqqCbyRmm/yEriEwO/f/RM3N6+7cGPdZc8Qt/IxOgbVlVXsXqRrTiWrboZPgeWKJQLMUPyjV+Lp6bLQFyoZNh1hznkHNvJXkkqGkmHatIe+xGtzxwCzy9+EhrvfjrUTKyMoAGLcqL5bwlHif6JMywaSQGFGq9CGesjPVT4wjVCygyHkHWuwQnElFBrSqlKkA+XN0wwJ3hvGcPEybtYPLx6bXW1jRJoMxncA+8wq4nB8ubmJ74Djw76gMiVk1FPoWD2NgdrTgotFB6Dv9XCTHAQifr/kB4/ZnAzdsB0JA+PYTxGxi4FTuIg561WYz0Ci4DGcUei33bMDik4j+D3ckez/9MQ/NK/PlruYa4Yh8v4EpJ+KNvOnHpU0x/GahOzgqwLE27+OuYn0ZHhkbpv0/aQdTXUvNlb2pJQoMAI7V2QZgehYn3KZHdFVmF3tjjl/Q1j5W0KX1IrK6tUkaYV/DxK1ADQynBdr6EkrrwngZrvRZ9CXjmwznHePCicUJnSZc9AI6ZDi2VWebVqHk10RFgpk6LYZi2wTA3vAqDX2ghoUr68PHafs+DhQKSZqLXX/61Ls1DpiCqdX+DLvs1t/paplb+uLuhKzv/jiWGmTLG+LsD8=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MN0PR12MB5978.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(11063799006)(56012099006)(4143699003)(5023799004)(6133799003)(22082099003)(18002099003)(261026121527099003)(10067099003)(261021121427099003)(261102123227099003)(261022075727099003)(261009223027099003)(261021123027099003)(38070700021);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?N2dZZncxZ0JQMWsydnl3Mmp6ZG5sdUtNVURhcmhORy9kUmVSNDhhUWN0eDZi?=
 =?utf-8?B?U0Z4bzNvendTMHEwaFMrYi8zUjkxMGJmNVB6Q1I3OFcxWkxnSHpGVTFWcW8x?=
 =?utf-8?B?elk3ZHZGNkFXeStyYlhPTlRGb1Z1ZmVFbWVyYlhReEJkVDhablJhVEtXNytO?=
 =?utf-8?B?Q1c0K2xzdm1Yc3Q3U0c4OVFVYldkVmdZM3M2SnEwSkhxbXduS3ZMUU54UjhW?=
 =?utf-8?B?UUpmbVY2SGt5VHlMWmFpWXQxbHV5eXZmOTgrb3J3Q2tuNS9KTGU0Tzh2aGZ1?=
 =?utf-8?B?VFprZk5GZ0NCcU9WQUFsOFpUMno1U1ZhNWdJN2RuYWNrRWRqTkpRKzlXZWhh?=
 =?utf-8?B?UGVaSEZBSkdVSnZuZ01CN05YMVVtVDRzOUlMVGZkZ0pDOTlJNUVibG1qbUNZ?=
 =?utf-8?B?L0QxckU5amRTQ0o2bXgrQUVrTkpxaWI0cjNUZFVEQ1A4U3VjSThZVE5yVFFU?=
 =?utf-8?B?YXRVZHBSQ1BINndWRTBkNTJQNVZZKzhDcjU2TkxMY1ZIUGFZcG1PZVBkc1N1?=
 =?utf-8?B?bjhtZllMS1hQMGZaSFVFUTd3eE1yVVF6dmJXdW5Ua25tNmRHNDRPT2hidnRh?=
 =?utf-8?B?VTFKamFhZjVRMjdTMXZ3czh5U0dhejE4RVJ0Y2gyKzNMdDRTV0xDdlNoUmZJ?=
 =?utf-8?B?bWYzVHNVdVRhL3ZHWTd6T0FuUERGL0t1TCtJQVZQL09EVUZTZ1pYRHpBbW92?=
 =?utf-8?B?cURtTExFWFpyMkdUSWptOC83dk5NUnVmMVhRcC8rVnpyY2hON0llK0cyOVV1?=
 =?utf-8?B?RWRuWGJhNmtmMnFPR3hmMnVwU0RjVkplOWx3ZFVBUEk1dGozeGs5UFp1dTVy?=
 =?utf-8?B?YythM3ptSkJka0dUMWwwOFFhbmlXNFQwMVBQWE5QUjZ3SWcvVmdSVm5wc3kz?=
 =?utf-8?B?d20zV0U3UlFFTFVsVHI2R0lnM1FSZzRXUjYxcVpBMEZCcDIwZHdhVGhiWDFu?=
 =?utf-8?B?ei9iZTRRYW51RmtIMUt6c1kySFM4SXM3RkZyOEt3aHptdmJRcTZIQS9mblpF?=
 =?utf-8?B?b2JSV2VHVkoxUVZ3dDN1d0JoQ0ovdldGeVQ2WWZrMnpjY3dxeG1LemxySmFB?=
 =?utf-8?B?Qk00SStxNUNpV0lRdnhTd2FpNzJBVjJzZFQwQy9NVEN0ODB6QjkvNkhBcjll?=
 =?utf-8?B?SUhMUTE3UFZlRDZ6OVZ6Z0hYdWpjR01WMU1jekVFRUhvY1NYQzBsQmFnRnNv?=
 =?utf-8?B?QW1OYzVXMno2RHhXL2VGL0VmTURVeVJtVWluUll0SFFhV0FROGVDYmdOaVI3?=
 =?utf-8?B?T3ZhSCtUazlIUW1YZ0ZKLzdaWlNwVk9kenkxWUxTbTRPdGtpZTU2L2NKd3ZR?=
 =?utf-8?B?R0ZRTnRlQzVNaG1BZFB6WEhXVVJ3OTNjYXlxUE5lNUFmOXk0NnRHU0NKV1lr?=
 =?utf-8?B?dmE1ZEUvN0pvM3FHalBJRmpLK0JCYlVWSUFkSkM2S2doc2ZiTUdVRlNxcVFz?=
 =?utf-8?B?VTVDQ2gxZWVPbElUZzdmOFNVMVBEcVdoSnNpMHlZSGRaMlJXNFVpWVdLWmt5?=
 =?utf-8?B?ODdFSXVPY3U5T1lGMmZXbHl3WElKaVg3b1lSMXFsamFuNkZ6dHZ4V2lPVXpa?=
 =?utf-8?B?VHpZWnc4b2Z1T2hYd244U29zdU1lb20rLy9oREdpOGFXYlNqdzU5OXFJRXF0?=
 =?utf-8?B?OXVJVXZ6Q2oxemFlTlNSb2x0MStwN1pzeWNrNGVzNW5uQ29td0d4Nnphc05G?=
 =?utf-8?B?YWRtdnA2TEVhMFRoYlFjSW8vTXBJR1ZhSzRRbTlhZUlwWFFDTURreU1MVjQw?=
 =?utf-8?B?SzdJUWR4bjRZSGR4WXo2eTBuclMrckVkR3pyLzdoVkFyNnhJbG54QmhjbTJx?=
 =?utf-8?B?NkNTZlZnY3VyVTV1YmtsV3hmd0Jqb1g2VmlBM094OUE5cVlYaGd2Zk9jaUtE?=
 =?utf-8?B?SmFLa2NkRDZ4dkV0KzE5RDFNc243WTUyYTVaQ3NDZjJUNk5WOVNZRE1Dc2tF?=
 =?utf-8?B?dmRtTXVaNDluMUlqeTFwSnA2S1ZMckRmQnRUdnl5SlIzaE1JQnpPL3VldnVs?=
 =?utf-8?B?K1JkblI1TmkwSVR0Y1ZkUldTWFQ3VW9PK3Z3QkVXa3FYRUNsZ0liVlRTaERJ?=
 =?utf-8?B?VUdBazRIeDdrR0ZNZ2tUWEE1RW1XdlQ1Q2dzSC8wTjF3RXpvOTdzc2U1Mk5z?=
 =?utf-8?B?OUNCT3QwUzUyd1FVY09mUkgvODM0Tzk3b1RNazRDazZyYmVaR2FUa3JieTlq?=
 =?utf-8?B?dUtObVdYSDU3VWZDa05NZEtUWU1Rc1ZwaXNObFNObVR1bXBLbmlrR25iZVFr?=
 =?utf-8?B?STFUVUVsMEJ5S2ZsWHlDbUlJTjkzTU9WQW11bVJ6YWM3QUY0Nit3dWUzRlhp?=
 =?utf-8?Q?bjEHrmsWyxPDCCmdKp?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MN0PR12MB5978.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: de830974-76f6-4321-29bf-08df56dd0e80
X-MS-Exchange-CrossTenant-originalarrivaltime: 10 Dec 2026 16:45:54.0374 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: cf7TAwSEZLtV/pbU0T+CbTDYs5vDDmKc6r+xMld3xmoRnkVjlNEXoifOwf2EaMZo
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH0PR12MB8462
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

QU1EIEdlbmVyYWwNCg0KVGhhbmtzIENocmlzdGlhbiwgcmlnaHQsIHRoYXQgaGFzIHNvbWUgb3Zl
cmxhcHMsIGhvd2V2ZXIgaXQgd2lsbCB0b3VjaCBvdGhlciBjb21wb25lbnRzIGZvciBleGFtcGxl
LCBnZng5IGFuZCBldGMuDQpJIHdvdWxkIHdhbnQgdG8ga2VlcCB0aGUgY2FsbGJhY2tzIGFzIHRo
ZXkgYXJlIG5vdy4gQW5kIHdlIGNhbiBkbyBjbGVhbiB1cCBhcyBhIHNlcGFyYXRlIGNoYW5nZSBs
YXRlci4NCg0KVGhhbmtzLA0KUnVpamluZw0KDQotLS0tLU9yaWdpbmFsIE1lc3NhZ2UtLS0tLQ0K
RnJvbTogS29lbmlnLCBDaHJpc3RpYW4gPENocmlzdGlhbi5Lb2VuaWdAYW1kLmNvbT4NClNlbnQ6
IFRodXJzZGF5LCBEZWNlbWJlciAxMCwgMjAyNiA1OjI4IEFNDQpUbzogRG9uZywgUnVpamluZyA8
UnVpamluZy5Eb25nQGFtZC5jb20+OyBhbWQtZ2Z4QGxpc3RzLmZyZWVkZXNrdG9wLm9yZw0KQ2M6
IERldWNoZXIsIEFsZXhhbmRlciA8QWxleGFuZGVyLkRldWNoZXJAYW1kLmNvbT47IExpdSwgTGVv
IDxMZW8uTGl1QGFtZC5jb20+OyBaaGFuZywgQm95dWFuIDxCb3l1YW4uWmhhbmdAYW1kLmNvbT47
IFd1LCBEYXZpZCA8RGF2aWQuV3UzQGFtZC5jb20+OyBDaGVuZywgQmVuamFtaW4gPEJlbmphbWlu
LkNoZW5nQGFtZC5jb20+OyBZYW8sIFlpbmppZSA8WWluamllLllhb0BhbWQuY29tPg0KU3ViamVj
dDogUmU6IFtQQVRDSCA1LzldIGRybS9hbWRncHU6IGFkZCByaW5nIGliX2JlZ2luL2liX2VuZCBj
YWxsYmFja3MNCg0KT24gMTIvOS8yNiAyMjowMCwgUnVpamluZyBEb25nIHdyb3RlOg0KPiBBZGQg
b3B0aW9uYWwgaWJfYmVnaW4oKS9pYl9lbmQoKSByaW5nIGNhbGxiYWNrcywgaW52b2tlZCBmcm9t
DQo+IGFtZGdwdV9yaW5nX2liX2JlZ2luKCkvYW1kZ3B1X3JpbmdfaWJfZW5kKCksIHNvIGEgcmlu
ZyBjYW4gZW1pdA0KPiBlbmdpbmUtc3BlY2lmaWMgcGFja2V0cyBhcm91bmQgYSBzdWJtaXNzaW9u
J3MgSUIgc2VxdWVuY2UuIGliX2JlZ2luKCkNCj4gYWxzbyB0YWtlcyB0aGUgam9iJ3Mgdm1pZCBm
b3IgcGVyLWpvYiBzdGF0ZS4NCj4NCj4gTm8gcmluZyBpbXBsZW1lbnRzIHRoZXNlIHlldDsgTlZF
IHdpcmVzIHRoZW0gdXAgaW4gYSBsYXRlciBjaGFuZ2UuDQo+DQo+IEFja2VkLWJ5OiBDaHJpc3Rp
YW4gS8O2bmlnIDxjaHJpc3RpYW4ua29lbmlnQGFtZC5jb20+DQo+IFNpZ25lZC1vZmYtYnk6IFJ1
aWppbmcgRG9uZyA8cnVpamluZy5kb25nQGFtZC5jb20+DQoNCldoZW4geW91IGhhdmUgc29tZSB0
aW1lIHBsZWFzZSBkb3VibGUgY2hlY2sgaWYgdGhhdCBjYW4ndCBiZSBjbGVhbmVkIHVwIGEgYml0
IGFuZCBmb3IgZXhhbXBsZSB0aGUgYW1kZ3B1X3N3X3JpbmdfaWJfYmVnaW4oKSBhbmQvb3IgaW5z
ZXJ0X3N0YXJ0KCkvaW5zZXJ0X2VuZCgpIGNhbGxiYWNrcyBjb25zb2xpZGF0ZWQgaW50byB0aGlz
IG5ldyBjYWxsYmFjay4NCg0KUmVnYXJkcywNCkNocmlzdGlhbi4NCg0KPiAtLS0NCj4gIGRyaXZl
cnMvZ3B1L2RybS9hbWQvYW1kZ3B1L2FtZGdwdV9pYi5jICAgfCAyICstDQo+ICBkcml2ZXJzL2dw
dS9kcm0vYW1kL2FtZGdwdS9hbWRncHVfcmluZy5jIHwgOCArKysrKysrLQ0KPiBkcml2ZXJzL2dw
dS9kcm0vYW1kL2FtZGdwdS9hbWRncHVfcmluZy5oIHwgNSArKysrLQ0KPiAgZHJpdmVycy9ncHUv
ZHJtL2FtZC9hbWRncHUvYW1kZ3B1X3ZtLmMgICB8IDIgKy0NCj4gIDQgZmlsZXMgY2hhbmdlZCwg
MTMgaW5zZXJ0aW9ucygrKSwgNCBkZWxldGlvbnMoLSkNCj4NCj4gZGlmZiAtLWdpdCBhL2RyaXZl
cnMvZ3B1L2RybS9hbWQvYW1kZ3B1L2FtZGdwdV9pYi5jDQo+IGIvZHJpdmVycy9ncHUvZHJtL2Ft
ZC9hbWRncHUvYW1kZ3B1X2liLmMNCj4gaW5kZXggYWUwMjhlZWFjYWVkLi41ZGY4OWNiZTdlMjEg
MTAwNjQ0DQo+IC0tLSBhL2RyaXZlcnMvZ3B1L2RybS9hbWQvYW1kZ3B1L2FtZGdwdV9pYi5jDQo+
ICsrKyBiL2RyaXZlcnMvZ3B1L2RybS9hbWQvYW1kZ3B1L2FtZGdwdV9pYi5jDQo+IEBAIC0yMDQs
NyArMjA0LDcgQEAgaW50IGFtZGdwdV9pYl9zY2hlZHVsZShzdHJ1Y3QgYW1kZ3B1X3JpbmcgKnJp
bmcsDQo+IHN0cnVjdCBhbWRncHVfam9iICpqb2IsDQo+DQo+ICAgICAgIC8qIElCIHNlcXVlbmNl
ICovDQo+ICAgICAgIGFmLT5pYl93cHRyID0gcmluZy0+d3B0cjsNCj4gLSAgICAgYW1kZ3B1X3Jp
bmdfaWJfYmVnaW4ocmluZyk7DQo+ICsgICAgIGFtZGdwdV9yaW5nX2liX2JlZ2luKHJpbmcsIHZt
aWQpOw0KPg0KPiAgICAgICBpZiAocmluZy0+ZnVuY3MtPmluc2VydF9zdGFydCkNCj4gICAgICAg
ICAgICAgICByaW5nLT5mdW5jcy0+aW5zZXJ0X3N0YXJ0KHJpbmcpOw0KPiBkaWZmIC0tZ2l0IGEv
ZHJpdmVycy9ncHUvZHJtL2FtZC9hbWRncHUvYW1kZ3B1X3JpbmcuYw0KPiBiL2RyaXZlcnMvZ3B1
L2RybS9hbWQvYW1kZ3B1L2FtZGdwdV9yaW5nLmMNCj4gaW5kZXggNDExYzc0ODAyZDIwLi5iYTA5
Yzg3NjBiZjggMTAwNjQ0DQo+IC0tLSBhL2RyaXZlcnMvZ3B1L2RybS9hbWQvYW1kZ3B1L2FtZGdw
dV9yaW5nLmMNCj4gKysrIGIvZHJpdmVycy9ncHUvZHJtL2FtZC9hbWRncHUvYW1kZ3B1X3Jpbmcu
Yw0KPiBAQCAtODYxLDE0ICs4NjEsMjAgQEAgaW50IGFtZGdwdV9yaW5nX2luaXRfbXFkKHN0cnVj
dCBhbWRncHVfcmluZyAqcmluZykNCj4gICAgICAgcmV0dXJuIG1xZF9tZ3ItPmluaXRfbXFkKGFk
ZXYsIHJpbmctPm1xZF9wdHIsICZwcm9wKTsgIH0NCj4NCj4gLXZvaWQgYW1kZ3B1X3JpbmdfaWJf
YmVnaW4oc3RydWN0IGFtZGdwdV9yaW5nICpyaW5nKQ0KPiArdm9pZCBhbWRncHVfcmluZ19pYl9i
ZWdpbihzdHJ1Y3QgYW1kZ3B1X3JpbmcgKnJpbmcsIHVuc2lnbmVkIGludA0KPiArdm1pZCkNCj4g
IHsNCj4gKyAgICAgaWYgKHJpbmctPmZ1bmNzLT5pYl9iZWdpbikNCj4gKyAgICAgICAgICAgICBy
aW5nLT5mdW5jcy0+aWJfYmVnaW4ocmluZywgdm1pZCk7DQo+ICsNCj4gICAgICAgaWYgKHJpbmct
PmlzX3N3X3JpbmcpDQo+ICAgICAgICAgICAgICAgYW1kZ3B1X3N3X3JpbmdfaWJfYmVnaW4ocmlu
Zyk7DQo+ICB9DQo+DQo+ICB2b2lkIGFtZGdwdV9yaW5nX2liX2VuZChzdHJ1Y3QgYW1kZ3B1X3Jp
bmcgKnJpbmcpICB7DQo+ICsgICAgIGlmIChyaW5nLT5mdW5jcy0+aWJfZW5kKQ0KPiArICAgICAg
ICAgICAgIHJpbmctPmZ1bmNzLT5pYl9lbmQocmluZyk7DQo+ICsNCj4gICAgICAgaWYgKHJpbmct
PmlzX3N3X3JpbmcpDQo+ICAgICAgICAgICAgICAgYW1kZ3B1X3N3X3JpbmdfaWJfZW5kKHJpbmcp
Ow0KPiAgfQ0KPiBkaWZmIC0tZ2l0IGEvZHJpdmVycy9ncHUvZHJtL2FtZC9hbWRncHUvYW1kZ3B1
X3JpbmcuaA0KPiBiL2RyaXZlcnMvZ3B1L2RybS9hbWQvYW1kZ3B1L2FtZGdwdV9yaW5nLmgNCj4g
aW5kZXggNzhmZGRhZTU0ZjFkLi42MDc3OWI5Y2MxMmQgMTAwNjQ0DQo+IC0tLSBhL2RyaXZlcnMv
Z3B1L2RybS9hbWQvYW1kZ3B1L2FtZGdwdV9yaW5nLmgNCj4gKysrIGIvZHJpdmVycy9ncHUvZHJt
L2FtZC9hbWRncHUvYW1kZ3B1X3JpbmcuaA0KPiBAQCAtMjY5LDYgKzI2OSw5IEBAIHN0cnVjdCBh
bWRncHVfcmluZ19mdW5jcyB7DQo+ICAgICAgIGludCAoKnRlc3RfaWIpKHN0cnVjdCBhbWRncHVf
cmluZyAqcmluZywgbG9uZyB0aW1lb3V0KTsNCj4gICAgICAgLyogaW5zZXJ0IE5PUCBwYWNrZXRz
ICovDQo+ICAgICAgIHZvaWQgKCppbnNlcnRfbm9wKShzdHJ1Y3QgYW1kZ3B1X3JpbmcgKnJpbmcs
IHVpbnQzMl90IGNvdW50KTsNCj4gKyAgICAgdm9pZCAoKmliX2JlZ2luKShzdHJ1Y3QgYW1kZ3B1
X3JpbmcgKnJpbmcsDQo+ICsgICAgICAgICAgICAgICAgICAgICAgdW5zaWduZWQgaW50IHZtaWQp
Ow0KPiArICAgICB2b2lkICgqaWJfZW5kKShzdHJ1Y3QgYW1kZ3B1X3JpbmcgKnJpbmcpOw0KPiAg
ICAgICB2b2lkICgqaW5zZXJ0X3N0YXJ0KShzdHJ1Y3QgYW1kZ3B1X3JpbmcgKnJpbmcpOw0KPiAg
ICAgICB2b2lkICgqaW5zZXJ0X2VuZCkoc3RydWN0IGFtZGdwdV9yaW5nICpyaW5nKTsNCj4gICAg
ICAgLyogcGFkIHRoZSBpbmRpcmVjdCBidWZmZXIgdG8gdGhlIG5lY2Vzc2FyeSBudW1iZXIgb2Yg
ZHcgKi8gQEANCj4gLTQ2Myw3ICs0NjYsNyBAQCBzdHJ1Y3QgYW1kZ3B1X3Jpbmcgew0KPg0KPiAg
dW5zaWduZWQgaW50IGFtZGdwdV9yaW5nX21heF9pYnMoZW51bSBhbWRncHVfcmluZ190eXBlIHR5
cGUpOyAgaW50DQo+IGFtZGdwdV9yaW5nX2FsbG9jKHN0cnVjdCBhbWRncHVfcmluZyAqcmluZywg
dW5zaWduZWQgbmR3KTsgLXZvaWQNCj4gYW1kZ3B1X3JpbmdfaWJfYmVnaW4oc3RydWN0IGFtZGdw
dV9yaW5nICpyaW5nKTsNCj4gK3ZvaWQgYW1kZ3B1X3JpbmdfaWJfYmVnaW4oc3RydWN0IGFtZGdw
dV9yaW5nICpyaW5nLCB1bnNpZ25lZCBpbnQNCj4gK3ZtaWQpOw0KPiAgdm9pZCBhbWRncHVfcmlu
Z19pYl9lbmQoc3RydWN0IGFtZGdwdV9yaW5nICpyaW5nKTsgIHZvaWQNCj4gYW1kZ3B1X3Jpbmdf
aWJfb25fZW1pdF9jbnRsKHN0cnVjdCBhbWRncHVfcmluZyAqcmluZyk7ICB2b2lkDQo+IGFtZGdw
dV9yaW5nX2liX29uX2VtaXRfY2Uoc3RydWN0IGFtZGdwdV9yaW5nICpyaW5nKTsgZGlmZiAtLWdp
dA0KPiBhL2RyaXZlcnMvZ3B1L2RybS9hbWQvYW1kZ3B1L2FtZGdwdV92bS5jDQo+IGIvZHJpdmVy
cy9ncHUvZHJtL2FtZC9hbWRncHUvYW1kZ3B1X3ZtLmMNCj4gaW5kZXggNTkyYTAxODU5OGJhLi4w
NGIzOWNkZjhkOWMgMTAwNjQ0DQo+IC0tLSBhL2RyaXZlcnMvZ3B1L2RybS9hbWQvYW1kZ3B1L2Ft
ZGdwdV92bS5jDQo+ICsrKyBiL2RyaXZlcnMvZ3B1L2RybS9hbWQvYW1kZ3B1L2FtZGdwdV92bS5j
DQo+IEBAIC04NjgsNyArODY4LDcgQEAgdm9pZCBhbWRncHVfdm1fZmx1c2goc3RydWN0IGFtZGdw
dV9yaW5nICpyaW5nLCBzdHJ1Y3QgYW1kZ3B1X2pvYiAqam9iLA0KPiAgICAgICBpZiAoIWVtaXRf
ZmVuY2UpDQo+ICAgICAgICAgICAgICAgcmV0dXJuOw0KPg0KPiAtICAgICBhbWRncHVfcmluZ19p
Yl9iZWdpbihyaW5nKTsNCj4gKyAgICAgYW1kZ3B1X3JpbmdfaWJfYmVnaW4ocmluZywgam9iLT52
bWlkKTsNCj4NCj4gICAgICAgLyogVGhlcmUgaXMgbm8gbWF0Y2hpbmcgaW5zZXJ0X2VuZCBmb3Ig
dGhpcyBvbiBwdXJwb3NlIGZvciB0aGUgdm0gZmx1c2guDQo+ICAgICAgICAqIFRoZSBJQiBwb3J0
aW9uIG9mIHRoZSBzdWJtaXNzaW9uIGhhcyBib3RoLiAgSGF2aW5nIG11bHRpcGxlDQoNCg==
