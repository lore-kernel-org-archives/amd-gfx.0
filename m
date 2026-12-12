Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53272606A31A
	for <amd-gfx@archiver.kernel.org>; Sat, 12 Dec 2026 21:06:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=u3akuZRh
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E356610F0C5;
	Sat, 12 Dec 2026 21:06:41 +0000 (UTC)
Received: from CY3PR05CU001.outbound.protection.outlook.com
 (mail-westcentralusazon11013062.outbound.protection.outlook.com
 [40.93.201.62])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4DDF410F0C5
 for <amd-gfx@lists.freedesktop.org>; Sat, 12 Dec 2026 21:06:35 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KGJgcYEdMxioZ2VBUsTgOQ2J+3/FlwQ66dxLiaIPyIfmp12MVWEsQzcW7hngcNYWtzjZH3+7Bn85kU3py+EGkVfJEKRIPitMahAjgXomvpvZfgEBLu4sJOGIIwlbdznlj9BQyJlTsPYfa5SXEVuQnLO+agOO2FNG3/03u7d6CtBFDuaZYfgbeprpgSsoKY2XiKUs4/dtDHg1LFxr4l1hinHGxZ1w3Z30clHnxJyodN/UPxdDaGK1ZMhw4PN3/vfRPev99glJGF4iYmiRWzfy+ZpEYIcLeqDc1CrZBoKetbAsTH8P6TqXBX0jZQfRenMxwbdsaXhLIP9GVb2YQZRQLQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=R1JBIpPWrF+xL95/ykgXAsIlFJE0246BxyL55QDOfw4=;
 b=hk3MYA/mLVl6KNSDZCCPewNSS0fQKDiNIYhFL/RF/pDXKfFK0cQQsCpWnEI6MmsTsJgl9+fN44dXKaaVxYUXI6+33xWgoIby0GbfuWkapzF83TPR0OKmFi0SUIkfsUno0Qyoxcd0FTXqSO3KhzQV5s+5B+T+XwSWSLCzKDhTXY9E1FygDuDVd41+ttDFCCozu3fs9uo6s6JJR/cuA8TpIWOjd+dZ/xFeojuVYiC3OINoCB9vS68wKPEulY+7J0gH1ie5o9DFzfdjQRGyIE6cbXlKltvPZfSZzkujR0Z6/14Hn5xmKlyRqqhQkmqfmNcvbWWdxnNGKmbjF+9rymM/DA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=R1JBIpPWrF+xL95/ykgXAsIlFJE0246BxyL55QDOfw4=;
 b=u3akuZRhlaFXw2H5+qYyN4+FoUj1T3eJRSr2R3/Dn3lk5YpO5JzkeLBvalin1MhqeDL18vHp1KLb2QBd7zrMk4oxzKUg5K1vvchEgHXMubDdJNDp+RNyxSW550QpSGOhblF0mrrYAAakrAkiTTqx0TJMlsoPF4rAJGDejMRZd6s=
Received: from LV2PR12MB903269.namprd12.prod.outlook.com
 (2603:10b6:408:40f::22) by SJ1PR12MB6099.namprd12.prod.outlook.com
 (2603:10b6:a03:45e::13) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Sat, 12 Dec
 2026 21:06:30 +0000
Received: from LV2PR12MB903269.namprd12.prod.outlook.com
 ([fe80::29c8:652e:e2b0:4dd1]) by LV2PR12MB903269.namprd12.prod.outlook.com
 ([fe80::29c8:652e:e2b0:4dd1%4]) with mapi id 15.21.0688.013; Sat, 12 Dec 2026
 21:06:30 +0000
