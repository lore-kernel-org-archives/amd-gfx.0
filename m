Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D964D606A325
	for <amd-gfx@archiver.kernel.org>; Sun, 13 Dec 2026 01:56:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=tiYVKvbj
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 54F7810F1CA;
	Sun, 13 Dec 2026 01:56:07 +0000 (UTC)
Received: from CY7PR03CU001.outbound.protection.outlook.com
 (mail-westcentralusazon11010008.outbound.protection.outlook.com
 [40.93.198.8])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F16D310EA09
 for <amd-gfx@lists.freedesktop.org>; Sun, 13 Dec 2026 01:56:00 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fyqoFUfKk4W0OjXcD7rNeG3yDFMdxj0ikVPnxsdKXWuaK/yTqhXYMbxPGRsbOSDCzhSzyfHGi2mbeLF3ZCVLhYaoLwwWL9pF9iqMRRmz6eNlt8/dPmi/a0G/tkcwmhyEmPGrohNrf7M8aL0ZZNDGpsmInfeF38fQDeVT7c0eL34KyXJI06cexQYa2zUPjeFOBPxY3KcYBezcTzanvosI5+M6gbvhbAdyoFCno8+nw5zQtDFl+kZRtnanozVqNV4ZH+AMlFR5UZyJXm9pIfp/CxXLlDu6e5vB7qqFbHb7AfDafDonrDhIkjwyxdsqkmLs+v9X8M6j0nXol7wFAnNKjA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Yg6K0WlPqBXcmzzHwTGEcVxcpa7Ia20NU5wR8eTzyYI=;
 b=qbynrlKbDS1uL2FvOOAJU5tIyAYQ86MobLMq+t/lFgxOm74kpB2susk538nPFx4cEzbARFeYfFxy0e/i5214Bkfyaainol0CLOXEgokZv3y55RBpPe3Wrqzm+Om/m/aLUz92rQRc2HUl+3L12xJS25AX6foqIwMADpJsAzAD9fLpBrVsMRxBRVxa1QHKkBz4pAjNrCieP8r/PWwxN05cv7LB2KJp+21dq/Asp+HfWz+CU1KlngDe1rW0p2sW7out69OBF7HsdpA8+fODbX6DaOstIIx0o5AlUAy2Q4onf59a5YZXiR8IiiE/XGwlcfh5wZuxIFuMMe0j+cqHmIE1Dg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Yg6K0WlPqBXcmzzHwTGEcVxcpa7Ia20NU5wR8eTzyYI=;
 b=tiYVKvbjXjvobiIXS+IJ0EXhpcTW6L8QBZwXU3RJm5MZCh7wkyYDHas+myiRXiv2+gZh0uy9wXJdeYckHS5BT1fFQz9492uTu1DItzw3MFM0q9WVALtT6cFFaUyCcpYK8z+aqmxoQm723NR0FuCE0UatjT1qvIq+3XZQB+TJhjA=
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
Subject: [PATCH v3 5/5] drm/amdkfd: require exactly one memory type in
 ALLOC_MEMORY_OF_GPU
Thread-Topic: [PATCH v3 5/5] drm/amdkfd: require exactly one memory type in
 ALLOC_MEMORY_OF_GPU
