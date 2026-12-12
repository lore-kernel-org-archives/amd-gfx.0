Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 277BF606A31A
	for <amd-gfx@archiver.kernel.org>; Sat, 12 Dec 2026 21:07:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=sze+V5Ft
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 96D0810F0C6;
	Sat, 12 Dec 2026 21:06:55 +0000 (UTC)
Received: from CH4PR04CU002.outbound.protection.outlook.com
 (mail-northcentralusazon11013012.outbound.protection.outlook.com
 [40.107.201.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B42CD10F0C6
 for <amd-gfx@lists.freedesktop.org>; Sat, 12 Dec 2026 21:06:47 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=G3kVy3IBgX7eJidMQ+MFXmdiA7uZfN6crWkm6n7Pm/1s7phQ98BIW1KVP3JbEfyh5bD7DEu5kh2IrOxuZjZne/ju0U1AVdwgl7t7kUNoTVOCKnz4ULi5MVryysf8/7AFI2iVzvE0yRmrud5tBS2uMu191tJPqobOAPpQwued3rpyToCNseeGUAPf5hCBWKXd8dUxngQffi2MsEEBO4SDGEuJVZZZmC/2PXdP7lhwnRv2EiIEQU1dwkUAOhTzW1fdZjPSm+85H4mHbUEw6XyPFjNCrljxXTeU82KrTsa/im/jAPpoq1nVfRkyXNQA3FxI0mdDGwQvxZ/t+bmNMg9nwg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ROI2CxcYdYlSz2LiV6fn6NszNfKqNNrbajnRae6DTW0=;
 b=Az7eqfgnQGiQw6kcc1KcOepK0Ucm18jEDyFU1a3HgSaERcgQIdxcpHkfqgtaYOaECpzhRCidbQuThrPFeyuv//b1+t9mECCjcIpEvwK6acSf4pMHLJJ0tOl9k17S/TVLHxjRWIKMzBnkTdPFgDVhAOuw9cNfsjyn9YCIFAjxDtQAqH8DF2nU1XCwziaHOW38SyKnWVXPyx8f2gL65LAw282jF6cJ54xsV6LgGdURciXvY7/gbzgq8Hjxj8UFWgTcriQwsTt8tvOAjNoGvquCpJI2yEZXPKlBCRvRnBb4aMkj/tkL4yemdkzlu6KFX4Rodo/kGVDh4IFbj6DtsqJYaA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ROI2CxcYdYlSz2LiV6fn6NszNfKqNNrbajnRae6DTW0=;
 b=sze+V5FtvSMP6DN5Ctj/jYJ8kOTShlRwqYMMU5/mdQq5ISzd80Eo84mmWKdhnThNqAlzuBoqYjWT1p5XlKVIxG/XoDZXqoeKAjUS/Tn/CzrxMjTcVjqL/0Iw7RyyFvSaNht1+6dY6ImzaK8HrPPkju9dllAw/miJnHwL8RW31+0=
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
Subject: [PATCH v2 7/7] drm/amdkfd: DMA map an MMIO_REMAP BO on its own GPU too
Thread-Topic: [PATCH v2 7/7] drm/amdkfd: DMA map an MMIO_REMAP BO on its own
 GPU too
Thread-Index: AQHdinyoaegaOT4LR0iOvXry91YHWQ==
Date: Sat, 12 Dec 2026 21:06:29 +0000
Message-ID: <37f18c48720befcdcf775556060637a72731516e.1797109217.git.praneeth.vallem@amd.com>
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
x-ms-office365-filtering-correlation-id: e2018e72-d86e-4c1d-91b2-08df5893cbf1
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|376014|1800799024|366016|23010399003|18002099003|22082099003|38070700021|10067099003|56012099006|261026121527099003|261028144727099003|261026140227099003|261102123227099003|261021123027099003|261021121427099003|261009223027099003|261022105027099003|11063799006;
x-microsoft-antispam-message-info: PPhm1gsTbZ1rgAH2cjwihw9G7tiXjUj2FcN5XO5vlVPCQWiaPUEdAibSSMIlqwGijFXMtCh/clQxHo0xvEhJJqOjBBa0+fABoIrMQ9p2Za/rY4kAT3d962MeOiSN7o5XVpl+zcIC0LV+8HZonEw28OVkb6b3SCtli9dEGNs3xalGqNlmQWkIrUU//jpyersHZuh9p0KHq5xQEu+UWcyv46aALgRZ5xTI4iDF3vWYcL5WMEE+bbPjJ8Vb47ucLak1ozz71eRdUTaMxts8bBMYiNu8bXH7R5P/8YK9jZIbe0VJmKRCRKItpeZ7mlkRluREyE1e9fUnjqvhNm/J882S35cb+pgWw3ZqZJxvmZp3lr9n7uHcvJx0F/1Mo/1IXw7vlx3LZamQauWP1b+u0v9Ii/t7Q8GhK/AqPgczTo4x0p3FD16MOphcJqmwIXCvEvvhWnO5v7XjJ3t3CxyPH44yQ4zr5Ei+DtkTICvQbtcNlol9n92jZlp+Il2kG4cPWcRtP8bXot+J3vTrTIWx7vBzalvCKK3/RYdFJ9vRYgcuJTX6+pYb/aUVdA67N/OUB64wsIfacDUFQv3v2HN5+iLBK70ZNBrzBjGWOZr9qjvI6MWUMfIAsnCyoA7m65No5C27nIw3yVpyTFhdk5OuinkvWvPIqkOMZxYSgwneajyURHFWnCUVOyRGP9xL6DKBxX5sJEFHYkS0drqtrtnDB5vQBquS/kdg7G+D+44RXrIwVNM=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV2PR12MB903269.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(18002099003)(22082099003)(38070700021)(10067099003)(56012099006)(261026121527099003)(261028144727099003)(261026140227099003)(261102123227099003)(261021123027099003)(261021121427099003)(261009223027099003)(261022105027099003)(11063799006);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?RkN4L3M3ekpWcnIrTU83dTlITXNEaXFPNjVIKy9BREl4dUs1KzZTUHV2akJk?=
 =?utf-8?B?QkJmWTVQRjdLWVp5SVJVcDNoWUpDZ2srYWNVQjl2L0UveWRhZ1kyQTd2dTEz?=
 =?utf-8?B?YU5UdTlCRy9wVDZRVjlvU3JVcmFsYURpenNOTk9iSEpmb1luZUtqSklCSFBl?=
 =?utf-8?B?ZmlkSnhmcGQ1S2dxTFAyWTFXeEhOL1djbzVqZDlqN21VNllhZGQxV1E3a0t4?=
 =?utf-8?B?YnJ0VC9jRFp3b1BRNkhJa1JpcUZHdGl3VXgwbisyNTJJYW1BTE1VWkp6SXBT?=
 =?utf-8?B?eEwrNXBEdzJLbWJxSGQ1bWZCaWJnS0VrdFdENndveXUrbExDVHU2SUFnQXJE?=
 =?utf-8?B?U1d0RC9FRmFNSzVxeDRObTY5WGV5b1ptWUx1SE5BclpWZksxZjJPaldGZVFM?=
 =?utf-8?B?bEVlRWNkUm5tcGs5Z2RVTXBUdnFpem1yWXM5SzIrN0NoMTZsQS9HNjBuWDRG?=
 =?utf-8?B?UEtsMVRkRVYyR292SWJRekM2SThlcHZ3K3J5WW1rQ2pBRzdyOThOQkthaWQw?=
 =?utf-8?B?SXlLdStxTXlhbEhqNWJOWmc5anBBOG1HYnlRUUhBUy93M1FmRHVlbkIrTnJi?=
 =?utf-8?B?ekppc2tlU1BKeFpYSTFnYnIvS254bXkzMmRXUU91dldGeFFVVVFVVmN4c3hn?=
 =?utf-8?B?dGJhRmFkWkEzR2M0WkUyZUxDUHpab1BpRkFHZk1ja29RZ0JJVzZpNkF3QWk2?=
 =?utf-8?B?Y25aV0VnZXdxengvTGhkZWJ5S1FOWmZxcWNnZVd6aVdWY3gySU1qUS8yNEc5?=
 =?utf-8?B?cHpub3BxU3paakM0L1Q5SkVmaGF4TjJWK2pSRzFPa3ZvREt1bStXc0xBem5E?=
 =?utf-8?B?UGhYODJ3RngyZ0pMY3hMNzVUNHM4b0xGay8wZU44OTFrREdHV2t2WG03WkJ6?=
 =?utf-8?B?alhYQVlJQUUxeU9HZEFHSHhQbzRJekdzQTJJdUZJLy9rOUNrUDBDZUs4NUpM?=
 =?utf-8?B?TzZGNVVJT3N6RGQwUkdvL3VDODhDL01ETTgwZ3Rva1VzZVdBYXllTGI1V3BR?=
 =?utf-8?B?K1dzKzZPUmROVzBIcGhzZ1MyR2ZjdHY0RGliVjVQVTkzVkZocWJUMDd3VmJT?=
 =?utf-8?B?Sm9iYzdsNVREQys2RmNJdE1rWGx3MGprSGtMQTBjODg4QmlIZVQ3d3VDUytQ?=
 =?utf-8?B?TlM1R2M5MzYrN3JxVjRoeDVoTnJxSzdmaGNiWWQvNTgvV1BhMnFSUytwRytC?=
 =?utf-8?B?ckNVbmNnTENEMnVuSFd6dnJxWEtKN2I0RGRXN20wOXdheUFkY2Z3M3k5UXlm?=
 =?utf-8?B?NnlHTXhHTWM2THlYcElJZVRqOCtFRGttdnRzbXJ4TzF0VDhKOGhxeUNJTDFp?=
 =?utf-8?B?cWUrMTdNQ0Q1d2ZtMWNrT1FtclVHQ0xQK3g2eG5aMEg2K0Z2TVpGU2x1Zlhq?=
 =?utf-8?B?NEVDdk9ac09GRDFjSjFoSDlyWSt0ZEk4dzlmQ09WS0dwaU13NnJtYTFQNkxa?=
 =?utf-8?B?WEQweFRlc2NuZDFvUDFoaUhER3ZMRnNFcGZlT0pBM25YNTliRDJGZDVOV0xx?=
 =?utf-8?B?WEVZbDdyVGVpRU1KYk42Z1hKWk9DY2V1MXpMQ1ZsMmpRbmNNSmpWYjBkUjM4?=
 =?utf-8?B?c2JmWXYrTzk1L2lwbFVLSGV3bzJOdGt4VE9wdnVISHc4TFZjb2t2QzFXbEZY?=
 =?utf-8?B?d1lvblNmYzNtL2EvcTcwbjZaSUYrSGFISHI5V2pwODRaYnN2RnBIaUZ3aTI0?=
 =?utf-8?B?eFJiUkJqa1g1YXVBbWdYSkVZKzArZUorbGx0Ui9FYUxHc1RvTkxYT3VjYWJh?=
 =?utf-8?B?WGF4QnZCeVhkRitvYnp1QlIrK1BMN2c1ZmpZTmI0aGNySnFtM1ZNT0hDQUJR?=
 =?utf-8?B?YWU1SXhrcFVZQkwzZ0dDTXlFTWlCN1FJYVBLRmRjRFBiejNiTENlOU9acVNO?=
 =?utf-8?B?U3cxSmY2V0F3THJycnRMaHJaQ0pTQmVlRVprOVRuU2JocXdpWUszbTZ3L3M4?=
 =?utf-8?B?UzlWcm5QZ2g3VHhXY3pFdlU1K2ZqR2tvK08zTkt0T1pOTG00Y3JLQ3FDWnl1?=
 =?utf-8?B?OExWenF3aFJmSDV1U0d1dEt5M3pIU2h1WXBMQlNOSWlldFIxTlRWbVBZYlI0?=
 =?utf-8?B?OVlwU0xySlRiUy9XVjRuejJGako1RWVTN0tqY2dvK1hhZGUwVU5idy9BNUQw?=
 =?utf-8?B?MjNNN05WY0YzekF5VEtUVEgrVTFZRVgwM2JQMFhXc2w3LzcySThmV1hzN1Zp?=
 =?utf-8?B?ZS9Td1orYWJ3TEIwaWN5S21DM1dtSUR2S2ZqajF1a25nNjYwazRvTnBINnlU?=
 =?utf-8?B?SlBaYi9Eb2d3emJzVlIrbzVXS2ZwNFYxeC9xNjl6UWhicGY5S2h1ZThoRld4?=
 =?utf-8?Q?K09ap23ejvkF2RTx1i?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LV2PR12MB903269.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e2018e72-d86e-4c1d-91b2-08df5893cbf1
X-MS-Exchange-CrossTenant-originalarrivaltime: 12 Dec 2026 21:06:30.0040 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: P/gDVPgK7A59moyHhMHrxJ/hKZPb7gbw5Bz58HRa26dJZN/Xf2FDBCJCJ30QYHia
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

a2ZkX21lbV9hdHRhY2goKSBrZWVwcyBhbiBNTUlPX1JFTUFQIEJPIG9uIGl0cyBvd24gR1BVIG91
dCBvZiB0aGUKImxvY2FsIEdQVSIgY29uZGl0aW9uIHNvIHRoYXQgaXQgdGFrZXMgdGhlIEtGRF9N
RU1fQVRUX1NHIHBhdGgsIHdoaWNoCkRNQSBtYXBzIHRoZSByZW1hcCBwYWdlIHdpdGggZG1hX21h
cF9yZXNvdXJjZSgpLiBrZmRfbWVtX2RtYW1hcF9zZ19ibygpCmRvY3VtZW50cyB3aHk6IEdQVSBh
Y2Nlc3MgdG8gTU1JTyBnb2VzIHRocm91Z2ggdGhlIFBDSWUgcm9vdCBjb21wbGV4LApzbyBpdCBu
ZWVkcyBhIERNQSBtYXBwaW5nIHdoZXRoZXIgb3Igbm90IHRoZSBHUFUgb3ducyB0aGUgcGFnZS4g
VGhlIEdUVApyZXVzZSBjb25kaXRpb24gYWRkZWQgbGF0ZXIgbWF0Y2hlcyBmaXJzdCwgdGhvdWdo
OiBLRkQgYWxsb2NhdGVzCk1NSU9fUkVNQVAgQk9zIGluIHRoZSBHVFQgZG9tYWluIGFuZCByZXVz
ZV9kbWFtYXAoYWRldiwgYWRldikgaXMgYWx3YXlzCnRydWUsIHNvIHRoZSBCTyBpcyBhdHRhY2hl
ZCBhcyBLRkRfTUVNX0FUVF9TSEFSRUQgYW5kIHRoZSBHUFUgcGFnZSB0YWJsZQpnZXRzIHRoZSB1
bm1hcHBlZCBwaHlzaWNhbCBhZGRyZXNzIG9mIHRoZSByZW1hcCBwYWdlIGZyb20KY3JlYXRlX3Nn
X3RhYmxlKCkuIFRoZSBzYW1lIGhhcHBlbnMgb24gYSBwZWVyIEdQVSBpbiB0aGUgc2FtZSBJT01N
VQpncm91cCBvciB3aXRoIFJBTSBkaXJlY3RseSBtYXBwZWQuIFRoZSBST0NtIHJ1bnRpbWUgbWFw
cyB0aGUgSERQIGZsdXNoCnBhZ2Ugb2YgZWFjaCBHUFUgb24gdGhhdCBHUFUgKGFuZCBvbiBpdHMg
cGVlcnMpIGluIGV2ZXJ5IHByb2Nlc3MsIG9uCkdQVXMgdGhhdCBoYXZlIGEgcmVtYXAgcGFnZS4K
CldpdGggdGhlIElPTU1VIGluIHRyYW5zbGF0ZWQgbW9kZSB0aGUgR1BVIHRoZW4gYWNjZXNzZXMg
YW4gYWRkcmVzcyB0aGF0CnRoZSBJT01NVSBkb2VzIG5vdCBtYXAgdG8gdGhlIHJlbWFwIHBhZ2Us
IHNvIEhEUCBmbHVzaGVzIHRocm91Z2ggaXQgY2FuCmZhdWx0IG9yIGhhdmUgbm8gZWZmZWN0LiBU
aGlzIGZvbGxvd3MgZnJvbSB0aGUgY29kZSBhbmQgdGhlIGNvbW1lbnQ7IGl0CmhhcyBub3QgYmVl
biBydW4gd2l0aCBhIHRyYW5zbGF0aW5nIElPTU1VLgoKS2VlcCBNTUlPX1JFTUFQIEJPcyBvdXQg
b2YgdGhlIEdUVCByZXVzZSBjb25kaXRpb24sIGFzIHRoZSBmaXJzdApjb25kaXRpb24gYWxyZWFk
eSBkb2VzLCBzbyB0aGV5IGFsd2F5cyB0YWtlIHRoZSBLRkRfTUVNX0FUVF9TRyBwYXRoLgpUaGUg
RE1BIG1hcHBpbmcgQk8gb2YgdGhhdCBwYXRoIGlzIGNyZWF0ZWQgd2l0aG91dCB0aGUgY2FjaGlu
ZyBmbGFncwpvZiB0aGUgb3JpZ2luYWwgQk8sIHdoaWNoIHdvdWxkIG1ha2UgdGhlIG93bi1HUFUg
cmVtYXAgcGFnZSBNVFlQRV9OQwppbnN0ZWFkIG9mIE1UWVBFX1VDIG9uIEdDIDkuMCB0byA5LjQu
MiwgMTAgYW5kIDExICh0aGUgcnVudGltZQphbGxvY2F0ZXMgaXQgQ09IRVJFTlQpLCBzbyBsZXQg
Y3JlYXRlX2RtYW1hcF9zZ19ibygpIGNvcHkgQ09IRVJFTlQsCkVYVF9DT0hFUkVOVCBhbmQgVU5D
QUNIRUQgZnJvbSBhbiBNTUlPX1JFTUFQIEJPLiBUaGlzIGFsc28gbWFwcyB0aGUKcmVtYXAgcGFn
ZSBvZiBhIHBlZXIgdGhhdCBkb2VzIG5vdCBzaGFyZSB0aGUgRE1BIG1hcHBpbmcgYXMgTVRZUEVf
VUMKaW5zdGVhZCBvZiBNVFlQRV9OQyBvbiB0aG9zZSBHUFVzLiBXaXRob3V0IElPTU1VIHRyYW5z
bGF0aW9uCmRtYV9tYXBfcmVzb3VyY2UoKSByZXR1cm5zIHRoZSBzYW1lIGFkZHJlc3MsIHNvIHRo
ZSBwYWdlIHRhYmxlIGVudHJ5Cm9mIHRoZSBvd24tR1BVIG1hcHBpbmcgc3RheXMgdGhlIHNhbWU7
IHRoZSBhdHRhY2htZW50IG5vdyBoYXMgaXRzIG93bgpTRyBCTyBhbmQgRE1BIG1hcHBpbmcuCgpB
IERPT1JCRUxMIG9yIE1NSU9fUkVNQVAgQk8gaXMgYWx3YXlzIGFuIFNHIEJPIHNpbmNlIHRoZSBw
cmV2aW91cwpwYXRjaCwgc28gYW4gTU1JT19SRU1BUCBCTyB0aGF0IGlzIGV4Y2x1ZGVkIGhlcmUg
dGFrZXMgdGhlCktGRF9NRU1fQVRUX1NHIHBhdGggYW5kIG5ldmVyIHRoZSBkbWEtYnVmIHBhdGgu
CgpGaXhlczogNWQ0NGE3NjZmNzBkICgiZHJtL2FtZGtmZDogU2hhcmUgdGhlIG9yaWdpbmFsIEJP
IGZvciBHVFQgbWFwcGluZyIpCkNvLWRldmVsb3BlZC1ieTogU2FpIEFua2l0aCBBdmVyaW5lbmkg
PFNhaUFua2l0aC5BdmVyaW5lbmlAYW1kLmNvbT4KU2lnbmVkLW9mZi1ieTogU2FpIEFua2l0aCBB
dmVyaW5lbmkgPFNhaUFua2l0aC5BdmVyaW5lbmlAYW1kLmNvbT4KU2lnbmVkLW9mZi1ieTogUHJh
bmVldGggVmFsbGVtIDxwcmFuZWV0aC52YWxsZW1AYW1kLmNvbT4KLS0tCiAuLi4vZ3B1L2RybS9h
bWQvYW1kZ3B1L2FtZGdwdV9hbWRrZmRfZ3B1dm0uYyAgIHwgMTggKysrKysrKysrKysrKysrLS0t
CiAxIGZpbGUgY2hhbmdlZCwgMTUgaW5zZXJ0aW9ucygrKSwgMyBkZWxldGlvbnMoLSkKCmRpZmYg
LS1naXQgYS9kcml2ZXJzL2dwdS9kcm0vYW1kL2FtZGdwdS9hbWRncHVfYW1ka2ZkX2dwdXZtLmMg
Yi9kcml2ZXJzL2dwdS9kcm0vYW1kL2FtZGdwdS9hbWRncHVfYW1ka2ZkX2dwdXZtLmMKaW5kZXgg
ZTIzMjY2Y2Y3ZDI5Li5mNWViZWUzMjZkZWYgMTAwNjQ0Ci0tLSBhL2RyaXZlcnMvZ3B1L2RybS9h
bWQvYW1kZ3B1L2FtZGdwdV9hbWRrZmRfZ3B1dm0uYworKysgYi9kcml2ZXJzL2dwdS9kcm0vYW1k
L2FtZGdwdS9hbWRncHVfYW1ka2ZkX2dwdXZtLmMKQEAgLTM1Myw2ICszNTMsMTMgQEAgY3JlYXRl
X2RtYW1hcF9zZ19ibyhzdHJ1Y3QgYW1kZ3B1X2RldmljZSAqYWRldiwKIAlpZiAobWVtLT5hbGxv
Y19mbGFncyAmIEtGRF9JT0NfQUxMT0NfTUVNX0ZMQUdTX1VTRVJQVFIpCiAJCWZsYWdzIHw9IG1l
bS0+Ym8tPmZsYWdzICYgKEFNREdQVV9HRU1fQ1JFQVRFX0NPSEVSRU5UIHwKIAkJCQkJQU1ER1BV
X0dFTV9DUkVBVEVfVU5DQUNIRUQpOworCS8qIFRoZSBNTUlPIHJlbWFwIHBhZ2UgaG9sZHMgcmVn
aXN0ZXJzOiBrZWVwIHRoZSBjYWNoaW5nIGZsYWdzIHRoZQorCSAqIHJ1bnRpbWUgYXNrZWQgZm9y
LCB0aGV5IHNlbGVjdCB0aGUgTVRZUEUgb2YgdGhlIG1hcHBpbmcuCisJICovCisJaWYgKG1lbS0+
YWxsb2NfZmxhZ3MgJiBLRkRfSU9DX0FMTE9DX01FTV9GTEFHU19NTUlPX1JFTUFQKQorCQlmbGFn
cyB8PSBtZW0tPmJvLT5mbGFncyAmIChBTURHUFVfR0VNX0NSRUFURV9DT0hFUkVOVCB8CisJCQkJ
CSAgIEFNREdQVV9HRU1fQ1JFQVRFX0VYVF9DT0hFUkVOVCB8CisJCQkJCSAgIEFNREdQVV9HRU1f
Q1JFQVRFX1VOQ0FDSEVEKTsKIAogCXJldCA9IGFtZGdwdV9nZW1fb2JqZWN0X2NyZWF0ZShhZGV2
LCBtZW0tPmJvLT50Ym8uYmFzZS5zaXplLCAxLAogCQkJQU1ER1BVX0dFTV9ET01BSU5fQ1BVLCBB
TURHUFVfR0VNX0NSRUFURV9QUkVFTVBUSUJMRSB8IGZsYWdzLApAQCAtOTI3LDExICs5MzQsMTYg
QEAgc3RhdGljIGludCBrZmRfbWVtX2F0dGFjaChzdHJ1Y3QgYW1kZ3B1X2RldmljZSAqYWRldiwg
c3RydWN0IGtnZF9tZW0gKm1lbSwKIAogCQlpZiAoKGFkZXYgPT0gYm9fYWRldiAmJiAhKG1lbS0+
YWxsb2NfZmxhZ3MgJiBLRkRfSU9DX0FMTE9DX01FTV9GTEFHU19NTUlPX1JFTUFQKSkgfHwKIAkJ
ICAgIChhbWRncHVfdHRtX3R0X2dldF91c2VybW0obWVtLT5iby0+dGJvLnR0bSkgJiYgcmV1c2Vf
ZG1hbWFwKGFkZXYsIGJvX2FkZXYpKSB8fAotCQkgICAgKG1lbS0+ZG9tYWluID09IEFNREdQVV9H
RU1fRE9NQUlOX0dUVCAmJiByZXVzZV9kbWFtYXAoYWRldiwgYm9fYWRldikpIHx8CisJCSAgICAo
bWVtLT5kb21haW4gPT0gQU1ER1BVX0dFTV9ET01BSU5fR1RUICYmCisJCSAgICAgIShtZW0tPmFs
bG9jX2ZsYWdzICYgS0ZEX0lPQ19BTExPQ19NRU1fRkxBR1NfTU1JT19SRU1BUCkgJiYKKwkJICAg
ICByZXVzZV9kbWFtYXAoYWRldiwgYm9fYWRldikpIHx8CiAJCSAgICBzYW1lX2hpdmUpIHsKIAkJ
CS8qIE1hcHBpbmdzIG9uIHRoZSBsb2NhbCBHUFUsIG9yIFZSQU0gbWFwcGluZ3MgaW4gdGhlCi0J
CQkgKiBsb2NhbCBoaXZlLCBvciB1c2VycHRyLCBvciBHVFQgbWFwcGluZyBjYW4gcmV1c2UgZG1h
IG1hcAotCQkJICogYWRkcmVzcyBzcGFjZSBzaGFyZSB0aGUgb3JpZ2luYWwgQk8KKwkJCSAqIGxv
Y2FsIGhpdmUsIG9yIHVzZXJwdHIgb3IgR1RUIG1hcHBpbmdzIHRoYXQgY2FuIHJldXNlIHRoZQor
CQkJICogRE1BIG1hcHBpbmcgc2hhcmUgdGhlIG9yaWdpbmFsIEJPLiBNTUlPX1JFTUFQIEJPcwor
CQkJICogbmV2ZXIgc2hhcmUgaXQ6IHRoZWlyIFNHIHRhYmxlIGhvbGRzIHRoZSBidXMgYWRkcmVz
cworCQkJICogb2YgdGhlIHJlbWFwIHBhZ2UsIHdoaWNoIG11c3QgYmUgRE1BIG1hcHBlZCBmb3Ig
ZXZlcnkKKwkJCSAqIEdQVSBpbmNsdWRpbmcgdGhlIG93bmVyLCBzZWUga2ZkX21lbV9kbWFtYXBf
c2dfYm8oKS4KIAkJCSAqLwogCQkJYXR0YWNobWVudFtpXS0+dHlwZSA9IEtGRF9NRU1fQVRUX1NI
QVJFRDsKIAkJCWJvW2ldID0gbWVtLT5ibzsKLS0gCjIuNDMuMAoK
