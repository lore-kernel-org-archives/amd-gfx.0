Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88829606A31A
	for <amd-gfx@archiver.kernel.org>; Sat, 12 Dec 2026 19:01:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=dpR/vVVp
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 293B910F058;
	Sat, 12 Dec 2026 19:01:27 +0000 (UTC)
Received: from SA9PR02CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11013022.outbound.protection.outlook.com
 [40.93.196.22])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 24A7D10F048
 for <amd-gfx@lists.freedesktop.org>; Sat, 12 Dec 2026 19:01:21 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=cEJMW2qJIcCFNr29yQFSUCKlqMUji8/KNIWCL2cWQvyvpbTTjeqcxMiMZoEbJQbwDkt1Raju3twQlv6YyJ8+esT57yRFXua5HqNTmS74X4P2ghF8KToOdg2xjf2az+Bv2paVOTst7lKcTwyPD2LNL3sbhxCXZR0Ztp9Tfvt1u9HtrbnUuS0Mh8jJGATtP/AKpqNCJpcYFqw7NBWEtxZrdGRxTouMLyAe4sYjsreo4wtoOhH2W3BlKAVsdsXO29yCjWHvkZZuU6CR9gFTselcexWwlwvrlY9eRY1THdk1MjMpBAit/zj1xIiNt8Y7hn2Vwrsekf++nBNlSeEkvOnfiA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=R1JBIpPWrF+xL95/ykgXAsIlFJE0246BxyL55QDOfw4=;
 b=UGzPMcdUsp8gbvYUQZphn9vQWyXBE2v99z4/AMIqTnDxJXzN9lbZO3oc2ff8ZH7DGHARxsrxpFsbg7tNQ6JQm3rsGBejZYseSXbq8MtSMNALu+4rwN5nrn2N9eAASzmPYmyzfQv1WtI2sxRV685eurd+oTyLCLupB93dhvhGCphu4Nb4cIuyUqi0IA93+6SGd1W6IDCN6MmHB1cfB7oiaA87AUD0K5qH05iYHUreC8N+s0MKOqZiPaWoIz6Es0wE7Rq2swtzrelj9ay3wmGu6MZfAdECIZrNKCAoqS8qjJ1GKdXCKrG1aFb8WhlEm6b1ix/yu6NkB1M/g9lkDoSyyg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=R1JBIpPWrF+xL95/ykgXAsIlFJE0246BxyL55QDOfw4=;
 b=dpR/vVVp3xwXPAK/dMTu6j4GFvv30ssXmlYpBIExV2BGAqfUw0wmA3JHEReugs+QdhQkpbUHq3caBid5jgPMo8P9fCQwgQ0oFYaHfXD7aaDe4AGWefXRMG0/9nmnNHvsMZ/pJhUz6zWiqVQ1ydS7/EwIgIXZ/v7W73exKqi7djw=
Received: from LV2PR12MB903269.namprd12.prod.outlook.com
 (2603:10b6:408:40f::22) by CH3PR12MB8726.namprd12.prod.outlook.com
 (2603:10b6:610:17b::15) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Sat, 12 Dec
 2026 19:01:08 +0000
Received: from LV2PR12MB903269.namprd12.prod.outlook.com
 ([fe80::29c8:652e:e2b0:4dd1]) by LV2PR12MB903269.namprd12.prod.outlook.com
 ([fe80::29c8:652e:e2b0:4dd1%4]) with mapi id 15.21.0688.013; Sat, 12 Dec 2026
 19:01:08 +0000
From: "Vallem, Praneeth" <Praneeth.Vallem@amd.com>
To: "amd-gfx@lists.freedesktop.org" <amd-gfx@lists.freedesktop.org>
CC: "Kuehling, Felix" <Felix.Kuehling@amd.com>, "Deucher, Alexander"
 <Alexander.Deucher@amd.com>, "Koenig, Christian" <Christian.Koenig@amd.com>,
 "Yang, Philip" <Philip.Yang@amd.com>, "Averineni, Sai Ankith"
 <SaiAnkith.Averineni@amd.com>
Subject: [PATCH 4/6] drm/amdkfd: reject AQL_QUEUE_MEM for DOORBELL and
 MMIO_REMAP BOs
Thread-Topic: [PATCH 4/6] drm/amdkfd: reject AQL_QUEUE_MEM for DOORBELL and
 MMIO_REMAP BOs
