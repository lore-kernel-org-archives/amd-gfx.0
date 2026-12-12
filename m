Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DAFA606A31A
	for <amd-gfx@archiver.kernel.org>; Sat, 12 Dec 2026 21:07:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=QsH9wMCM
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AA46F10F0D5;
	Sat, 12 Dec 2026 21:06:56 +0000 (UTC)
Received: from CY3PR05CU001.outbound.protection.outlook.com
 (mail-westcentralusazon11013062.outbound.protection.outlook.com
 [40.93.201.62])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BF57610F0D0
 for <amd-gfx@lists.freedesktop.org>; Sat, 12 Dec 2026 21:06:50 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=joZ/k0rWb0YKWHkXNX6Vuo2akLRZlneF5I7VSAj9GSeUBJJcFIJ9z5+TzC/SZMGcn1vO+EgD2Uh0xPWjlxiS/CQf0o21/PDSSXf/xq5lwN8n2/kxoL2AP7ULuYB1RJ725tzGYgPXIXE+0Qpf3Lpibu1e8islvURXuydXK831mu8iIsQMfKQK8gGh68db/DOpGBLT1HrVdFPq5idkQwxYr21OM/32U8a6KDdS5i+JFnvPaHnEXQnjlKdUcySd/ia5Ctm93dn/zVkz5obARNJL3FN6253SYsxBeN1T5y+ESG5zrTIwsi2EcJkIZZfsSzhg22ngr4/NaNgEoi7UYr/7KQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Z8n/T5/WUnuQWp1eqW3IsC12s+gfjMZ2S3rZogW/MX4=;
 b=uBnoEM3tvHo6ozVbYKKdKg5Rm58jRVHPTQ82z5tyfrHzpIHcrmMjCpFTPp/LA9cy95lRoCnN8umLv+FNzu4YpRl7TLtcJm5G8Ds/vBWCEVF+sBWoJuEv0i+ad/04W7b+OXcG1uU8CpR/3pYGdQ9WJ3mH6k2uI61O30ZRYAqz36jHRiVx11iOZn1HOXXZVEcjfrPQQShjFUfkcgRtzlSBps20WxJTUM95k0JO+MkxdDqVNuBmIkG3U7AddRkeTIdrWqAx0AtXuc8CHrjIqh0QYLtwRH8suZSabLOZg5fpy54NW7f6KNZRkL+0b67z0miiuzR0Z56gd6gmU7xSUHg2OQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Z8n/T5/WUnuQWp1eqW3IsC12s+gfjMZ2S3rZogW/MX4=;
 b=QsH9wMCMShAwMaDQYuahoVRu7hSz3epvOHOU6e5HhuXd3DhXHvXZ4MkTJueseTa9BCC6Ch8GsOs6dwscdaYT/tiViJDzSf5PhaR0xhRFZz1zCxp2Du3UFP3j17f5AeHUnYvXDeQw+nK/g/EI40DhhID3n+wDYYBYkFP95wlaVp8=
Received: from LV2PR12MB903269.namprd12.prod.outlook.com
 (2603:10b6:408:40f::22) by SJ1PR12MB6099.namprd12.prod.outlook.com
 (2603:10b6:a03:45e::13) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Sat, 12 Dec
 2026 21:06:31 +0000
Received: from LV2PR12MB903269.namprd12.prod.outlook.com
 ([fe80::29c8:652e:e2b0:4dd1]) by LV2PR12MB903269.namprd12.prod.outlook.com
 ([fe80::29c8:652e:e2b0:4dd1%4]) with mapi id 15.21.0688.013; Sat, 12 Dec 2026
 21:06:31 +0000
From: "Vallem, Praneeth" <Praneeth.Vallem@amd.com>
To: "amd-gfx@lists.freedesktop.org" <amd-gfx@lists.freedesktop.org>
CC: "Kuehling, Felix" <Felix.Kuehling@amd.com>, "Deucher, Alexander"
 <Alexander.Deucher@amd.com>, "Koenig, Christian" <Christian.Koenig@amd.com>,
 "Yang, Philip" <Philip.Yang@amd.com>, "Averineni, Sai Ankith"
 <SaiAnkith.Averineni@amd.com>
Subject: [PATCH v2 6/7] drm/amdkfd: reject VRAM or GTT together with DOORBELL
 or MMIO_REMAP
