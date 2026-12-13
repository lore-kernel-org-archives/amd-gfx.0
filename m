Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A412C606A334
	for <amd-gfx@archiver.kernel.org>; Sun, 13 Dec 2026 01:56:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=gC9gRXrw
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3BC2F10F1B3;
	Sun, 13 Dec 2026 01:55:57 +0000 (UTC)
Received: from CY7PR03CU001.outbound.protection.outlook.com
 (mail-westcentralusazon11010008.outbound.protection.outlook.com
 [40.93.198.8])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8D4F710EA09
 for <amd-gfx@lists.freedesktop.org>; Sun, 13 Dec 2026 01:55:50 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ffWXBBntTXDyfkjSHGHIdDtE09GIEtvjf4hNLYPsznyVXhIhWU/NtrguPvpepLauA7LBZuT7FnmYaYwXUnfhoMhwvPqiODOVNbB3R/nKUoiTFaGYr8uXb7UQ2iSif7QgUYU5nW3lvnqbB/X7M40tJeZF2+1hVW5GkTFLEYNX6tjaYTrsG0+EsYrIt4BOjuLlInu8PnL5cEqKazFfxgVEooUW8lmmK85bXetVhFTUnHjYXvl6OTDlL/mN9ouKvM+e6r+wMvNYfyQ6CFtNkdrv3IYdqqnWuz0C5dzdMopNzNGZ7BSysmKc6IGgM6LGOL2bt+t4lAp8/nK5lJ8v9qXpHw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Nh2bFgSwjE0GToItxEbT6+k26afOqezs1lG43HHRpkM=;
 b=GLnDWSyzMb9fYLOP1KA0nUEXc0Sd0Fhp8VS70inMFeiorD1N41lfWa7W6iWs4ULAfK+Vy0H5UgHgTQDqyracSz7yeM2g0ybmq/7GG0tsOcUUknPwAC7efkoxM9Yq1R679M+wONRR0tTGBFB7eOt+alepL7HlDep3IYp6n6UeLyHEeaSvmrGzvR+Bv/5xrc/GQyAi2I36H0k7x64J5q32k8bYi6LRY5Uri5LtjHsPz/9L/xzIoz1W1gZvHtfXY78YJ5Eh948pUAzCcZyi/SRoSbIa2WEl+GMQKwUTL43KNowx50QuswCyeRYVeIBVlfmOa3VnnfkR8jUJw7c+N6lbdw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Nh2bFgSwjE0GToItxEbT6+k26afOqezs1lG43HHRpkM=;
 b=gC9gRXrwF5zP8a0rHn7NZoHXW38ywD6qW+o6Itj6Szc+56srIb5nsBUa8Lq69Re743/UTLpT2Zq0oRDpjQ0ZcLsP/vBiELoQduiQv1M58c0HSxv/mPQI3C/pkJRG7mxvZCUNeBAtxllvw5ekF3h3WyUqZj2y2yuAWBZkaKrycWE=
Received: from LV2PR12MB903269.namprd12.prod.outlook.com
 (2603:10b6:408:40f::22) by LV2PR12MB5749.namprd12.prod.outlook.com
 (2603:10b6:408:17f::20) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.11; Sun, 13 Dec
 2026 01:55:47 +0000
Received: from LV2PR12MB903269.namprd12.prod.outlook.com
 ([fe80::29c8:652e:e2b0:4dd1]) by LV2PR12MB903269.namprd12.prod.outlook.com
 ([fe80::29c8:652e:e2b0:4dd1%4]) with mapi id 15.21.0688.013; Sun, 13 Dec 2026
 01:55:47 +0000
From: "Vallem, Praneeth" <Praneeth.Vallem@amd.com>
To: "amd-gfx@lists.freedesktop.org" <amd-gfx@lists.freedesktop.org>
CC: "Kuehling, Felix" <Felix.Kuehling@amd.com>, "Deucher, Alexander"
 <Alexander.Deucher@amd.com>, "Koenig, Christian" <Christian.Koenig@amd.com>,
 "Yang, Philip" <Philip.Yang@amd.com>, "Averineni, Sai Ankith"
 <SaiAnkith.Averineni@amd.com>