From: "Vallem, Praneeth" <Praneeth.Vallem@amd.com>
To: "amd-gfx@lists.freedesktop.org" <amd-gfx@lists.freedesktop.org>
CC: "Kuehling, Felix" <Felix.Kuehling@amd.com>, "Deucher, Alexander"
 <Alexander.Deucher@amd.com>, "Koenig, Christian" <Christian.Koenig@amd.com>,
 "Yang, Philip" <Philip.Yang@amd.com>, "Averineni, Sai Ankith"
 <SaiAnkith.Averineni@amd.com>
Subject: [PATCH v2 4/7] drm/amdkfd: reject AQL_QUEUE_MEM for DOORBELL and
 MMIO_REMAP BOs
Thread-Topic: [PATCH v2 4/7] drm/amdkfd: reject AQL_QUEUE_MEM for DOORBELL and
 MMIO_REMAP BOs
Thread-Index: AQHdinyoihTwZLcW8kGec0n7zfrhqw==
Date: Sat, 12 Dec 2026 21:06:29 +0000
Message-ID: <b485001d21f2037996feb0c054c983b3e13d3698.1797109217.git.praneeth.vallem@amd.com>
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
x-ms-office365-filtering-correlation-id: 13ff6edb-30ee-40e5-19d5-08df5893cb49
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|376014|1800799024|366016|23010399003|18002099003|22082099003|38070700021|10067099003|56012099006|261026121527099003|261028144727099003|261026140227099003|261102123227099003|261021123027099003|261021121427099003|261021135927099003|261022075727099003|261009221227099003|261009223027099003|261022105027099003|11063799006;
x-microsoft-antispam-message-info: gih/OCPQD9lBxDjCxN6RuHmXOZaZUsWL9z6Hn1+JMps1x9iZai3dkXSf6sG3Pz5z212kMclEoDGM6MJ9Fi44HSeAVI7/f55t625MrhKvBgexvkIXUjecok2gc4qIJSffK5HZEPrQyMYEKSHiTL8Tmlb+zXTfHvd8qQRLsIZkBGUWgbEYwf4bDy+tSygcplSZAVp176DYK8ATdOLYUKfVQYJ5+g5GyWuaw1pdhl3H7aVITyTt1xCclYDAdFTQJ8ymNfowy+Dq54TdGV32/oNL0hKva3jrhN75mhSjSrMD1XWfaphUyOFZ8xk76y1diwoRSv/MoLUvuoS4a8eCOtOvkbd/HJ35sKskIsBMqUn3Kq+/bhDbWeZTzKbriTZzETzzzSo0sP3W1IW6+caFA5p3od6ziswMAvs2pG3rHzLQz7iFY5brGj49CVJQH17h0QT46NRQueQN5LCqh5McOnZCHvV8Br/jMKsjzJoTLOt/rLsXTV+A9eoAHKw/hKCtMrnp+wPuxyoiKWI52WTOQ8BZpUuc+kh+vD0nyuAg7hH5NRI1Tp93dim94/1bIDvMaHdLzBkRpDWAf+Y7QYTESp6uMR4NwAenuF7ERRzP3tuHpo1I57nK20uRWjhGYlkj8gK3/jFLDMWFPhWXa1TQADKFkrCxPugXlT7kykXlT2KxSAP4F+dz8QywKO5QGh1cpXaax7yKwflc/LxVuF0Cq2UEqPJE8+0hZwixVWviMYTWAfM=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV2PR12MB903269.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(18002099003)(22082099003)(38070700021)(10067099003)(56012099006)(261026121527099003)(261028144727099003)(261026140227099003)(261102123227099003)(261021123027099003)(261021121427099003)(261021135927099003)(261022075727099003)(261009221227099003)(261009223027099003)(261022105027099003)(11063799006);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?a2FwWGlEMmFhT1Ivc1FLZ1I2SkNSTktka2t4a2VjcEFYYWlmN0l0MVlyYURY?=
 =?utf-8?B?M0ZjYzhnS1hOQlNMUThXSkZHSlpIMERoaHZJRHNCVEM2TlRBeFhXQk55T1VC?=
 =?utf-8?B?RjdMeDk0anowK0Y2N3VaWDRnRHk5SUdUdHhBUm9DOHNxRVNtdVlyRjZvbk1S?=
 =?utf-8?B?cWF5NEwxR1d2N0RPeWd6Y1VIb2N2T2tRRUI1QjdYdlZpNncxeERLVjZXRFFr?=
 =?utf-8?B?eXZhTUFqbDNua0t4NzZWKzNHTmQxdEdIU1MxWmJLSDBxUjhEUDdYckRCd25q?=
 =?utf-8?B?bGZEOUlBMGRheGk1VUtpLy93TlIrRWMvb0hKRTdVd0kwRXhndkF1Mk04am4y?=
 =?utf-8?B?SU5JcllZTnc0Q1RXeHlTNWNSaGlialAyS3BpU3JvNmJzdStvMzFDMGtPcysv?=
 =?utf-8?B?bEQwQ1htb1V5Z2Njc1kySXVSRmdac2t5TTl4VWp0OEJkSjZtY1RuQVJZNFg0?=
 =?utf-8?B?ZmJHY256MkFnRzlJN2pzUEZibkxMSU5MYXBSNE9zKzhnajNUMmdmWHo2RXlD?=
 =?utf-8?B?LzMxdzdJc0JuSDlpbzZ5WElCUTR0WkFvWVBuQTYwNHJORTg5Q0pzK2RUcWpC?=
 =?utf-8?B?RldBUDVkeXpxcU84MGdYb1RETVBrak1yTG9Qc1REak11VzFFWjJ1MHM4UTQ0?=
 =?utf-8?B?dStSZzE2djNCb1JZdktMWEg4aDRpMWE1UWFsQjJ2aVA1L1Y4MkhTSXltem8z?=
 =?utf-8?B?RTJoK1Z0VWpaKzRMNXVQZGpCcGorUk5RR3k3VmI4S090YWNDR0dKT1BoNHVN?=
 =?utf-8?B?YzlvM1M2bUN1MDRzdlZiZzlFem4vOVNkbmNBMGwxZUdjOWVPOVZtMlk5K2tU?=
 =?utf-8?B?WTZ6WEpnS211Zlk2UlcxaGhEeStGQlpJME1md3AyUDFCa1pKcStLeFhDZDBv?=
 =?utf-8?B?V01kQkpyMU9MZGhWYlNEVEJxY05uUk5lRXFjNmZDRjllN0JqRm5uZTdtOUk0?=
 =?utf-8?B?UDVWeGVrMjUyRUxQSDd0RGdVNENCSVA1alBPNE1Fb0dDd0g0L3ZLY1Blemt6?=
 =?utf-8?B?V2IrSnU5WXVqVFdob3JjMmJYZ1FwRXNlSXdQQ0JGUFM4V1hiS21aM0xsdkZN?=
 =?utf-8?B?cEZMTFhJNHNoSjUzRHdMaFFTbURzUFBteFBFNXBwNDkvUWh6Y1hQWWpTNUNZ?=
 =?utf-8?B?Y3lNWmFpS2RPRCtKWklmYUVUTjNnRCs1R1VnWXVwVVl3Ujk1YlNpOW1pZXVv?=
 =?utf-8?B?S21VN1BjVWIyZ3BKakE0YnltWHF6d1Y4N3FURk1Xb1NtYnNCaitxV0VSU0ZQ?=
 =?utf-8?B?c2ZGaC9lVzhTalM1RTN1ck1zcTYwUUl2Q2lDT1A4alE4eHRxTTlXRk1TVkRI?=
 =?utf-8?B?SWpiWm5pSnhkNGUrdHVPdTJZNVJxRkNVNXIyRlpSM3NVWDByM1hKVlVZRFJq?=
 =?utf-8?B?VkRRZVFuK29PYXVYSWN6MGlEWEdDcnFMaS9raFdBQmdnTWJidUtlMWNSbGtl?=
 =?utf-8?B?QU53TmF2ckgvd0dKbXZmVk9DTytBcHh3WGZxc0p3bXRYeXFVYytRWXdHVi9H?=
 =?utf-8?B?NjIweWtuNTNCNVJUQmdWY1VIWUcwVi9zb1pZL3dqZjFSclU5L0VoS1BLeG9y?=
 =?utf-8?B?V0cySFZpNmQ2RzFWa0JVTXprN2hVMG1IYjVtN1laNlhoWFZGL0pVODRXQUZM?=
 =?utf-8?B?cEdNQlRORlBkVDVFbG4renhGajBCaVNDbGdRUGpPMTRhWXhiNjRXTmxkZ1dB?=
 =?utf-8?B?aFE1bG9IRW1CQXR4bE9rZ2VyV1NyZG9uZitLNWNVaFJWcWZjcWtmdUYwNWE3?=
 =?utf-8?B?dzFrc2c0dUVKWkpNSU5yV3J5ZVhqTGw2a1k4YzVzTGJzM21ISXNnZnFaRGlO?=
 =?utf-8?B?dXh1UzZIZVVBaFd3VURiUGVVTnBqR3VVeTViZXdOVG1LUGdVQm51YmhuY25j?=
 =?utf-8?B?anllVDNFMXNoSDF3alNyNEhZOGRYTUJHTEtYdTZ6YzgrRU9nR3BZRExvN2VS?=
 =?utf-8?B?bmNjMDJXTjBJLy9LYkVGMXdvMU9TeU1DaktyT01uN3Nyb2dobEhraHdEYlA3?=
 =?utf-8?B?STFpVGZJRWoyYjduZWlJd2ZEK3lzVkpwbG9qMXRZWERGMzZ6NE11SjZEMmd0?=
 =?utf-8?B?OG9CNFRmTjM1d244YjRZbGM1SkpjeWJtZFBIbzdRMjhwaWhHWVF0cEZkVE5I?=
 =?utf-8?B?U3I4RmNXcml5U0VwbGtlNkhWZ2xYN3lJQk55ZUhUNnVONDZGclZxVDdxWXJD?=
 =?utf-8?B?Q1VWL0R6RWh0WGlKYkpTQkdEMk1Qdm1tck8vREU4eFBvU05HbzlwMDNPYWdh?=
 =?utf-8?B?K04wdnBoZCtLcFpKVGdDaEpzWlpNK0lQbE5qanB3MERQd3lnV3hvUXRIejhD?=
 =?utf-8?Q?enaaOuZnwPpyoRbcsC?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LV2PR12MB903269.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 13ff6edb-30ee-40e5-19d5-08df5893cb49