Thread-Topic: [PATCH v2 6/7] drm/amdkfd: reject VRAM or GTT together with
 DOORBELL or MMIO_REMAP
Thread-Index: AQHdinyogk7uLv4tmE2rSiLEdXb1rA==
Date: Sat, 12 Dec 2026 21:06:29 +0000
Message-ID: <0659e3e64ecbbd94ef138cceaffbeca98232ea94.1797109217.git.praneeth.vallem@amd.com>
References: <cover.1797109217.git.praneeth.vallem@amd.com>
In-Reply-To: <cover.1797109217.git.praneeth.vallem@amd.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: LV2PR12MB903269:EE_|SJ1PR12MB6099:EE_
x-ms-office365-filtering-correlation-id: e3778daf-aa68-424a-23a8-08df5893cbba
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|376014|1800799024|366016|23010399003|18002099003|22082099003|38070700021|10067099003|56012099006|261026121527099003|261028144727099003|261026140227099003|261102123227099003|261021121427099003|261009223027099003|261022105027099003|11063799006;
x-microsoft-antispam-message-info: rBdGqvrZL4ev7Uhp1o5FeM8ldGEOlvYRaGI6I8gymuVjyAl9Ir4JcyKrVuTPZH6jn3xHwLOsokseZk1zGf4+XIhs0WPaALaJ7tpwyOlJty8fiO9iDmhaipsaE1IWT6kvDk1+xtDHPStQe0MF9ghZL73o2yl9VxcPSp9jCZZ+rsJ3Ed6/bhOciFxe/1IfCKohiQw+ImhHFwwumEH/2V8rkPlNTHdbF2dHPjK9dbYhTXhtOrgwGmeGd+U9i9kHc85a8q+N7HFKKoXrFNAu2RyKkqUp6cWnMK0Dis9lBBgOD/4Nc5B3r6dEqqcwPQgHwaw12eJFXWVEh1eVV2zVYIuVzq1HxtTEl9FsTf/NU4O2DpHll99a+6ecOlja6yb9HQO3T7y32b7WYQpQgyCNIBR3fQillYnXHqsPNyQFSKHKYVCU6/hhvohWD+1kqXheyGYH6NdY60j2ib3Z7IE/l1ZDPUj3wBgP0kyX58HfNkLahuOv/0gDOiZ96VY9ep8H6WCxmBkayRqgpx3qpVbNvEZA/7svV7ZPI0hGGP641qpfqgZ9odaKMtUx5MbFJAGvCOcPXOXkEVO78nDc8c3PZxrvqQ9OZBbbPQX9F1FoFWvO02gTRR4ix/wtBQc7SZ7Qszdx4KUU414KyBfCC7LMX25Ps+DWFG8xobHApyefV9V95wWQ8ceDdzI32nf3NmKd3CaGcvY0w16pKOwznTuH30HEL0y5RXNbzdMfa8KeREhIVPw=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV2PR12MB903269.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(18002099003)(22082099003)(38070700021)(10067099003)(56012099006)(261026121527099003)(261028144727099003)(261026140227099003)(261102123227099003)(261021121427099003)(261009223027099003)(261022105027099003)(11063799006);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?dDNjVm5NQjQ2QThwYzZoNWxkZEo0SDlRTGFRQUpCMkpMM3FBMVhQRHMyQU55?=
 =?utf-8?B?YU9rS3ZLUXBVaEtoZFdZQjlXd2pNVDlkYmlYRTg5UWxoS3hXNCs2Z0ZOMnFN?=
 =?utf-8?B?MXgyaU02c3FCN2Y2RTQrQmM2N1A0bGhaWmZORm1KeEtqVkNvbHpRV3p0T0hI?=
 =?utf-8?B?bUl4MUJ3Y3NxWmZLZFhubUhHeGxQTUVwNXp0NFVqTXZoRnM1RDBHNjY5cnEx?=
 =?utf-8?B?cytUY2hlZXRHOGpFUUR6SXBQa1pBOGNJenp6WDhreXJzcEhqK3Z6bCtva1cy?=
 =?utf-8?B?UnNMOUlXcEZCWXFBVXp1MVdOV3R0Q2ppWXhXU2JOZ2p6ZDE0K3M4dmswMnlJ?=
 =?utf-8?B?MzA4WllzVytUTTFHcXVvcmJ0RkJ2dkVNdEhndGIzUGpYZ0hGRm1uVS9TVFRO?=
 =?utf-8?B?V01aRU1paGNFdjQ5RXhqWmRJVnpBeWZjTnhVTnZ1M1lxUDAweHMvRGhhY3dw?=
 =?utf-8?B?cU9HdmdodGNRMlhveDFDd0FTS3VmU0NNSjIrdGVkRzJrMUI4UTAwTVNUTmhG?=
 =?utf-8?B?cVV5cGtJRmZKYzByYkdoa1VXSVRuYXN4eWViME9NcTBpUHBZQVZVQlpkVjBk?=
 =?utf-8?B?Yk92a3dFMWZMamlqZjZ2SjZ4WHFTbm9zZGM2ZVg2a3ZVa0FaSHBoS0ZWaDF4?=
 =?utf-8?B?anVoTzN4VmRaZmVmNjdNaG9sVUJGVXFxOWYweWJJMU1DL01YMGMwenNablls?=
 =?utf-8?B?RVh5V2dPSWN0amRyRkhMZDFlNzhJT0lYRDc2c1ZDWUlBRkpYYUgwYm1nd2ZS?=
 =?utf-8?B?UXNoRXlwNlBwbGNjSWx3dktselp3OG1tZEkxVzhYVGY0T09Oakc4bktYRktG?=
 =?utf-8?B?Q2NwRzVseWU5bUZVY1U2TjVzeFFsOWVnSlVWYm0xZXpTaTRwUFgxeTBTK2xi?=
 =?utf-8?B?Vnd3OFJhUnhDMUpnSkl5ZURMSXZsRmtNa3k5Y1FNajJUSFg3akRYczQydmFr?=
 =?utf-8?B?b1dqVnJpb3R3dFowK2FqMTlWdFV0NVhCbWhTSUJ3YXJ1dFdwRUQxTnVvRW5P?=
 =?utf-8?B?U09BbTFpRUFGSW96UW9DMzFGQ1V2Yys5ZWNIc2JvcHlYZWxjdUNLKzFmclZQ?=
 =?utf-8?B?VHpNcFkxWUtKRXlrUzdqZDJWYjJPT0Q4T2R0amxvcCs5bkZUZGhHYWFFcUcx?=
 =?utf-8?B?TTM0UmlGTDYyeDRRQ282blNRanNuK3dwUXo0dE11MG5CaEdaRXorcWVjWEZK?=
 =?utf-8?B?R2Rza0V4UlFGTTVxQ3FnZW52SUswa2Zrc1ZGb3FhK3RtWXEvSTBIRmdQK3M1?=
 =?utf-8?B?RHg5V0hrQVorSnBzeit5RXhaYVNvRkJZWnNJTjJGVTBtNmJVOCtabW95QUlE?=
 =?utf-8?B?Z1JUT25zYnpsUHNRRi9RbUtGNFhHb1dhM0ZJS05KdGRSZ2RBa0RSazREd1ow?=
 =?utf-8?B?OGw5ZTczUUtYYXFPRzFhcDlWT2xkc21hUjczR2ExeVlDNDNVK2tVUHVJUzJh?=
 =?utf-8?B?SG43MmtaMmtzSm1TMTh6TzU4NXdIb1prdmlpRm55eXVSZ05oeWJrK05hUFZ5?=
 =?utf-8?B?WDlVQlFXeWRrZ3dhekNKbzFRcHV5VjczSktYUitNSXEzWkJnNmNESWJCZVBk?=
 =?utf-8?B?NjZ6TEZCS0hMSTVGVHVhdk9sRzNOVjIyd3hxa1VONzdsYnE2S0xUTkNpYitU?=
 =?utf-8?B?ZlJYcFhmWU1PbDR6bUVNRXZjZjc3dkdkaEZsMTFVdklDNjZlV1c4b1RWTXJj?=
 =?utf-8?B?WWJ6YkZrdVdpVEVVVmJxK2E4R3ZIczlZTHNOelJTVW4wT0NXcnVtSDVIbUgz?=
 =?utf-8?B?cHluK1FaUTNuQVgyMmpXTWhYbU5mTHhPL2pLc2phTTBOS2NIaHBCNUprN0F1?=
 =?utf-8?B?T3VzN3NycWFxRWsxSlVocy9FZDNkWHdob29KK01WWmFhbVVjY2NacGoxZytG?=
 =?utf-8?B?MHQ2MUc3aVF3RWZIZjIybTBqMGZKOWtDRCtBNDdTL0dhcE4zVERmQ2plRkdr?=
 =?utf-8?B?WVZYVEY4bnYrT0NyeFVNSjA5ckFkNjJuZVl0RnBjNHVKY2NDVGNvOEI4aDVx?=
 =?utf-8?B?RFlkazR0a3FFUTU5NGRySFBZa0JPQklvOHJCa2VFQkljUENETVRIWU5Fa2cr?=
 =?utf-8?B?VnhvMzhKWEw1TmpqSk1sa1RVNW9hVldndVFBcjFOcCtLZnkyOGk4eE1zaXlh?=
 =?utf-8?B?L0lUOEFHTWhWeEZFeVRtMDdwN0tpQWo0N1dzaU5oZlg0WFFJUHpBZ3pxT3NP?=
 =?utf-8?B?d3ZWU2Y3QzAwRFlSY0xoTGhJYVdEYzZhOTEvWUp3d2VyLzhMY3EycjBwNnhC?=
 =?utf-8?B?RG5WOFh6YitkbWl1bWpid2lZa04vdE9BajFmYXEzbWw0VXhnM1REc0RPb0FU?=
 =?utf-8?Q?+7Xil/BGfOszWI3Ehz?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LV2PR12MB903269.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e3778daf-aa68-424a-23a8-08df5893cbba
