Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C7DC606A31A
	for <amd-gfx@archiver.kernel.org>; Tue,  1 Dec 2026 15:11:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Q3VwtU07
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1C0F810F9DE;
	Tue,  1 Dec 2026 15:11:05 +0000 (UTC)
Received: from CH4PR04CU002.outbound.protection.outlook.com
 (mail-northcentralusazon11013067.outbound.protection.outlook.com
 [40.107.201.67])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1458F10F9CE
 for <amd-gfx@lists.freedesktop.org>; Tue,  1 Dec 2026 15:10:58 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=o17IeoXuGfMBXqAO4W4b/AflDbgs72l7MahodurorKpqyWob0iZX3mtyCb0ipOWpjaMF/MvoqlO8UIYXp5F+jMjstXba6RFJ7MN587jAnckPxy49v7dGHb2Yif64NgQas5vq+e0I+DSFUOvXQhWMZt084jY0WXMyPg/5sGLffQ2YDccn6/Isjebd/0ENi7ztzprs+Qmwds3gHII41q0GZ9plbzpPtl1huEur+ZSMMDWJBjNMwvFddvGD3EPT91KNYDNNTX7NauX98eLyy54J5A127HVaQw0e+ZgYMplO6jAp96nsZREIZumEaCYwXRa9wHB+NF4LlL7xV3PY40fObA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Fy8cm5660/odnQS/Umk8TprDrteVcSE41/mC9R34M0I=;
 b=SQFOsv4e4JzTYttuoeFR4DUrIaV9UI4VKghtQghzXp0UYbzMpdaUZxBg1MuUreyU0L9z695iY7mYf7jaPKJiJEILvUjj2LdRiLmfvw/mJm9U7aokVLZK3acCM4BG3BoOqznjs66nk38eXHlsfL3Gt6FlCfV+350MiRNC3R8M4nS9wYmNDPjHQd/Nv23jjIH2CjOH9lBJJkAZOOVzGDFkXnVfTMeGfW+RKpJz08k4DG+flfivQw2ZQ3mZg5c1Cx/f0Xjj3APjaJRNfK6fpbigcPJAo8LM+Vlc4s5gOsv4EoGakZn65bHN6Ue9RQe9YRv2vcXPCnREjPu+q+ej9ut/Og==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Fy8cm5660/odnQS/Umk8TprDrteVcSE41/mC9R34M0I=;
 b=Q3VwtU07TUMtbhQ1aDWHy58cXTkA1wKEVGoPPbGx3AvJAC824xWYuB6uJkzrQFdCkEgCYTmdhjMEs2rmU/e9L2MuL0IlUjHVLigaWjr0r+JzlTBmohYYjTEc3toWTn0WvMfDFeS3aNcXuVT45ifMDB68BFy/nIWnFHqylpKr/TA=
Received: from PHXPR12MB999256.namprd12.prod.outlook.com
 (2603:10b6:510:3ca::15) by DS6PR12MB460083.namprd12.prod.outlook.com
 (2603:10b6:8:4d3::22) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 15:10:54 +0000