Thread-Index: AQHdimsk6hIpiAQccUq1OhpjTUh71g==
Date: Sat, 12 Dec 2026 19:01:06 +0000
Message-ID: <b485001d21f2037996feb0c054c983b3e13d3698.1797102002.git.praneeth.vallem@amd.com>
References: <cover.1797102002.git.praneeth.vallem@amd.com>
In-Reply-To: <cover.1797102002.git.praneeth.vallem@amd.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: LV2PR12MB903269:EE_|CH3PR12MB8726:EE_
x-ms-office365-filtering-correlation-id: 52c9d585-8c50-48f5-41cb-08df588247c8
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|56012099006|11063799006|261009221227099003|261009223027099003|38070700021|22082099003|18002099003|261102123227099003|261028144727099003|261026121527099003|261026140227099003|261021135927099003|261021123027099003|261021121427099003|261022075727099003|261022105027099003|10067099003;
x-microsoft-antispam-message-info: 2zygFuyxiaEgST+CBTYfMvizhwPPH3KqXKMUShecuFOwr4jDNAPgbvQHmQvILNxn53qajLilGInOdKmNITrjzVuuE8ttypjNxPWxhV6DP0qHJzqzTjFqAEO8HRG+KdTAIck59tnk/AxCPTi+lC8xUMRgRs3kInLju4eEYVmkvjoQ1o9mKLsY0REfgH8627NyByt+v7x3Wm7k6fkH+Q3RC0jj+ulxBF3YDVSjrnYO2Ezi8cOHKejf4HAxnUhSXaFo7g51qdeTTCQgBx5JgaO9t2c0OaYa09i2LQhG8CMtVTLhBHn2HN4Ke5R6bnpSv+fx2M5Uxq8YtB9gM1VHYwldNOmhtxRPSJLc/R29+lk0+Bn5dN4DkXeFf37FU0KWYQmOU8PMZE+EyolI/npbyV3kpQ+lohgcl8JJj5MXTwK2xJU+kWL9K+Xvp3It7yfxtjEdbjkJQvGdWJtQjhQKBNYg+UFUCeA5rfGQu9wT8OebPkww3Uewxln1lvvzIa4H3FkddkWnwalvF57wDTOx0uKSi96tHCJ7Q+FaxxdaJTl6uv6dhCy7lNz+gzcK2I2kzs6KWN84RKMBGlkalj0qRLUa0IXNtjZnmhFHGrCfo+kZ1lEOTtP4yrm8mXdXD2RkQM2bsGPD1NDkidqHTeynm01aTrlYYkWIUDlJVH0pMi3trmqWiI27WDLaEQuH+kOMWShANVJSD8QqtxWxWee8yz+IljlijPFZXHONPq92aQlnokY=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV2PR12MB903269.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(56012099006)(11063799006)(261009221227099003)(261009223027099003)(38070700021)(22082099003)(18002099003)(261102123227099003)(261028144727099003)(261026121527099003)(261026140227099003)(261021135927099003)(261021123027099003)(261021121427099003)(261022075727099003)(261022105027099003)(10067099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?TEpNU2VTZWVYNVBXTmNSK2dBT1U4a3VCTEpBcFJ4aUIrTW5DOTk0ZzgwQngv?=
 =?utf-8?B?Y2J1VUZwRTBMNEp4dDFMVit0a3UyTFAyU3BZREppc21Zc1RNUnBVYWFYcDZ0?=
 =?utf-8?B?eE1HK1JtV0lzU3RiZUJocE9GRWoxS0E4bENsM3liKzd5a3lkc2ZxaXZrZzNh?=
 =?utf-8?B?WmRtS2RkdzdmbSs4cUZVdkFWNkNZSUN2UnhNTExLa2k3ZHhySStwZlNRZEVI?=
 =?utf-8?B?QllxNVV5emZVVFJqN2xsa0lSNkk3OHdNY3VlNkZVSURNVkl3S2pxVzJ0L2cz?=
 =?utf-8?B?L3NmNDIwaXdDYWZvcStZUmdSYXJraFc5V1pyNHpOaXJ6U0lrQXVKdFpEcmJX?=
 =?utf-8?B?S0QxVU1LR2JnNFFiZTBCV25TU3VwSHBjSC9EYit0K1BCUklrS3B2ay9MNHpG?=
 =?utf-8?B?V1YwZUNPamswOE1BSjV2bmU5QkxuQlNiczVLUFcwMHhTSnVVMkt1eTNnVlRB?=
 =?utf-8?B?Mmk0ZEFLMHB2OEdpdkhMNldWMnM3K3laaDViYjFQRmRTV3prRnVJWk94UTZB?=
 =?utf-8?B?MkcrSitmR29WTGlZYlpEemFIendyYno3Uyt4ZTJTaGwrNm83dGVZZnV6a2JV?=
 =?utf-8?B?ckNZaU9zK3VPalYzRDE5RDlQZnhxdmI1cCs0NUJBR2w1RVcvNGhCaisrWWZp?=
 =?utf-8?B?STYzK2hvOFFOb3VxYUlKOHppT2xkZ3Zxem1LSjZYRVpLa2p6NHZnLzI3dG5S?=
 =?utf-8?B?bHFmdnU0dXdTY044TnBLQlJ6ZmRrUVF2dUp1VkF4VUxHZUx1UFdWNm8xMEVQ?=
 =?utf-8?B?Q3ZOVURGcTBmbTJNUWVPdmZsMU9oemh0ZGpMOTFGem9WcTdCekV4azkzdWZv?=
 =?utf-8?B?czJMU0lnNmpWUzhabGhuWlo3MFMrUnh5RVJFdGo4MVF1WVhBNlRUR2c3OUhy?=
 =?utf-8?B?MjR0cE1iMFUwUFRoMHdNN2VVNVRuNHFWSkI3OENaYXJWc3ZEaWpFNmJTSXVk?=
 =?utf-8?B?RjdmWVZ1ejcyVGJyd2xXWS9XbjJqWHpWenlVRURXRUUzVGVaeUJOZVFkWHA0?=
 =?utf-8?B?SUlvb0FhWXdleUkzV1B4bTkvUndZSnNlNHJUYkFXcThWQmFTaENXeEE4OHVN?=
 =?utf-8?B?cnJMa1kwRTIzdm80eS9JbndKWW1NTWVOeGVKSEJrM0tnK0F3S3o4cWRGaTh2?=
 =?utf-8?B?K3gvYTZOS3JYK0hlS1Vjd3RCL2lmSXEvdFpaTnF6OUljQjVIQk1OMS9nQUNB?=
 =?utf-8?B?ZGF5SDVzcXprNTloTVh3aWxpalFxU1lxb1VlS1Y4VzRxMDlNZ2tncmtUR1R4?=
 =?utf-8?B?YS95NVJEUjZoNVBrandWb3lwc1VFV2NlM0xlU2J4djRhVTZ2RC9aMjQ4eURy?=
 =?utf-8?B?d0FUSStZb2hFV21uK3Qvd0VNdlBEVmhNN3ZaMk5oOXE3K0ZFd0IwbUpBZXNF?=
 =?utf-8?B?WXc1NHlpSkxHUDF5NzMyT1lQNjJqSHVML2MxUnNVVi82dXYzdGxBVERTN2Nl?=
 =?utf-8?B?RHpxUGNaWFZsb0R4RWNKSWxaRU9YaldGZnIvMGtzNllUa0E2eUcwbDNIdVEw?=
 =?utf-8?B?UG82TnpXaDRqMUNSTThsa2VWSjRwOHlJS051cXVBZVZsRkErbktXOE1nOEZC?=
 =?utf-8?B?TlJOQ1Z1MGllekhmYTNFdzhKcGJpaDRZRzhYSTZNS250b0VXRndUZmRUSTE4?=
 =?utf-8?B?Vk4xZWF2T1J6RWhxOThSdExsaGpjUkRNRkhaUjA4S1hCaFY5WHZFaHMyakt2?=
 =?utf-8?B?UTNyem5BNVBGUVpsZ0pWSHZKUmUrbWNwd2FZbjVyMGNZNWR4Q3NwTTJ2aE4r?=
 =?utf-8?B?RXdSd2lldDVMLzYvb29YaGs4TFpCYVdFT2lWdDE1eGVuMllza0k2QU0zbHVR?=
 =?utf-8?B?bGNxaHRMeFRsNnc5YkYxNkI0aThkVVJPcGZwL04rczM4djEvWno4WFRBYi94?=
 =?utf-8?B?cHFUL2h4L1VIOUJ6TE5DeUFjQ0FtZVU0ZGhhNmpWRTlSODE5ekhsREVNeEVI?=
 =?utf-8?B?ZTFFTnpINXZIQzhhcmd4dktuZmFBSU1UbUVSbjQxY3lrRFRiWDltbXk4Unlr?=
 =?utf-8?B?cmRHdlJRaXJjYjZOU1BYUk00WG9PTk5YWFhkdDNPM3p5RnJIMGJjcEU0WHJz?=
 =?utf-8?B?RG40cjBWV2J1WE9BMFc0TDB2cTg2ZkNFNFRNRGRnbmRUcVNPVlVPSkVXdWlX?=
 =?utf-8?B?SWkweEUyR1lBZkJWanRzQjlYZ3A2cHF5aEE0N1UzUnBwc3VBdFVQUnZMT1o4?=
 =?utf-8?B?aU5SZW52clByVit3K0J4dzdNTFJiOTF2emRXaXZjaHpObjg3eWEya3hwQnhP?=
 =?utf-8?B?ZmZWeThTNzdrb2k5cUJRWHJlamUwd1BVV0Foa0twZVM5Y0s4MGZJWWNNeW84?=
 =?utf-8?Q?vbt8+ysnYU50Cgp81R?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LV2PR12MB903269.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 52c9d585-8c50-48f5-41cb-08df588247c8
X-MS-Exchange-CrossTenant-originalarrivaltime: 12 Dec 2026 19:01:06.6192 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: d+7psaenNQCI213Ig6B0BoaiAVghny1vGioabSVoNxhDv//S6Ujv3BJlN8eQs7Wy
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB8726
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