X-MS-Exchange-CrossTenant-originalarrivaltime: 12 Dec 2026 21:06:29.7159 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: VkHXxOkoA7rbrcY9MgPm8AX76YckxtOJ6V8ljFyIqVC5KYwfBkJXmgld2mHBX8Oq
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ1PR12MB6099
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

YW1kZ3B1X2FtZGtmZF9ncHV2bV9hbGxvY19tZW1vcnlfb2ZfZ3B1KCkgcGlja3MgdGhlIGRvbWFp
biBmcm9tIHRoZSBWUkFNCmFuZCBHVFQgZmxhZ3MgYmVmb3JlIGl0IGxvb2tzIGF0IERPT1JCRUxM
IGFuZCBNTUlPX1JFTUFQLCBzbwpBTExPQ19NRU1PUllfT0ZfR1BVIHdpdGggVlJBTSBvciBHVFQg
dG9nZXRoZXIgd2l0aCBET09SQkVMTCBvcgpNTUlPX1JFTUFQIGNyZWF0ZXMgYW4gb3JkaW5hcnkg
ZGV2aWNlIEJPIGluc3RlYWQgb2YgYW4gU0cgQk8gZm9yIHRoZQpkb29yYmVsbCBvciByZW1hcCBw
YWdlLiBUaGUgRE9PUkJFTEwgb3IgTU1JT19SRU1BUCBmbGFnIHN0YXlzIGluCmFsbG9jX2ZsYWdz
LCBzbyB0aGUgQk8gaXMgc3RpbGwgcGlubmVkIGluIEdUVCBhdCBhbGxvYyBhbmQgaGFuZGxlZCBh
cyBhCmRvb3JiZWxsIG9yIE1NSU8gQk8gYWZ0ZXJ3YXJkcy4gV2l0aCBHVFQgfCBNTUlPX1JFTUFQ
LCBmb3IgZXhhbXBsZSwgYQptYXBwaW5nIG9uIGEgcGVlciBHUFUgdGhhdCBjYW5ub3QgcmV1c2Ug
dGhlIERNQSBtYXBwaW5nIHRha2VzIHRoZSBkbWEtYnVmCnBhdGggb2Yga2ZkX21lbV9hdHRhY2go
KSwgYW5kIGtmZF9tZW1fYXR0YWNoX2RtYWJ1ZigpIHNldHMKQU1ER1BVX0dFTV9DUkVBVEVfUFJF
RU1QVElCTEUgb24gdGhlIHBpbm5lZCBCTy4KClVzZXIgc3BhY2UgbmV2ZXIgY29tYmluZXMgdGhl
c2UgZmxhZ3M6IHRoZSBydW50aW1lIGFsbG9jYXRlcyB0aGUKZG9vcmJlbGwgYW5kIHJlbWFwIHBh
Z2VzIHdpdGggRE9PUkJFTEwgb3IgTU1JT19SRU1BUCwgV1JJVEFCTEUgYW5kCkNPSEVSRU5UIG9u
bHkuIFJlamVjdCB0aGUgY29tYmluYXRpb24gd2l0aCAtRUlOVkFMLCBzbyB0aGF0IGEgRE9PUkJF
TEwgb3IKTU1JT19SRU1BUCBCTyBpcyBhbHdheXMgdGhlIFNHIEJPIHRoZSByZXN0IG9mIHRoZSBk
cml2ZXIgZXhwZWN0cy4KCkZpeGVzOiBiNDA4YTU0ODg0NmYgKCJkcm0vYW1ka2ZkOiBBZGQgc3Vw
cG9ydCBmb3IgZG9vcmJlbGwgQk9zIikKU2lnbmVkLW9mZi1ieTogUHJhbmVldGggVmFsbGVtIDxw
cmFuZWV0aC52YWxsZW1AYW1kLmNvbT4KLS0tCiBkcml2ZXJzL2dwdS9kcm0vYW1kL2FtZGdwdS9h
bWRncHVfYW1ka2ZkX2dwdXZtLmMgfCAxMCArKysrKysrKysrCiAxIGZpbGUgY2hhbmdlZCwgMTAg
aW5zZXJ0aW9ucygrKQoKZGlmZiAtLWdpdCBhL2RyaXZlcnMvZ3B1L2RybS9hbWQvYW1kZ3B1L2Ft
ZGdwdV9hbWRrZmRfZ3B1dm0uYyBiL2RyaXZlcnMvZ3B1L2RybS9hbWQvYW1kZ3B1L2FtZGdwdV9h
bWRrZmRfZ3B1dm0uYwppbmRleCA5YWUyYWM4ODA2NzEuLmUyMzI2NmNmN2QyOSAxMDA2NDQKLS0t
IGEvZHJpdmVycy9ncHUvZHJtL2FtZC9hbWRncHUvYW1kZ3B1X2FtZGtmZF9ncHV2bS5jCisrKyBi
L2RyaXZlcnMvZ3B1L2RybS9hbWQvYW1kZ3B1L2FtZGdwdV9hbWRrZmRfZ3B1dm0uYwpAQCAtMTc1
Myw2ICsxNzUzLDE2IEBAIGludCBhbWRncHVfYW1ka2ZkX2dwdXZtX2FsbG9jX21lbW9yeV9vZl9n
cHUoCiAJdTY0IGFsbG9jX2ZsYWdzOwogCWludCByZXQ7CiAKKwkvKiBET09SQkVMTCBhbmQgTU1J
T19SRU1BUCBCT3MgYXJlIFNHIEJPcyBpbiBHVFQgdGhhdCBhcmUgY3JlYXRlZAorCSAqIGJlbG93
OyB3aXRoIGEgZG9tYWluIGZsYWcgdGhleSB3b3VsZCBiZSBjcmVhdGVkIGFzIG9yZGluYXJ5IEJP
cworCSAqIHRoYXQgYXJlIHN0aWxsIHRyZWF0ZWQgYXMgZG9vcmJlbGwgb3IgTU1JTyBCT3MuCisJ
ICovCisJaWYgKChmbGFncyAmIChLRkRfSU9DX0FMTE9DX01FTV9GTEFHU19ET09SQkVMTCB8CisJ
CSAgICAgIEtGRF9JT0NfQUxMT0NfTUVNX0ZMQUdTX01NSU9fUkVNQVApKSAmJgorCSAgICAoZmxh
Z3MgJiAoS0ZEX0lPQ19BTExPQ19NRU1fRkxBR1NfVlJBTSB8CisJCSAgICAgIEtGRF9JT0NfQUxM
T0NfTUVNX0ZMQUdTX0dUVCkpKQorCQlyZXR1cm4gLUVJTlZBTDsKKwogCS8qCiAJICogQ2hlY2sg
b24gd2hpY2ggZG9tYWluIHRvIGFsbG9jYXRlIEJPCiAJICovCi0tIAoyLjQzLjAKCg==