Received: from PHXPR12MB999256.namprd12.prod.outlook.com
 ([fe80::9cc3:e12c:d992:4ce4]) by PHXPR12MB999256.namprd12.prod.outlook.com
 ([fe80::9cc3:e12c:d992:4ce4%5]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 15:10:54 +0000
From: "Joshi, Mukul" <Mukul.Joshi@amd.com>
To: "Lazar, Lijo" <Lijo.Lazar@amd.com>, "amd-gfx@lists.freedesktop.org"
 <amd-gfx@lists.freedesktop.org>
CC: "Kuehling, Felix" <Felix.Kuehling@amd.com>, "Kasiviswanathan, Harish"
 <Harish.Kasiviswanathan@amd.com>, "Yang, Philip" <Philip.Yang@amd.com>,
 Sashiko-bot <sashiko-bot@kernel.org>
Subject: RE: [PATCHv3] drm/amdgpu: reject errored peers in UALink local vPod
 integrity check
Thread-Topic: [PATCHv3] drm/amdgpu: reject errored peers in UALink local vPod
 integrity check
Thread-Index: AQHdgQwQvqylOcCmkkSXJB8gjqt5V7dHhGkAgAC7+EA=
Date: Tue, 1 Dec 2026 15:10:54 +0000
Message-ID: <PHXPR12MB9992563F038D52B99A4B0FC13CEE4D2@PHXPR12MB999256.namprd12.prod.outlook.com>
References: <20261130204733.533769-1-mukul.joshi@amd.com>
 <a3d5651d-e516-4632-af07-8ae7a6a4a81a@amd.com>
In-Reply-To: <a3d5651d-e516-4632-af07-8ae7a6a4a81a@amd.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Enabled=True;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_SiteId=3dd8961f-e488-4e60-8e11-a82d994e183d;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_SetDate=2026-12-01T14:35:40.0000000Z;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Name=AMD General
 v26; MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_ContentBits=3;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Method=Standard
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: PHXPR12MB999256:EE_|DS6PR12MB460083:EE_
x-ms-office365-filtering-correlation-id: fc86f372-6337-41cd-ec48-08df4fbd4b76
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|366016|376014|23010399003|1800799024|4143699003|6133799003|11063799006|261009223027099003|22082099003|18002099003|10067099003|56012099006|261102123227099003|261026140227099003|261028144727099003|261021121427099003|261022075727099003|261022105027099003|261026121527099003|261021123027099003|38070700021;
x-microsoft-antispam-message-info: 4U4CG0LVhP9uYvLZ/gs5TzH6EwEx6/txX3A+z9yoKa5a4MJfHx9Dr7Pn4wMKEdHuFCLD8p9FbMzHv/KGU2kM7REtiNw1RD9ZCEu91k0k8dHWlhepynYPlqv5lE3IUoUeaRredHzTOoJxsA5ytq+gzVWQKvfcSmM+R9aJ9KCpIwdNpwkeDF3lTBr9kkgihB4MY5gGKpZb78l9ld5nVL9DhNP9Uglk5iHsEe2RJEHh2o0W26sWfuD6icLlhgZlG+ljytL48ygIi64SDO/m/g8RVPJl13rfuancBTB05SenI40Y/peuFEtaFPRe1eLbomfwicJ3HoWm1q9WjqhCSktmBt7L0a0VvG6aAZJuUe2v2x8iKHj+E5cbFtLyNWzMjjZifewHOqX3zD356Mgqb7Tf94Zf5/h+sg5wZi3PMRrII1zDaZsCJAyGzNd5PA6JSBkjZcHZw6HdW+kiLrGxaJKk2dxcuYo+4+ugFx1TirQL3HcPaQ6LhlGlQBdsAl2z7fePChVAV2mmOzb/C8Ox/cuMzBqrFD5yHAgWvyYFFqBw6b/hslKLFWoub5UnFctdxOPBycwdJhnb6BpxRwP+ICiz+bhUvKsMq/nC9/pVSqqakm5YiF6Qb+GHv4mZL5HlTxGRqHzLbVSHNu7dypOcni5o/LvKnwIARv1IbRaezb0rkvoo9+HxPYVdBTi1uKgqCgDm1lvHRSv5zHLmjIRvADqTyL8L47TB03KnhB1Z0OumIck=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PHXPR12MB999256.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(376014)(23010399003)(1800799024)(4143699003)(6133799003)(11063799006)(261009223027099003)(22082099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261026140227099003)(261028144727099003)(261021121427099003)(261022075727099003)(261022105027099003)(261026121527099003)(261021123027099003)(38070700021);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?WVdjRUtCTHlrWkwxb2dDam1ndXdldDFUd1hZWnpTWjRKaHRXTkZCZDBPckl6?=
 =?utf-8?B?U0dRcXozTmlpZWlvMGU5ZkdPVStBSXg0UW4ybzgwSGdKR2xMd093MDZxbjdk?=
 =?utf-8?B?ODRmVlhNNXdycE1ndmFwTno0T2dHeHAwV3pacGdoNXovM3JVTG44RW1qa0lQ?=
 =?utf-8?B?N2dJenFyZlh2R2Y1dUFJb2FnZ2ZiSXNuRFpqakI3ekRWNUZPUzBsVWFqc1k0?=
 =?utf-8?B?YVY1Njk1cjZaY1F1c0RHbFAxcGtNRDI5S3ZqaFFZanBWOXJZUElkMG94VEY1?=
 =?utf-8?B?SkIrTm0vWHBaT0QyaUlkeXRMRzlPR1ZJNTJYVklGNW1rdC9zQU83K00vTHJi?=
 =?utf-8?B?ak5hQk9hYXZBQ1QyS3F5dXBHaFVWZ1RVY3B0OW9EZUM5WnBGRUdtdlFRcEJ4?=
 =?utf-8?B?ZDJZM0tSa0tWQ3ZwQmFCRS9hZU1Vb29kUXhyZjhBaGtsRFliL0pxWUJPa1hO?=
 =?utf-8?B?akZhNWxSOXNHS2tFc2h3V2s2eTROV0pXNjE3c0xXZ3dQQ0NVZGpaaUlDY2JW?=
 =?utf-8?B?V0RIa1JPTVlXbzd1VFZXM2Q2NGF4YWg0L3l0eTlSZ1dwMGpRVGtJNHVyZ3da?=
 =?utf-8?B?SlFQNjJNdnBrakk3aXRiYy9qVEJXRjNSRC9la21aaEV4TGdjMnpyU0hOTnBa?=
 =?utf-8?B?Y2RrK2xoMWhhK3hOYlZCK2hGbnh1TDBFSWdRMnJUeXdyV0xuWFFkbDNBbGwv?=
 =?utf-8?B?am8vb3FRVHRpZ3lFOWhPd2JYbFZoS043dDgxZjVtVmtUYTc1MURjamRZYlF1?=
 =?utf-8?B?OTNiMXYyV2dOcHJGOTNoeDNESGdVb0hzUWo1U2E4UkdEeU9heGlBU1Y3TVBV?=
 =?utf-8?B?bEV4QkI5ZzB0UXJMMjJWL1Mza2FOWVV6bk1sc3B3R3JjTW9TOXpZTE9qS2Ez?=
 =?utf-8?B?VlFDd1dvZ253UUhhVlYvVStmVTVidjRSS2hIdG05THl3QThidUpvL3lXUWpQ?=
 =?utf-8?B?UUkwUVYrc0pQTjI3VUg2YW1QdHIra0UwaElzNVIwRzNFMmNkb1o1NCs2UGFX?=
 =?utf-8?B?cVowTUNCUlBOeHE5ZU5wL3pJVDV0cE4xazVxVUV2WWh3blJwUGhRTTVXMnUr?=
 =?utf-8?B?Uk9kMjlSbDJQRUpzOXVXZ2dDQVZxNGZlWDFDdk9KbUI5K3o4dDFxdmxsb2V0?=
 =?utf-8?B?aVo4SnNHZWFUWkx0aVJ5SElYV0ZTK2VhQXpQUXAxb0JXVVRLTmZ2WGJJdE1i?=
 =?utf-8?B?L3R2SHgyd1BYTWJURWJsbVdielkvRExjSzJBZUpGZ0daVXZZQjY2M2tuTnI4?=
 =?utf-8?B?bklDZEsrV1VycFBIRHdOandDakV3SUFIUGluL1Qwd2dzcy9hL1JERlVDamtL?=
 =?utf-8?B?MXRBSE16Vi92STk3MjRrZ1huU2QrOHhMQXJCRDVBZFI3RnJCTHlnL1FoVTNk?=
 =?utf-8?B?NmFtcVQ1dmVSUnMxSUJ5QThuNnFyN0UyNENOZHZlRG9oMnBXSjRTVVNXa3pJ?=
 =?utf-8?B?ZVBsVWxvcUl2UlBGRmNTM3VOdllyNDRqeU1YaVpYbkUrTWo2VnBTbVFENlNT?=
 =?utf-8?B?clU5a0dsUTlFRkw0TnBaVytJbkVEN2w3WWJCV1pveFh6azhIMWVWcWM4eCt1?=
 =?utf-8?B?c1hqR2ZVUmttYitHNWs5SzlrSGhHVHdnQmFzVlBlUE9KT0ZaNGwwMkNNV09G?=
 =?utf-8?B?NlY5UGJDSW5ZTGRSV1VwdEhHRUNabi96bkhScVdjZFUrN2RhdGFEaHQrS1V0?=
 =?utf-8?B?V2cybmlyRlFJWHJXWE1pdzI5T0tBWm5qT2EvODlWb29pbDBaWTZUdU5FTFBh?=
 =?utf-8?B?aUZUSXlqQTBacnErOW4wVkVVeGRxZFk1UDVGZnFRcEhLd3dUdDgzZytDb3h6?=
 =?utf-8?B?a1BNYXluR0VrTWVSTUFHOFErS0RESlZlUGYyMHNScm43Q0Jva2k1ejhQNGF2?=
 =?utf-8?B?VWczNGZqaGtReU1KRGNEcFRTN3psWXNVb00xdG90WnFUSUVST0hwNStYQjdP?=
 =?utf-8?B?UUwzWDB1S1dZKytHVWdFTkxYTlUwVmVlSk5ZN1R2L1JMUU4zNVdNZitpQWk0?=
 =?utf-8?B?OGVNVGcvSE5oSmx3eXJPK0NmOWpYSGFZWVo3N2ZoRHMwcS9pSlg4dnpRVm1O?=
 =?utf-8?B?R3EzTUo5bGFabGwwZ3ZxSVVOV2UzZFNib2hJV3J6N1k3dS84T1ZiZ0U4U1Vx?=
 =?utf-8?B?UVc0NkZuL09lQm9QWFZTcThHRS9VOU0wYXpnMjFjYlpCU01td2h0QlNBaFUv?=
 =?utf-8?B?cXlSVzJsbWJ2OE9maGF3RURVL0Vsd0NSaGtPQjRHYktXQjBnYWVwYXhnbVNO?=
 =?utf-8?B?VWYrTmN6NGNQZWRHMURPTDgvZW9UK2ZHVkdQa0Rzbmx5cEZnUDVyZmJJQm95?=
 =?utf-8?Q?c7700PPaF2uqpDlCTr?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: PHXPR12MB999256.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: fc86f372-6337-41cd-ec48-08df4fbd4b76
X-MS-Exchange-CrossTenant-originalarrivaltime: 01 Dec 2026 15:10:54.2878 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: yxP5L3HDMHvWTWazsgsmFgmzI0phROZX5n3kqbK51gzlDlEyA4B2hzJbep5aDX1te9sEbO+lnsi+CY8bySaJWw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS6PR12MB460083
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

QU1EIEdlbmVyYWwNCg0KPiAtLS0tLU9yaWdpbmFsIE1lc3NhZ2UtLS0tLQ0KPiBGcm9tOiBMYXph
ciwgTGlqbyA8TGlqby5MYXphckBhbWQuY29tPg0KPiBTZW50OiBNb25kYXksIE5vdmVtYmVyIDMw
LCAyMDI2IDEwOjIzIFBNDQo+IFRvOiBKb3NoaSwgTXVrdWwgPE11a3VsLkpvc2hpQGFtZC5jb20+
OyBhbWQtZ2Z4QGxpc3RzLmZyZWVkZXNrdG9wLm9yZw0KPiBDYzogS3VlaGxpbmcsIEZlbGl4IDxG
ZWxpeC5LdWVobGluZ0BhbWQuY29tPjsgS2FzaXZpc3dhbmF0aGFuLCBIYXJpc2gNCj4gPEhhcmlz
aC5LYXNpdmlzd2FuYXRoYW5AYW1kLmNvbT47IFlhbmcsIFBoaWxpcCA8UGhpbGlwLllhbmdAYW1k
LmNvbT47DQo+IFNhc2hpa28tYm90IDxzYXNoaWtvLWJvdEBrZXJuZWwub3JnPg0KPiBTdWJqZWN0
OiBSZTogW1BBVENIdjNdIGRybS9hbWRncHU6IHJlamVjdCBlcnJvcmVkIHBlZXJzIGluIFVBTGlu
ayBsb2NhbCB2UG9kDQo+IGludGVncml0eSBjaGVjaw0KPg0KPg0KPg0KPiBPbiAwMS1EZWMtMjYg
MjoxMyBBTSwgTXVrdWwgSm9zaGkgd3JvdGU6DQo+ID4gQU1ER1BVX1VBTElOS19BQ0NFTF9TVEFU
RV9FUlJPUiBzb3J0cyBhYm92ZSBldmVyeSBjb25maWd1cmVkIHN0YXRlLA0KPiBzbw0KPiA+IGEg
bG9jYWwgcGVlciBpbiB0aGUgZXJyb3Igc3RhdGUgcGFzc2VzIGJvdGggdGhlICJwUG9kIGNvbmZp
Z3VyZWQiIGFuZA0KPiA+ICJ2UG9kIGNvbmZpZ3VyZWQiIGNoZWNrcyBpbiBfX2NoZWNrX2xvY2Fs
X3Zwb2RfaW50ZWdyaXR5KCkgYW5kIGlzDQo+ID4gdHJlYXRlZCBhcyBhIGhlYWx0aHkgdlBvZCBt
ZW1iZXIuIFRoZSBsb2NhbCB2UG9kIGlzIHRoZW4gYWN0aXZhdGVkDQo+ID4gYXJvdW5kIGFuIGFj
Y2VsZXJhdG9yIHRoYXQgY2Fubm90IHBhcnRpY2lwYXRlLg0KPiA+DQo+ID4gVGhlIGVycm9yIHN0
YXRlIGlzIGFsc28gZW50ZXJlZCB3aGVuIF9fY2hlY2tfcHBvZF9pbmZvKCkgZmFpbHMgb24gYQ0K
PiA+IGNvbmZpZ3VyYXRpb24gdGhhdCBhbHJlYWR5IGluY2x1ZGVzIHZQb2QgaW5mb3JtYXRpb24u
IFN1Y2ggYSBwZWVyDQo+ID4gbmV2ZXIgcmVhY2hlcyBQUE9EX0NPTkZJR1VSRUQsIGFuZCBpdHMg
YWNjZWxfaWQgaXMgdW52YWxpZGF0ZWQNCj4gPiBmaXJtd2FyZSBkYXRhIHRoYXQgaXMgdXNlZCB0
byBpbmRleCB2cG9kLmFjdGl2ZV9hY2NlbF9iaXRzIHdpdGhvdXQgYQ0KPiA+IGJvdW5kcyBjaGVj
ay4NCj4gPg0KPiA+IENoZWNrIGZvciB0aGUgZXJyb3Igc3RhdGUgZmlyc3QsIGJlZm9yZSBhbnkg
b3RoZXIgc3RhdGUgY2hlY2suIEZhaWwNCj4gPiB0aGUgaW50ZWdyaXR5IGNoZWNrIGlmIHRoZSBl
cnJvcmVkIHBlZXIgaXMgYSBtZW1iZXIgb2YgdGhpcyB2UG9kLCBhbmQNCj4gPiBza2lwIGl0IG90
aGVyd2lzZS4gSWYgaXRzIGFjY2VsX2lkIGlzIG91dCBvZiByYW5nZSwgaXRzIG1lbWJlcnNoaXAN
Cj4gPiBjYW5ub3QgYmUgZGV0ZXJtaW5lZCwgc28gdHJlYXQgaXQgYXMgYSBtZW1iZXIgYW5kIGZh
aWwgdGhlIGNoZWNrDQo+ID4gcmF0aGVyIHRoYW4gcmlzayBhY3RpdmF0aW5nIHRoZSB2UG9kIHdp
dGhvdXQgaXQuDQo+ID4NCj4gPiBGaXhlczogNDQ4YTM1MTU4YmVlICgiZHJtL2FtZGdwdTogQXNz
aWduIGFjY2VsIHN0YXRlIGJhc2VkIG9uIEFTUA0KPiA+IGNvbmZpZyIpDQo+ID4gUmVwb3J0ZWQt
Ynk6IFNhc2hpa28tYm90IDxzYXNoaWtvLWJvdEBrZXJuZWwub3JnPg0KPiA+IFNpZ25lZC1vZmYt
Ynk6IE11a3VsIEpvc2hpIDxtdWt1bC5qb3NoaUBhbWQuY29tPg0KPiA+IC0tLQ0KPiA+IHYxLT52
MjoNCj4gPiAtIEVuc3VyZSBpbnZhbGlkIGFjY2VsX2lkIHBlZXIgZmFpbCBWUE9EIGFjdGl2YXRp
b24uDQo+ID4NCj4gPiB2Mi0+djM6DQo+ID4gLSBDaGVjayBlcnJvciBzdGF0ZSBiZWZvcmUgUFBP
RF9DT05GSUdVUkVEIGNoZWNrLg0KPiA+DQo+ID4gICBkcml2ZXJzL2dwdS9kcm0vYW1kL2FtZGdw
dS9hbWRncHVfdWFsaW5rLmMgfCAxOQ0KPiArKysrKysrKysrKysrKysrLS0tDQo+ID4gICAxIGZp
bGUgY2hhbmdlZCwgMTYgaW5zZXJ0aW9ucygrKSwgMyBkZWxldGlvbnMoLSkNCj4gPg0KPiA+IGRp
ZmYgLS1naXQgYS9kcml2ZXJzL2dwdS9kcm0vYW1kL2FtZGdwdS9hbWRncHVfdWFsaW5rLmMNCj4g
PiBiL2RyaXZlcnMvZ3B1L2RybS9hbWQvYW1kZ3B1L2FtZGdwdV91YWxpbmsuYw0KPiA+IGluZGV4
IDA5ODJkODQ1NWIwYy4uNmQ2NzVjMzE4OTUyIDEwMDY0NA0KPiA+IC0tLSBhL2RyaXZlcnMvZ3B1
L2RybS9hbWQvYW1kZ3B1L2FtZGdwdV91YWxpbmsuYw0KPiA+ICsrKyBiL2RyaXZlcnMvZ3B1L2Ry
bS9hbWQvYW1kZ3B1L2FtZGdwdV91YWxpbmsuYw0KPiA+IEBAIC0xMTY5LDE3ICsxMTY5LDMwIEBA
IHN0YXRpYyBpbnQgX19jaGVja19sb2NhbF92cG9kX2ludGVncml0eShzdHJ1Y3QNCj4gYW1kZ3B1
X2RldmljZSAqYWRldikNCj4gPiAgICAgICAgICAgICAgICAgICAgIGNvbnRpbnVlOw0KPiA+DQo+
ID4gICAgICAgICAgICAgcGVlcl9pbmZvID0gcGVlcl9hZGV2LT51YWxpbmsuaW5mbzsNCj4gPiAr
ICAgICAgICAgICBhY2NlbF9pZCA9IHBlZXJfaW5mby0+cHBvZC5hY2NlbF9pZDsNCj4gPiArICAg
ICAgICAgICAvKiBBbiBlcnJvcmVkIHBlZXIncyBhY2NlbF9pZCBtYXkgaGF2ZSBmYWlsZWQgdmFs
aWRhdGlvbiwgaW4NCj4gPiArICAgICAgICAgICAgKiB3aGljaCBjYXNlIGl0cyB2UG9kIG1lbWJl
cnNoaXAgaXMgdW5rbm93bjogdHJlYXQgaXQgYXMgYQ0KPiA+ICsgICAgICAgICAgICAqIG1lbWJl
ci4NCj4gPiArICAgICAgICAgICAgKi8NCj4gPiArICAgICAgICAgICBpZiAocGVlcl9pbmZvLT5h
Y2NlbF9zdGF0ZSA9PQ0KPiBBTURHUFVfVUFMSU5LX0FDQ0VMX1NUQVRFX0VSUk9SKSB7DQo+DQo+
IEkgZG9uJ3QgdGhpbmsgYW55dGhpbmcgY2FuIGJlIGluZmVycmVkIGZyb20gYW4gYWNjZWwgaWQg
aW4gZXJyb3Igc3RhdGUuDQo+IEl0IGNvdWxkIGJlIHBhcnQgb2YgYSBkaWZmZXJlbnQgdnBvZCBh
bHRvZ2V0aGVyLiBJdCdzIGJldHRlciB0byBqdXN0IHNraXAgaXQuDQo+DQpJIHdvdWxkIHByZWZl
ciB0byBsZXQgdGhlIGFkbWluaXN0cmF0b3JzIGtub3cgdGhhdCB0aGVyZSBpcyBzb21ldGhpbmcg
d3JvbmcgaW4geW91ciBjb25maWcgcmF0aGVyIHRoYW4gc2lsZW50bHkgaWdub3JlL3NraXAgdGhh
dA0KQWNjZWxlcmF0b3IuDQpVbmZvcnR1bmF0ZWx5LCBmYWlsaW5nIHRoZSBWUE9EIGNvbmZpZyB3
aXRoIGFuIGVycm9yZWQgYWNjZWxlcmF0b3IgaXMgdGhlIGNsZWFuZXN0IHdheSB0byBsZXQgYWRt
aW5pc3RyYXRvciBrbm93IHRoYXQNCnNvbWV0aGluZyBpcyB3cm9uZyBpbiB0aGUgY29uZmlndXJh
dGlvbi4NCg0KSSBhZ3JlZSB0aGF0IGlmIGFjY2VsX2lkID4gPSAyNTYgd291bGQgZmFpbCB0aGUg
VlBPRCBjb25maWcgZm9yIGFub3RoZXIgVlBPRCBidXQgSSBkb24ndCBzZWUgaG93IHRvIGF2b2lk
IHRoYXQuDQoNClJlZ2FyZHMsDQpNdWt1bA0KDQoNCj4gVGhhbmtzLA0KPiBMaWpvDQo+DQo+ID4g
KyAgICAgICAgICAgICAgICAgICBpZiAoYWNjZWxfaWQgPj0gQU1ER1BVX1VBTElOS19BQ0NFTF9N
QVggfHwNCj4gPiArICAgICAgICAgICAgICAgICAgICAgICB0ZXN0X2JpdChhY2NlbF9pZCwgaW5m
by0+dnBvZC5hY3RpdmVfYWNjZWxfYml0cykpIHsNCj4gPiArICAgICAgICAgICAgICAgICAgICAg
ICAgICAgZGV2X3dhcm4oYWRldi0+ZGV2LA0KPiA+ICsgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAiVUFMSU5LOiBpbnRlZ3JpdHkgZmFpbDogZXJyb3JlZCBwZWVyDQo+IGFjY2Vs
X2lkPSV1IGlzIG9yIG1heSBiZSBhIHZwb2QgbWVtYmVyXG4iLA0KPiA+ICsgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICBhY2NlbF9pZCk7DQo+ID4gKyAgICAgICAgICAgICAgICAg
ICAgICAgICAgIHJldHVybiAtRUlOVkFMOw0KPiA+ICsgICAgICAgICAgICAgICAgICAgfQ0KPiA+
ICsgICAgICAgICAgICAgICAgICAgY29udGludWU7DQo+ID4gKyAgICAgICAgICAgfQ0KPiA+ICAg
ICAgICAgICAgIC8qIHBlZXIgZGV2aWNlIHBwb2Qgbm90IGNvbmZpZ3VyZWQgKi8NCj4gPiAgICAg
ICAgICAgICBpZiAocGVlcl9pbmZvLT5hY2NlbF9zdGF0ZSA8DQo+ID4gICAgICAgICAgICAgICAg
IEFNREdQVV9VQUxJTktfQUNDRUxfU1RBVEVfUFBPRF9DT05GSUdVUkVEKSB7DQo+ID4gICAgICAg
ICAgICAgICAgICAgICBkZXZfaW5mbyhhZGV2LT5kZXYsDQo+ID4gICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAiVUFMSU5LOiBpbnRlZ3JpdHkgRUFHQUlOOiBwZWVyIGFjY2VsX2lkPSV1DQo+
IG5vdCBwcG9kLWNvbmZpZ3VyZWQgKGFjY2VsX3N0YXRlPSVkKVxuIiwNCj4gPiAtICAgICAgICAg
ICAgICAgICAgICAgICAgICAgIHBlZXJfaW5mby0+cHBvZC5hY2NlbF9pZCwNCj4gPiAtICAgICAg
ICAgICAgICAgICAgICAgICAgICAgIHBlZXJfaW5mby0+YWNjZWxfc3RhdGUpOw0KPiA+ICsgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgYWNjZWxfaWQsIHBlZXJfaW5mby0+YWNjZWxfc3RhdGUp
Ow0KPiA+ICAgICAgICAgICAgICAgICAgICAgcmV0dXJuIC1FQUdBSU47DQo+ID4gICAgICAgICAg
ICAgfQ0KPiA+DQo+ID4gLSAgICAgICAgICAgYWNjZWxfaWQgPSBwZWVyX2luZm8tPnBwb2QuYWNj
ZWxfaWQ7DQo+ID4gICAgICAgICAgICAgaWYgKCF0ZXN0X2JpdChhY2NlbF9pZCwgaW5mby0+dnBv
ZC5hY3RpdmVfYWNjZWxfYml0cykpDQo+ID4gICAgICAgICAgICAgICAgICAgICBjb250aW51ZTsN
Cj4gPiAgICAgICAgICAgICAvKiBwZWVyIGRldmljZSB2cG9kIG5vdCBjb25maWd1cmVkICovDQoN
Cg==