X-MS-Exchange-CrossTenant-originalarrivaltime: 12 Dec 2026 21:06:29.1579 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: +5RQYzurKoFcOSf1sQYW01DGOvcvwsuDETOv1V3EIEn8UieXG4WfJlXGQf7+6xSL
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

YW1kZ3B1X2FtZGtmZF9ncHV2bV9hbGxvY19tZW1vcnlfb2ZfZ3B1KCkgYnVpbGRzIHRoZSBTRyB0
YWJsZSBvZiBhCkRPT1JCRUxMIG9yIE1NSU9fUkVNQVAgQk8gZnJvbSB0aGUgZnVsbCByZXF1ZXN0
ZWQgc2l6ZSwgdGhlbiBoYWx2ZXMgdGhlCnNpemUgZm9yIEFRTF9RVUVVRV9NRU0gYmVmb3JlIGl0
IGNyZWF0ZXMgdGhlIEJPLiBXaXRoIERPT1JCRUxMIHwKQVFMX1FVRVVFX01FTSBhbmQgdGhlIHR3
by1wYWdlIGRvb3JiZWxsIHNsaWNlLCB0aGUgQk8gaGFzIG9uZSBwYWdlIGFuZAppdHMgU0cgdGFi
bGUgdHdvLiBQaW5uaW5nIGl0IGF0IGFsbG9jIG1ha2VzCmRybV9wcmltZV9zZ190b19kbWFfYWRk
cl9hcnJheSgpIGZpbmQgbW9yZSBTRyBwYWdlcyB0aGFuIHRoZSBCTydzIERNQQphZGRyZXNzIGFy
cmF5IGhvbGRzOiBpdCBmaWxscyB0aGUgYXJyYXksIHdhcm5zIGFuZCByZXR1cm5zIGFuIGVycm9y
CnRoYXQgdGhlIGJpbmQgaWdub3Jlcy4gVGhlIGlvY3RsIHN0aWxsIHJldHVybnMgMCwgd2l0aCBh
IEJPIHRoYXQgY292ZXJzCm9ubHkgaGFsZiBvZiB0aGUgcHJvY2VzcyBkb29yYmVsbHMuIEFueSBw
cm9jZXNzIHRoYXQgY2FuIG9wZW4gL2Rldi9rZmQKY2FuIGRvIHRoaXMsIGFuZCB3aXRoIHBhbmlj
X29uX3dhcm49MSBpdCB0YWtlcyB0aGUgbWFjaGluZSBkb3duLiBBCnJlcHJvZHVjZXIgdGhhdCBh
bGxvY2F0ZXMgRE9PUkJFTEwgfCBBUUxfUVVFVUVfTUVNIHdpdGggdGhlIGRvb3JiZWxsCnNsaWNl
IHNpemUgZ2l2ZXM6CgogIFdBUk5JTkc6IGRyaXZlcnMvZ3B1L2RybS9kcm1fcHJpbWUuYzoxMDg5
IGF0IGRybV9wcmltZV9zZ190b19kbWFfYWRkcl9hcnJheSsweDg0LzB4YzAKICBSSVA6IDAwMTA6
ZHJtX3ByaW1lX3NnX3RvX2RtYV9hZGRyX2FycmF5KzB4ODQvMHhjMAogIENhbGwgVHJhY2U6CiAg
IGFtZGdwdV9ib19tb3ZlKzB4MjEzLzB4ODQwIFthbWRncHVdCiAgIHR0bV9ib19oYW5kbGVfbW92
ZV9tZW0rMHhiNi8weDE2MAogICB0dG1fYm9fdmFsaWRhdGUrMHhkZS8weDE5MAogICBhbWRncHVf
Ym9fcGluKzB4MTNjLzB4MjUwIFthbWRncHVdCiAgIGFtZGdwdV9hbWRrZmRfZ3B1dm1fcGluX2Jv
KzB4NzgvMHgxYzAgW2FtZGdwdV0KICAgYW1kZ3B1X2FtZGtmZF9ncHV2bV9hbGxvY19tZW1vcnlf
b2ZfZ3B1KzB4NjllLzB4YTMwIFthbWRncHVdCiAgIGtmZF9pb2N0bF9hbGxvY19tZW1vcnlfb2Zf
Z3B1KzB4MzE0LzB4NTMwIFthbWRncHVdCgpBUUwgcXVldWUgbWVtb3J5IGlzIG9yZGluYXJ5IG1l
bW9yeSBtYXBwZWQgdHdpY2UsIHdoaWNoIGRvZXMgbm90IGFwcGx5CnRvIGRvb3JiZWxscyBvciBN
TUlPLCBhbmQgdXNlciBzcGFjZSBuZXZlciBzZXRzIEFRTF9RVUVVRV9NRU0gb24gdGhlc2UKQk9z
LiBSZWplY3QgdGhlIGNvbWJpbmF0aW9uIHdpdGggLUVJTlZBTCwgbmV4dCB0byB0aGUgZXhpc3Rp
bmcgc2l6ZQpjaGVjayBmb3IgdGhlIFNHIHRhYmxlLgoKRml4ZXM6IGI0MDhhNTQ4ODQ2ZiAoImRy
bS9hbWRrZmQ6IEFkZCBzdXBwb3J0IGZvciBkb29yYmVsbCBCT3MiKQpDby1kZXZlbG9wZWQtYnk6
IFNhaSBBbmtpdGggQXZlcmluZW5pIDxTYWlBbmtpdGguQXZlcmluZW5pQGFtZC5jb20+ClNpZ25l
ZC1vZmYtYnk6IFNhaSBBbmtpdGggQXZlcmluZW5pIDxTYWlBbmtpdGguQXZlcmluZW5pQGFtZC5j
b20+ClNpZ25lZC1vZmYtYnk6IFByYW5lZXRoIFZhbGxlbSA8cHJhbmVldGgudmFsbGVtQGFtZC5j
b20+Ci0tLQogZHJpdmVycy9ncHUvZHJtL2FtZC9hbWRncHUvYW1kZ3B1X2FtZGtmZF9ncHV2bS5j
IHwgNiArKysrKy0KIDEgZmlsZSBjaGFuZ2VkLCA1IGluc2VydGlvbnMoKyksIDEgZGVsZXRpb24o
LSkKCmRpZmYgLS1naXQgYS9kcml2ZXJzL2dwdS9kcm0vYW1kL2FtZGdwdS9hbWRncHVfYW1ka2Zk
X2dwdXZtLmMgYi9kcml2ZXJzL2dwdS9kcm0vYW1kL2FtZGdwdS9hbWRncHVfYW1ka2ZkX2dwdXZt
LmMKaW5kZXggYzU1ZWRiM2JmZWU0Li45YWUyYWM4ODA2NzEgMTAwNjQ0Ci0tLSBhL2RyaXZlcnMv
Z3B1L2RybS9hbWQvYW1kZ3B1L2FtZGdwdV9hbWRrZmRfZ3B1dm0uYworKysgYi9kcml2ZXJzL2dw
dS9kcm0vYW1kL2FtZGdwdS9hbWRncHVfYW1ka2ZkX2dwdXZtLmMKQEAgLTE3OTYsNyArMTc5Niwx
MSBAQCBpbnQgYW1kZ3B1X2FtZGtmZF9ncHV2bV9hbGxvY19tZW1vcnlfb2ZfZ3B1KAogCQl9IGVs
c2UgaWYgKGZsYWdzICYgKEtGRF9JT0NfQUxMT0NfTUVNX0ZMQUdTX0RPT1JCRUxMIHwKIAkJCQkg
ICAgS0ZEX0lPQ19BTExPQ19NRU1fRkxBR1NfTU1JT19SRU1BUCkpIHsKIAkJCWJvX3R5cGUgPSB0
dG1fYm9fdHlwZV9zZzsKLQkJCWlmIChzaXplID4gVUlOVF9NQVgpCisJCQkvKiBUaGUgU0cgdGFi
bGUgY292ZXJzIHRoZSBmdWxsIHNpemUsIHNvIHRoZSBBUUwKKwkJCSAqIGhhbHZpbmcgYmVsb3cg
d291bGQgbWFrZSBpdCBsYXJnZXIgdGhhbiB0aGUgQk8uCisJCQkgKi8KKwkJCWlmIChzaXplID4g
VUlOVF9NQVggfHwKKwkJCSAgICAoZmxhZ3MgJiBLRkRfSU9DX0FMTE9DX01FTV9GTEFHU19BUUxf
UVVFVUVfTUVNKSkKIAkJCQlyZXR1cm4gLUVJTlZBTDsKIAkJCXNnID0gY3JlYXRlX3NnX3RhYmxl
KCpvZmZzZXQsIHNpemUpOwogCQkJaWYgKCFzZykKLS0gCjIuNDMuMAoK