Subject: [PATCH v3 1/5] drm/amdkfd: check every device ID in the map and unmap
 ioctls
Thread-Topic: [PATCH v3 1/5] drm/amdkfd: check every device ID in the map and
 unmap ioctls
Thread-Index: AQHdiqURmSQ47URjQkSzZm8MM+sC8Q==
Date: Sun, 13 Dec 2026 01:55:46 +0000
Message-ID: <92928257e38ef338c47c32a445d1285b8fbb6ac1.1797115442.git.praneeth.vallem@amd.com>
References: <cover.1797115442.git.praneeth.vallem@amd.com>
In-Reply-To: <cover.1797115442.git.praneeth.vallem@amd.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: LV2PR12MB903269:EE_|LV2PR12MB5749:EE_
x-ms-office365-filtering-correlation-id: 04cf04c2-46c3-4302-4f18-08df58bc349e
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|366016|23010399003|376014|1800799024|22082099003|18002099003|38070700021|261026121527099003|261026140227099003|261021123027099003|261022075727099003|261021121427099003|261022105027099003|261009223027099003|261021135927099003|261102123227099003|261028144727099003|10067099003|56012099006|5023799004|11063799006;
x-microsoft-antispam-message-info: lGjOjUOpSZSUY4DPqvkVrTTInBToxZbB1J6wURaAuJodxJD7d3M2tMu91j1rDe8feyXZpIqd6CFJqW6j6LEcYZDCMJnnSctojIlv1oYzzo1J7XAhSd1Fq3dbEaTVttIseFr2YE4vpcJoiyXQsst2Gw7XjB3uJMaFNNkY7gVkRDfKsrAEEB7A0nECnc9+hohYqeKDOFxYqfQtuhPpZKe2SEuRtxgILGois0qlzxihoqZ5rUEFaHKj1cdkSeu1ql56ZAG6vtDfNXXHeQnMJthHBotu3+bQ8f1Q7XT/RBQcQQI79JYgD/0BYs1VgXS8Wq75XPidKpLVP3jIooVvImFCeax+DvNPRugQDpI1fUlO9WIt4S0o086H4x/BfDXfIEPfAVaWwNS24YyyxNloDzA1dwnjCpU6PO3g7kxKMs2L9rXKSwb65P+V3dJ7WN60eIBidNvo67K0WH9+YL4ZbumZipHBpTnwxG8f4RtDAMYJ6jF1WGqh7ZLm73vLc/xcYsm4hL2eSk2u2inTp/6/NQwARKuwQ2hLk2NQMaRQBR0gpR2wXKCtzsjklzEZAnNpwpoREUOVjx/DWQZJzSTdi6qRjQOdU5e4MaLsFKcXKhUfrbHB3OggOSl1PijLZ2pNZ772yjtHmeM6SXTOb7/PaPCPtUoo6dn59eDM6ATKdSkoymRlX9BT7/cq64C+4nA/GDN34hfbUArZgXpYVZQnZBd0TcM4qKCWZUoJA1QyomuHc0Q=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV2PR12MB903269.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(22082099003)(18002099003)(38070700021)(261026121527099003)(261026140227099003)(261021123027099003)(261022075727099003)(261021121427099003)(261022105027099003)(261009223027099003)(261021135927099003)(261102123227099003)(261028144727099003)(10067099003)(56012099006)(5023799004)(11063799006);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?RUVyTXJTYk9xMDI1dDFQdkVMSlduL1VqOFlCdXAxY09OVStTbnA5WFcwTmth?=
 =?utf-8?B?TWJJRlphamZkZlRIKy9VWUI2aW00ZWh5bTRBTnIvMysrUVVvYXV3TDU0NkZk?=
 =?utf-8?B?eUNNVVduQjBoc0puaWtHcnN3QVZIZTBBb2ZaMDd4TzJCN1N6VzBkUmJjRFBM?=
 =?utf-8?B?d1JITjY2QW5nNlBPYVVhWWwwL2Z2K1lsaGFtb012dFdoNU5VZ3RCQjBvaEp1?=
 =?utf-8?B?cG5qcW14VENpRFpncTdGL2YraVVtdWtZSWZ5QnF3YVdIQmhIdVNOWkQ5TWJQ?=
 =?utf-8?B?QmRkS1JIRjlGMGpDS2ZWZkFURDlPN1p1MGJOS2tuWk5CSkdEdytHUWFuSzhk?=
 =?utf-8?B?QkpLVEpGM25OemxNTkpCNFl0UFZ4Snh2STZVNm9VMkhLRnVSYmhETTB6VjRP?=
 =?utf-8?B?VnFvSDZqTnlHZGp5VlZzZnV5RE5NKzkyMGtjdXA3ODE2d3QxMnFDVmt0azhz?=
 =?utf-8?B?M2Qyd2dtNGFwZWIvU3NFaUdyL2tTUjkweHA0c0YvV3g4ZjVsNFdrcVRQdlRW?=
 =?utf-8?B?VTFYVkRhK0dpL3lDUmdmUDhkRG45bXYrTFZ1MTFMUlZpV2Z1UkNkd0RNM1Bs?=
 =?utf-8?B?blMwd2tjVGZ0ajcweHc4QVBEVFhCdVJ5T1JUaUVkbThYSXM3aXNBSGpKaFJG?=
 =?utf-8?B?cnFneWlTUWVFS0pRNXNmV21lR2Jkd05ib3ZvQlhDdUFpcmZaTWRPWUw1dWc1?=
 =?utf-8?B?QmNsRnBETmN2RXRVL0VyOEhBYjlIanR0elBld09qaWQvMDZNTXVrUGEyVWZH?=
 =?utf-8?B?WWxsblRrNHhFdzQ3YVVOQThwQmszWnpNeVR5NjBuaGZGM2hCODYwdWhVcUJZ?=
 =?utf-8?B?ZDNzaFdEdGFRUzFkRmR4cmRZY3lNUk5wMVdkdEdIY3NHWUppNkk0OEhPZ0NK?=
 =?utf-8?B?ZVp2WlNOUms2eUlkUm1zREV5U1dwZEtOM3F3WllXVXNiT3J4R0hWREd1eTkx?=
 =?utf-8?B?SVU1NkprR1VqMjg1RW1wMHcyM2VnQTVsMXBscXZtZnFpY01idC9zOVA3c1lN?=
 =?utf-8?B?TzltRyt4QWVTTzBWU0QrZ2FoZW53ZjB0N1hwMmdZSnN0b3RrMWhNeDBycFVU?=
 =?utf-8?B?V3BMTktpQVRtVEdweTE5NDNZT1hLUlBTWVdzQy95Y1JwdXFOOGVpNTdXVHRh?=
 =?utf-8?B?WWV2bE9pVzRFbDA2QUFEc2c3MUxUZURnRUVHZGlFMDBZRStCR204d0JzNzU2?=
 =?utf-8?B?UUhWU1RGTTNod1ZsTE9JZzdCcHVZTlcySzFveTRRa3hYSDE0QlBEL1BxaTdh?=
 =?utf-8?B?V0RJN3R6V2h1Q3RDaG5sOGw0YWNlREo0ZFlIRjl6U0lGZWZEeXhrZGthaHFm?=
 =?utf-8?B?NlFmcnhzdmh4bVloL1RLVk1GY1U1NjNMTjAwN0dvbG1xTzBZK3lKNDlRVVhp?=
 =?utf-8?B?a1BaWDI4amdYcGZmdnl6MmNrY2s4a3VnWUZmb2d1QnZ1M1FvcUF4Q2gvbXRC?=
 =?utf-8?B?VWNnbnlHWjNZOHk2UE9QWWQyK2FqT0JOKzg5SElVMjBDcldhNWFJRlkzWG55?=
 =?utf-8?B?ZXdnSlA2ZmVDZDdJWmZPRnFwdzhSUk03Z1RrSGdIc0NlY3EvM2drV1ViTEFI?=
 =?utf-8?B?b0tMNUhqT29YVEFKaEluZ0hxSGV5N1lqRWM5cUM4Z0hLNnRvZjBFSFJzbTVu?=
 =?utf-8?B?bGtMUGkvUnBaNjFGS002bjlBRVo3YWhYY3JRbS9GaDZUdENBUVA5aW00TFVS?=
 =?utf-8?B?b1N3QjRWekRMZ2RsRFdibjl5ek9PYW1XNmtiWTBEcnh1RDFabnEwZ0xYdDJR?=
 =?utf-8?B?ZzRrb1lyeEVHOVZlZU81b2lHcFRZWmsya3Jrc3ZsaWtTd2dNSTVxeURIQVdi?=
 =?utf-8?B?L0lBOG91UXhTYUZLMnBxVXFlSENab05pWm5TZEh0RURaalg2SmlJaXREMWRm?=
 =?utf-8?B?UUdCcjJXUlVTV1VHNXYwNkpNVnp1bFVjVDAvcEZNZmVSVFc2Nm1KQ3ZiSExK?=
 =?utf-8?B?Sm1NVmRRb1BUQllWb1FiZEFZcFRmK2xVZXNEbGdQSU8zRlloZk8yY1NSeWh6?=
 =?utf-8?B?NWFUc1BvQ0tES012V1pVa3lyQjd6cS8vVEFjQ2lWZnFqYkFieEh2dEdIM0xl?=
 =?utf-8?B?Z1JBeXplaXhsVkQ3OFF4TFJYMTZ6WG5QQ01qR1YraVlPOWppWlo0STFCWnNy?=
 =?utf-8?B?RGdtSWxmQkZsTjBJTW5uUm1tL0NXbXBCOGdXZXFHQ1J4YXIvcWNtNEhaQnBR?=
 =?utf-8?B?Wm0wREFUYzVqUFdhdmFaNWMwUnJZVmhtVzFJT2loT0s0a011bHF4L0xUMXRQ?=
 =?utf-8?B?KzBtYVRhalAxZWpEYVlSdGluMWpDYVdheXJqaDRnTFNyRDU2c0tybkhZdy96?=
 =?utf-8?Q?f92buGUSvFe0oESXsL?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LV2PR12MB903269.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 04cf04c2-46c3-4302-4f18-08df58bc349e