Thread-Index: AQHdiqUSSXtZ1yx/8ESTZoXki+9Qzw==
Date: Sun, 13 Dec 2026 01:55:47 +0000
Message-ID: <f9e8fda8b069e9d05db3b1dac57c6153fd9a46bb.1797115442.git.praneeth.vallem@amd.com>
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
x-ms-office365-filtering-correlation-id: 83fec28e-6724-41e1-b38d-08df58bc3520
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|366016|23010399003|376014|1800799024|22082099003|18002099003|38070700021|261026121527099003|261026140227099003|261021121427099003|261022105027099003|261009223027099003|261102123227099003|261028144727099003|10067099003|56012099006|5023799004|11063799006;
x-microsoft-antispam-message-info: SgHixPaHV9lR8fJU/Eb5H6btkh/TMqrf9FvQA5Upez5f4718R13+g6jdaeAoRwbQR5Scai4re5cjSVgXhD5zNxgKFQeM4xXaKwszsAMaOxk2oHnN5+7rtt7KjxapUK5Ye7RuDWw7gz8Y/X5GkoaJWGXVlWP7B8JmTIHGS95+bMg8zn7jEBBPlpZh91ZSFNLrq8n14MPE+eD97w9BEwSY6keuUkTpYwMyKMo2ArF4Vyg+a+sfnPZgQPRwgF79kVzDpfe9E7CTdLyfcr7bor+axkUUmPY55jN5b5EVXmXGmYW/SHkC71s3WfDB3aCK3ZUpXfrSZKlJZxuEpsYB89eEBRXDAmfJSlYQZhh8zJsKE8ZmZnjCW3aXDd1Vb8bMu+qpnEwLz/jJZo9w8mxv/Py1GE/xzz5QTPstUSSgiC5Ss1hzFG9FHl3k2vnJ5QKSizQgmiGFWQN9Is2xfG1ahVf7rv0tXlmV9JeK6muVBr3l5IWghh1YRlE7vsyJjprd4GYvCXNEpuxeyJGCgauDeQmjpls7AA4+hU/ugMkAmrQDQXvdvAWbH9tcQ37NPOrLgaAvxQlT7Ptp7DrXw1k/RVRxnT747P6fVAwlBdcn/0TSRH1KdhRIJc82biB4yN4seK7gPyXB7Bz1koN+JtD/s+I+kzMxS2HDZzLCUcvdDkQVJkVTE4d+jUewlHWri79KXwnrSUtGXSfFVw9QU/cAQJ0EQ8KULT19JZ/KPuiNFrKTEEE=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV2PR12MB903269.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(22082099003)(18002099003)(38070700021)(261026121527099003)(261026140227099003)(261021121427099003)(261022105027099003)(261009223027099003)(261102123227099003)(261028144727099003)(10067099003)(56012099006)(5023799004)(11063799006);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?WVcyUUJYM2dqZ1BKUDhLaDhTTkFPQ2pxVFRza2szTks0dWtMZkpEcytDWUNC?=
 =?utf-8?B?MGE5N3hadkNkZTU2OFh3aThHUldwdkRqVlNJUVlOVURQdzJsVy9mcGpsYUo0?=
 =?utf-8?B?WWkxcnd3ZHNiekxsVTYxNGJaU1ZER1VwWWNtVC8vc0dOdHJvenIzdi9NRWhl?=
 =?utf-8?B?VTRNdzlZbFJGQllJaVlhL3FRWjNiRjFzUzF6cXBqM255TG1BampleS84WFVt?=
 =?utf-8?B?NzNDb1YxQUFRYWwxUkxyLzA1SjFHSkhsMU5NWWVmQmVERFFRT2NwVmRCS3l2?=
 =?utf-8?B?empHODcyMytSMXB3Y21RT0pXcWl1VVVHVEhlSzl1aHFEVCtVczJ5dnFMUjVL?=
 =?utf-8?B?T2R0WGFyUzVvZm5MMWhrSHBUanU4MWsrR2RISDhia2VHdUg3RWpRdHZLaEQx?=
 =?utf-8?B?c3BzUDA3L2x0UkVOQUk2aTkvZmE4WTR4UVhTSVY1WDU1Ujl1NGN1WXlhVFdu?=
 =?utf-8?B?UDJCWDRkdzM4NGJHem1wR3Jud3k4RFFXK0FQbStwVjF2ejFOS08wY0thb3Fx?=
 =?utf-8?B?YmRwYnliYW01eFZ6OUZOVlp6MHR6SW9tVkFEcTVsL0k2NU53SzkramNxMlRu?=
 =?utf-8?B?NDZRZTR4TE1CeVNEeHVuYVRqK3RyWXdpWVpodVhlOGd3NlpuWk5wRndVcTBp?=
 =?utf-8?B?L0pvd0ZDVXJSbWdvRTFhOFBCZE5FWUxzQ0NyWEdFY2ppOU43VVR1VzhnUnIr?=
 =?utf-8?B?Kzg1N1pNNG9ZOGcvcmFRWExpMUJQOS9neGNoTVpIOWk2YUhYWWpPZnExZXNR?=
 =?utf-8?B?UmhrZkluVHBnekVPeXdhOUZadkhrTmdXOXNNK2pnVzh3QU1QU0poc3Q0TUk3?=
 =?utf-8?B?c1FTQ3RPQUo2NzJDdmNvTXhDMVBBY0FhQ0JyS3Y3T3MxdUxrRTFtM3E3TU4x?=
 =?utf-8?B?WXREaURvL1FMSEZrcXdPZE9JMHJScDRLVjMzTlVGSmRNaHJQakJYc2kzTFZ1?=
 =?utf-8?B?RGQ4UjNuZlNhODlzQSsvd2tKaEtpQXRDbFlDNEQ0dGRGU2llTGZ3YnF2Zlgx?=
 =?utf-8?B?VGVBcGNMOVVkMURhTTVlU2czbnVFbUdWSUJlR25TcnNRRENnVzdBbFZhUHBN?=
 =?utf-8?B?MXdvNjA1RUc0TjVpekJEaEQ0TmI4ZFhXYWhrUXd0MWJRUmpKd1h3YjJxNTRq?=
 =?utf-8?B?dTdXUHB3ekhVTUJYZTl1ZEQrcVp5dlNuVWp0TzVEMmRjZXZHRnpDOS9qMHJK?=
 =?utf-8?B?WG1wbU03ZHY5TlVVRjE1SzhsVklBaGtPRGxKSHl3azFYNjFKaEszSUw5akox?=
 =?utf-8?B?MzQ3Y0REa2pYSGlZUmFHUVhNRUhlQ3BnYUFaUyt0Nk5YVHVGa2paWk00RUtM?=
 =?utf-8?B?SUJxMzU4eW0vRHFrMWJ0VGJKa2NoaWZWV2NVNVk5VTRSN3RTVjhHQjdyQ3Zh?=
 =?utf-8?B?bGx0dVlITEQwYmZUZHR6bVJDcWhzT29qUE1HaHV4K0VMR0EwQUtEN2F1ZWFR?=
 =?utf-8?B?SE5mTmlpRExnMC9wbGNBMDR5amIvSUFwUjBHT1B1amtza2FSMXZ3OHBhNk5I?=
 =?utf-8?B?Q2FBRytxMzlyQkQ2UzZwcGZCczQ3VytBWTVZanl0THVyVXZXMnFEUXo5aTJn?=
 =?utf-8?B?UFRCaWFZU1FjS2NXMFlmQ3B1TjNaQnFSN2dtam1lZVdZRERMVnlUdTg1MTI1?=
 =?utf-8?B?MEhxSVVpc2hHeTB6SjVIZ1RuSWZTZWhuOVFzV0tEQnAvSXUzVWxkZnRYZlZ0?=
 =?utf-8?B?Skhac1lPVzVJczdhMVZyK2o2SFVXdGxqRTNWMGNiWHpFTG9yK1JuTVBsbEM3?=
 =?utf-8?B?ci9jZUh4eEg0Ykpab0dhYnY3M2dZdVY5QVNsclZaY20rdlFzZ1QxUEUrNFg2?=
 =?utf-8?B?dkhZbWRUdkRCUWtBakZXaDhCRDJieTAySkFRcU1hY3ZXUzJSbW1DcTVISGdq?=
 =?utf-8?B?RDJlUndZYXJ0SHh0dFpFeit0RGk0dzJOeVlIdnFBWEo1QkM3R0lKZzZPUnV1?=
 =?utf-8?B?V29SbWZjVkRoMm5JVHdJMUh3VDQ0cUROcFZIUXpXMkV1Y3FCZ1BRRmQzT2dZ?=
 =?utf-8?B?WDN5dC9mUnRJYkNpazF6REVFT0R1ZDJjU1N5c2Y5QklhNjB1MUYweG1DRXFh?=
 =?utf-8?B?REJSd0luY1A4M1ZTeUwwMHhPcVNhWXdiRk1RVzVxa01veVdMVExCM09WT1BE?=
 =?utf-8?B?SHArbmJOeCtBem92ZkpoS0x6NE5TbFFMdzBwcm1HSFhwSXJXQmZGSmlReG1l?=
 =?utf-8?B?MFRLMFI1Uk5UbXJ3NktNb1plMWpiVkZ5YkFtK3B5d2ErOXdFSllTVXB0MU1X?=
 =?utf-8?B?RE9SZEc0NUVia3Z1NGdGVUZXd1U5R2xZSGV0eU5Uci9NbmJwWTBvU0VXZTd4?=
 =?utf-8?Q?p9f8WvjyJx+ABkBR3u?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LV2PR12MB903269.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 83fec28e-6724-41e1-b38d-08df58bc3520