X-MS-Exchange-CrossTenant-originalarrivaltime: 13 Dec 2026 01:55:46.6433 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: QlQT28PV+0mgsHtc1nsEBoyH+W5+5x0heDJwD/AIJxkquF2CzQJ3MiOuLD6v1ifq
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV2PR12MB5749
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

a2ZkX2lvY3RsX21hcF9tZW1vcnlfdG9fZ3B1KCkgYW5kIGtmZF9pb2N0bF91bm1hcF9tZW1vcnlf
ZnJvbV9ncHUoKSB0YWtlCmFuIGFycmF5IG9mIGRldmljZSBJRHMgYW5kIGFuIG5fc3VjY2VzcyBj
b3VudCwgc28gdGhhdCBhIGNhbGwgdGhhdCB3YXMKaW50ZXJydXB0ZWQgYWZ0ZXIgc29tZSBvZiB0
aGUgZGV2aWNlcyBjYW4gYmUgcmVzdGFydGVkLiBUaGUgbWFwL3VubWFwCmxvb3Agc3RhcnRzIGF0
IG5fc3VjY2VzcyBhbmQgaXMgdGhlIG9ubHkgcGxhY2UgdGhhdCBsb29rcyB0aGUgSURzIHVwLApi
dXQgdGhlIFRMQiBmbHVzaCBsb29wIGFmdGVyIGl0IHdhbGtzIHRoZSB3aG9sZSBhcnJheSBhbmQg
ZXhwZWN0cyBldmVyeQpJRCB0byByZXNvbHZlLiBXaXRoIG5fc3VjY2VzcyA9PSBuX2RldmljZXMg
dGhlIGZpcnN0IGxvb3AgZG9lcyBub3RoaW5nLAphbiB1bmtub3duIElEIGluIHRoZSBhcnJheSBy
ZWFjaGVzIFdBUk5fT05fT05DRSghcGVlcl9wZGQpIGluIHRoZSBmbHVzaApsb29wLCBhbmQgdGhl
IGlvY3RsIHJldHVybnMgMC4gQW55IHByb2Nlc3MgdGhhdCBjYW4gb3BlbiAvZGV2L2tmZCBhbmQg
YQpyZW5kZXIgbm9kZSBjYW4gZG8gdGhpcywgYW5kIHdpdGggcGFuaWNfb25fd2Fybj0xIGl0IHRh
a2VzIHRoZSBtYWNoaW5lCmRvd24uIEEgcmVwcm9kdWNlciB0aGF0IGNhbGxzIE1BUCB3aXRoIGEg
dmFsaWQgYnVmZmVyIGhhbmRsZSwKbl9kZXZpY2VzID0gbl9zdWNjZXNzID0gMiBhbmQgYW4gdW5r
bm93biBkZXZpY2UgSUQgZ2l2ZXMsIG9uIGEKZG93bnN0cmVhbSBrZXJuZWw6CgogIFdBUk5JTkc6
IGRyaXZlcnMvZ3B1L2RybS9hbWQvYW1kZ3B1Ly4uL2FtZGtmZC9rZmRfY2hhcmRldi5jOjE0MjAK
ICAgICAgICAgICBhdCBrZmRfaW9jdGxfbWFwX21lbW9yeV90b19ncHUrMHgzNDcvMHgzNTAgW2Ft
ZGdwdV0KICBSSVA6IDAwMTA6a2ZkX2lvY3RsX21hcF9tZW1vcnlfdG9fZ3B1KzB4MzQ3LzB4MzUw
IFthbWRncHVdCiAgQ2FsbCBUcmFjZToKICAga2ZkX2lvY3RsKzB4NDczLzB4NGMwIFthbWRncHVd
CiAgIF9feDY0X3N5c19pb2N0bCsweDkxLzB4ZTAKICAgZG9fc3lzY2FsbF82NCsweGY5LzB4NTQw
CiAgIGVudHJ5X1NZU0NBTExfNjRfYWZ0ZXJfaHdmcmFtZSsweDc3LzB4N2YKClVOTUFQIGhpdHMg
dGhlIHNhbWUgV0FSTiBpbiBrZmRfaW9jdGxfdW5tYXBfbWVtb3J5X2Zyb21fZ3B1KCkuCgpMb29r
IHVwIGV2ZXJ5IElEIGluIHRoZSBtYXAvdW5tYXAgbG9vcCBhbmQgc2tpcCBvbmx5IHRoZSBtYXAv
dW5tYXAKaXRzZWxmIGZvciB0aGUgZmlyc3Qgbl9zdWNjZXNzIGVudHJpZXMuIEFuIHVua25vd24g
SUQgYW55d2hlcmUgaW4gdGhlCmFycmF5IG5vdyBmYWlscyB0aGUgY2FsbCB3aXRoIC1FSU5WQUws
IGFzIGl0IGFscmVhZHkgZGlkIGF0IG9yIGFmdGVyCm5fc3VjY2VzcywgYW5kIHRoZSBmbHVzaCBs
b29wIG9ubHkgc2VlcyBJRHMgdGhhdCByZXNvbHZlLiBBIGNhbGwgdGhhdAp1c2VkIHRvIHN1Y2Nl
ZWQgd2l0aCBhbiB1bmtub3duIElEIGJlbG93IG5fc3VjY2VzcywgZm9yIGV4YW1wbGUKW3Vua25v
d24sIGdwdTBdIHdpdGggbl9zdWNjZXNzID0gMSwgd2hpY2ggbWFwcGVkIGdwdTAsIHdhcm5lZCBh
bmQKcmV0dXJuZWQgMCwgbm93IHJldHVybnMgLUVJTlZBTCB3aXRob3V0IG1hcHBpbmcgYW55dGhp
bmcuCgpGaXhlczogNWVjN2UwMjg1NGIzICgiZHJtL2FtZGtmZDogQWRkIGlvY3RscyBmb3IgR1BV
Vk0gbWVtb3J5IG1hbmFnZW1lbnQiKQpGaXhlczogNjI2ODAzZDFmMjE3ICgiUmV2ZXJ0ICJSZXZl
cnQgImRybS9hbWRrZmQ6IEFkZCBtZW1vcnkgc3luYyBiZWZvcmUgVExCIGZsdXNoIG9uIHVubWFw
IiIiKQpDby1kZXZlbG9wZWQtYnk6IFNhaSBBbmtpdGggQXZlcmluZW5pIDxTYWlBbmtpdGguQXZl
cmluZW5pQGFtZC5jb20+ClNpZ25lZC1vZmYtYnk6IFNhaSBBbmtpdGggQXZlcmluZW5pIDxTYWlB
bmtpdGguQXZlcmluZW5pQGFtZC5jb20+ClNpZ25lZC1vZmYtYnk6IFByYW5lZXRoIFZhbGxlbSA8
cHJhbmVldGgudmFsbGVtQGFtZC5jb20+Ci0tLQogZHJpdmVycy9ncHUvZHJtL2FtZC9hbWRrZmQv
a2ZkX2NoYXJkZXYuYyB8IDE3ICsrKysrKysrKysrKysrKy0tCiAxIGZpbGUgY2hhbmdlZCwgMTUg
aW5zZXJ0aW9ucygrKSwgMiBkZWxldGlvbnMoLSkKCmRpZmYgLS1naXQgYS9kcml2ZXJzL2dwdS9k
cm0vYW1kL2FtZGtmZC9rZmRfY2hhcmRldi5jIGIvZHJpdmVycy9ncHUvZHJtL2FtZC9hbWRrZmQv
a2ZkX2NoYXJkZXYuYwppbmRleCAyZDRkMDViNjAxZGQuLmZiZDIwYjlmZTIxZiAxMDA2NDQKLS0t
IGEvZHJpdmVycy9ncHUvZHJtL2FtZC9hbWRrZmQva2ZkX2NoYXJkZXYuYworKysgYi9kcml2ZXJz
L2dwdS9kcm0vYW1kL2FtZGtmZC9rZmRfY2hhcmRldi5jCkBAIC0xMzc5LDcgKzEzNzksNyBAQCBz
dGF0aWMgaW50IGtmZF9pb2N0bF9tYXBfbWVtb3J5X3RvX2dwdShzdHJ1Y3QgZmlsZSAqZmlsZXAs
CiAJCWdvdG8gZ2V0X21lbV9vYmpfZnJvbV9oYW5kbGVfZmFpbGVkOwogCX0KIAotCWZvciAoaSA9
IGFyZ3MtPm5fc3VjY2VzczsgaSA8IGFyZ3MtPm5fZGV2aWNlczsgaSsrKSB7CisJZm9yIChpID0g
MDsgaSA8IGFyZ3MtPm5fZGV2aWNlczsgaSsrKSB7CiAJCXBlZXJfcGRkID0ga2ZkX3Byb2Nlc3Nf
ZGV2aWNlX2RhdGFfYnlfaWQocCwgZGV2aWNlc19hcnJbaV0pOwogCQlpZiAoIXBlZXJfcGRkKSB7
CiAJCQlwcl9kZWJ1ZygiR2V0dGluZyBkZXZpY2UgYnkgaWQgZmFpbGVkIGZvciAweCV4XG4iLApA
QCAtMTM4Nyw2ICsxMzg3LDEyIEBAIHN0YXRpYyBpbnQga2ZkX2lvY3RsX21hcF9tZW1vcnlfdG9f
Z3B1KHN0cnVjdCBmaWxlICpmaWxlcCwKIAkJCWVyciA9IC1FSU5WQUw7CiAJCQlnb3RvIGdldF9t
ZW1fb2JqX2Zyb21faGFuZGxlX2ZhaWxlZDsKIAkJfQorCQkvKgorCQkgKiBUaGUgVExCIGZsdXNo
IGJlbG93IHdhbGtzIHRoZSB3aG9sZSBhcnJheSwgc28gZXZlcnkgSUQgaXMKKwkJICogY2hlY2tl
ZC4gVGhlIGZpcnN0IG5fc3VjY2VzcyB3ZXJlIG1hcHBlZCBieSBhbiBlYXJsaWVyIGNhbGwuCisJ
CSAqLworCQlpZiAoaSA8IGFyZ3MtPm5fc3VjY2VzcykKKwkJCWNvbnRpbnVlOwogCiAJCXBlZXJf
cGRkID0ga2ZkX2JpbmRfcHJvY2Vzc190b19kZXZpY2UocGVlcl9wZGQtPmRldiwgcCk7CiAJCWlm
IChJU19FUlIocGVlcl9wZGQpKSB7CkBAIC0xNDgxLDEyICsxNDg3LDE5IEBAIHN0YXRpYyBpbnQg
a2ZkX2lvY3RsX3VubWFwX21lbW9yeV9mcm9tX2dwdShzdHJ1Y3QgZmlsZSAqZmlsZXAsCiAJCWdv
dG8gZ2V0X21lbV9vYmpfZnJvbV9oYW5kbGVfZmFpbGVkOwogCX0KIAotCWZvciAoaSA9IGFyZ3Mt
Pm5fc3VjY2VzczsgaSA8IGFyZ3MtPm5fZGV2aWNlczsgaSsrKSB7CisJZm9yIChpID0gMDsgaSA8
IGFyZ3MtPm5fZGV2aWNlczsgaSsrKSB7CiAJCXBlZXJfcGRkID0ga2ZkX3Byb2Nlc3NfZGV2aWNl
X2RhdGFfYnlfaWQocCwgZGV2aWNlc19hcnJbaV0pOwogCQlpZiAoIXBlZXJfcGRkKSB7CiAJCQll
cnIgPSAtRUlOVkFMOwogCQkJZ290byBnZXRfbWVtX29ial9mcm9tX2hhbmRsZV9mYWlsZWQ7CiAJ
CX0KKwkJLyoKKwkJICogVGhlIFRMQiBmbHVzaCBiZWxvdyB3YWxrcyB0aGUgd2hvbGUgYXJyYXks
IHNvIGV2ZXJ5IElEIGlzCisJCSAqIGNoZWNrZWQuIFRoZSBmaXJzdCBuX3N1Y2Nlc3Mgd2VyZSB1
bm1hcHBlZCBieSBhbiBlYXJsaWVyCisJCSAqIGNhbGwuCisJCSAqLworCQlpZiAoaSA8IGFyZ3Mt
Pm5fc3VjY2VzcykKKwkJCWNvbnRpbnVlOwogCQllcnIgPSBhbWRncHVfYW1ka2ZkX2dwdXZtX3Vu
bWFwX21lbW9yeV9mcm9tX2dwdSgKIAkJCXBlZXJfcGRkLT5kZXYtPmFkZXYsIChzdHJ1Y3Qga2dk
X21lbSAqKW1lbSwgcGVlcl9wZGQtPmRybV9wcml2KTsKIAkJaWYgKGVycikgewotLSAKMi40My4w
Cgo=