X-MS-Exchange-CrossTenant-originalarrivaltime: 13 Dec 2026 01:55:47.8268 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: qwxqb2NhUkFSfJn9wRySaGDJykHwZ/LcyLm5lwL0+d42L24nsZkaYPmYOvh+slN9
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

QU1ES0ZEX0lPQ19BTExPQ19NRU1PUllfT0ZfR1BVIHRha2VzIHRoZSBtZW1vcnkgdHlwZSBhcyBv
bmUgb2YgdGhlIFZSQU0sCkdUVCwgVVNFUlBUUiwgRE9PUkJFTEwgYW5kIE1NSU9fUkVNQVAgZmxh
Z3MsIGJ1dCBub3RoaW5nIGNoZWNrcyB0aGF0Cm9ubHkgb25lIGlzIHNldCwgYW5kIHRoZSBjb2Rl
IHRoYXQgaGFuZGxlcyB0aGUgQk8gdGVzdHMgdGhlbSBpbgpkaWZmZXJlbnQgb3JkZXJzOgoKLSBh
bWRncHVfYW1ka2ZkX2dwdXZtX2FsbG9jX21lbW9yeV9vZl9ncHUoKSBwaWNrcyB0aGUgZG9tYWlu
IGZyb20gVlJBTSwKICB0aGVuIEdUVCwgdGhlbiBVU0VSUFRSLCBET09SQkVMTCBvciBNTUlPX1JF
TUFQLCBhbmQgcGlucyB0aGUgQk8gYXQKICBhbGxvYyBpZiBET09SQkVMTCBvciBNTUlPX1JFTUFQ
IGlzIHNldCBhbmQgVVNFUlBUUiBpcyBub3Q7Ci0gYW1kZ3B1X2FtZGtmZF9yZXNlcnZlX21lbV9s
aW1pdCgpIGNoZWNrcyBHVFQgYmVmb3JlIFZSQU07Ci0gZnJlZSB1bnBpbnMgZXZlcnkgQk8gd2l0
aCBET09SQkVMTCBvciBNTUlPX1JFTUFQIHNldDsKLSBrZmRfaW9jdGxfYWxsb2NfbWVtb3J5X29m
X2dwdSgpIHRha2VzIHRoZSBkb29yYmVsbCBwYXRoIGZvciBET09SQkVMTCwKICByZXR1cm5zIHRo
ZSBNTUlPIG1tYXAgb2Zmc2V0IGlmIE1NSU9fUkVNQVAgaXMgc2V0IHRvbywgYW5kIHJlcGxhY2Vz
CiAgdGhlIHVzZXIgYWRkcmVzcyB3aXRoIHRoZSBkb29yYmVsbCBvciBNTUlPIGJ1cyBhZGRyZXNz
IGZvciBlaXRoZXIuCgpTbyBhIGNvbWJpbmF0aW9uIG1ha2VzIHRoZW0gZGlzYWdyZWUsIGZvciBl
eGFtcGxlOgoKLSBWUkFNIHwgR1RUIGFsbG9jYXRlcyBhIFZSQU0gQk8gdGhhdCBpcyBjaGFyZ2Vk
IHRvIHRoZSBHVFQgbGltaXQKICAodW5sZXNzIHRoZSBHUFUgcHJlZmVycyBHVFQgZm9yIFZSQU0g
YWxsb2NhdGlvbnMpOwotIFVTRVJQVFIgfCBET09SQkVMTCBvciBVU0VSUFRSIHwgTU1JT19SRU1B
UCwgd2l0aCB1c2VyIG1lbW9yeSBtYXBwZWQgYXQKICB0aGUgZG9vcmJlbGwgb3IgTU1JTyBidXMg
YWRkcmVzcywgY3JlYXRlcyBhbiB1bnBpbm5lZCB1c2VycHRyIEJPIHRoYXQKICBmcmVlIHRoZW4g
dW5waW5zLCB3aGljaCB3YXJucyBpbiB0dG1fYm9fdW5waW4oKTsKLSBET09SQkVMTCB8IE1NSU9f
UkVNQVAgcmV0dXJucyBhIGRvb3JiZWxsIEJPIHdpdGggdGhlIE1NSU8gbW1hcCBvZmZzZXQ7Ci0g
VlJBTSBvciBHVFQgdG9nZXRoZXIgd2l0aCBET09SQkVMTCBvciBNTUlPX1JFTUFQIGNyZWF0ZXMg
YSBwaW5uZWQKICBvcmRpbmFyeSBCTyB0aGF0IGlzIHN0aWxsIGhhbmRsZWQgYXMgYSBkb29yYmVs
bCBvciBNTUlPIEJPLiBNYXBwZWQgb24KICBpdHMgb3duIEdQVSwgYSBWUkFNIHwgTU1JT19SRU1B
UCBCTyAob24gYSBHUFUgdGhhdCBkb2VzIG5vdCBwcmVmZXIKICBHVFQpIHRha2VzIHRoZSBkbWEt
YnVmIHBhdGggb2Yga2ZkX21lbV9hdHRhY2goKSwgd2hlcmUgdGhlIGltcG9ydAogIHJldHVybnMg
dGhlIEJPIGl0c2VsZiBhbmQga2ZkX21lbV9hdHRhY2hfZG1hYnVmKCkgc2V0cwogIEFNREdQVV9H
RU1fQ1JFQVRFX1BSRUVNUFRJQkxFIG9uIGl0OwotIFVTRVJQVFIgdG9nZXRoZXIgd2l0aCBWUkFN
IG9yIEdUVCBsZWF2ZXMgdGhlIFVTRVJQVFIgZmxhZyBvbiBhbgogIG9yZGluYXJ5IEJPLgoKQW55
IHByb2Nlc3MgdGhhdCBjYW4gb3BlbiAvZGV2L2tmZCBhbmQgYSByZW5kZXIgbm9kZSBjYW4gZG8g
dGhpcy4KCmxpYmhzYWttdCBhbmQgdGhlIGtlcm5lbCdzIG93biBhbGxvY2F0aW9ucyAodGhlIElC
IGFuZCBDV1NSIGJ1ZmZlcnMpCmFsd2F5cyBwYXNzIGV4YWN0bHkgb25lIG9mIHRoZXNlIGZsYWdz
LCBhbmQgQ1JJVSByZXN0b3JlIHBhc3NlcyB0aGUKZmxhZ3Mgb2YgdGhlIGNoZWNrcG9pbnRlZCBC
Tywgd2hpY2ggaGFzIGV4YWN0bHkgb25lLiBSZXR1cm4gLUVJTlZBTAp1bmxlc3MgZXhhY3RseSBv
bmUgaXMgc2V0LgoKRml4ZXM6IDVlYzdlMDI4NTRiMyAoImRybS9hbWRrZmQ6IEFkZCBpb2N0bHMg
Zm9yIEdQVVZNIG1lbW9yeSBtYW5hZ2VtZW50IikKU2lnbmVkLW9mZi1ieTogUHJhbmVldGggVmFs
bGVtIDxwcmFuZWV0aC52YWxsZW1AYW1kLmNvbT4KLS0tCiBkcml2ZXJzL2dwdS9kcm0vYW1kL2Ft
ZGdwdS9hbWRncHVfYW1ka2ZkX2dwdXZtLmMgfCAxMSArKysrKysrKysrKwogMSBmaWxlIGNoYW5n
ZWQsIDExIGluc2VydGlvbnMoKykKCmRpZmYgLS1naXQgYS9kcml2ZXJzL2dwdS9kcm0vYW1kL2Ft
ZGdwdS9hbWRncHVfYW1ka2ZkX2dwdXZtLmMgYi9kcml2ZXJzL2dwdS9kcm0vYW1kL2FtZGdwdS9h
bWRncHVfYW1ka2ZkX2dwdXZtLmMKaW5kZXggMTQzZjMwYTRjMzhkLi5kNjk0MWQ2ZjE1NTIgMTAw
NjQ0Ci0tLSBhL2RyaXZlcnMvZ3B1L2RybS9hbWQvYW1kZ3B1L2FtZGdwdV9hbWRrZmRfZ3B1dm0u
YworKysgYi9kcml2ZXJzL2dwdS9kcm0vYW1kL2FtZGdwdS9hbWRncHVfYW1ka2ZkX2dwdXZtLmMK
QEAgLTE3NTMsNiArMTc1MywxNyBAQCBpbnQgYW1kZ3B1X2FtZGtmZF9ncHV2bV9hbGxvY19tZW1v
cnlfb2ZfZ3B1KAogCXU2NCBhbGxvY19mbGFnczsKIAlpbnQgcmV0OwogCisJLyogVGhlIGRvbWFp
biBhbmQgQk8gdHlwZSBiZWxvdywgdGhlIG1lbW9yeSBsaW1pdCwgdGhlIGZyZWUgcGF0aCBhbmQK
KwkgKiB0aGUgQUxMT0MgaW9jdGwgZWFjaCB0ZXN0IHRoZXNlIGZsYWdzIGluIHRoZWlyIG93biBv
cmRlciwgc28gYSBCTworCSAqIG11c3QgaGF2ZSBleGFjdGx5IG9uZS4KKwkgKi8KKwlpZiAoaHdl
aWdodDMyKGZsYWdzICYgKEtGRF9JT0NfQUxMT0NfTUVNX0ZMQUdTX1ZSQU0gfAorCQkJICAgICAg
IEtGRF9JT0NfQUxMT0NfTUVNX0ZMQUdTX0dUVCB8CisJCQkgICAgICAgS0ZEX0lPQ19BTExPQ19N
RU1fRkxBR1NfVVNFUlBUUiB8CisJCQkgICAgICAgS0ZEX0lPQ19BTExPQ19NRU1fRkxBR1NfRE9P
UkJFTEwgfAorCQkJICAgICAgIEtGRF9JT0NfQUxMT0NfTUVNX0ZMQUdTX01NSU9fUkVNQVApKSAh
PSAxKQorCQlyZXR1cm4gLUVJTlZBTDsKKwogCS8qCiAJICogQ2hlY2sgb24gd2hpY2ggZG9tYWlu
IHRvIGFsbG9jYXRlIEJPCiAJICovCi0tIAoyLjQzLjAKCg==
