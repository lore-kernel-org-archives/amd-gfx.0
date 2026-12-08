Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5CC6606A31D
	for <amd-gfx@archiver.kernel.org>; Tue,  8 Dec 2026 05:35:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=K5JyCa1u
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5780310E29A;
	Tue,  8 Dec 2026 05:35:35 +0000 (UTC)
Received: from SA9PR02CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11013006.outbound.protection.outlook.com
 [40.93.196.6])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 66E5A10E1AF
 for <amd-gfx@lists.freedesktop.org>; Tue,  8 Dec 2026 05:35:29 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=A/TSDPnin1pErzy5XtyfaaOc2CQMJEJFYLU2ffP9TXGrd9eQfb/e/rZ3vLq1MYiFzAsXM+Y1i1wYbk9x4/ri5EtuIiqimvOsPtr+vSUlkjc5dr1QUI2IaQ5/8kItUQolfIwEIxkcNSLDVk3xXhhleNFYF7DibmZlXoZlOmOtTOED/RkVyq/40OkGHBGEu6VqAa3MBVaO/RIy8roCkFQvYWAYKb7fVhkvJKELMlsKiI7+ciitWvZfkjNxBwiIQg1UoPu9YmdRGtUVt19TkTEmSsl1U19/JMgWm8V1v13rIYTajHdhv996EM0Uo5cQjcYFwYE8Zk8E3lCjjC02ZfseEw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=JdVANrUjkRHjxa2LmJipkuHdc1u8UflqTYRLsF/9Fiw=;
 b=GGQuK+DPIvwfBhbhb1i++MviCOFgNs80zj9RwqqwrKUfQTFgjaxBk0jveEnmYwQkPVqQRJ0+SWdWisq/TvkFBmJ4YWDxvd9YyZOTEAK8pLGowBsto3qbDmD/dPA7cL0fFEmmBJK0kYDjIrmB5nZlfZ6UDSlDW2d+a8ILDzZPfkKGdklfHVca1cmLM9f5stq8IN3zLAU8hd8sW4bhjW92dSrn77mhf+vkWjHTKA2brFQ90+DosEwgHBX8Znq9O8RRYnKiOPN/Afr/JCtVcoPXfojaTviHJqI0nXr8tszNZH446dounuOlqnYxXpCO6n0dylM/FBSpGzImVI9uQYSMeA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=JdVANrUjkRHjxa2LmJipkuHdc1u8UflqTYRLsF/9Fiw=;
 b=K5JyCa1usdZjQtaEjzx3U5oiHxbI3zjfWO7vjAv7x1/MQfBr6XKrRyKb+VTE5jCasQ0jFfzAcOCGsj5xVBCzTMXTbuPYPIzGQ7Rn+XkTLmye6K+GNARjvtRqJv9/MTHHHeKzoFYX8lytfiyvfxIXfHhIGWhu2IOWbyaSe8Hytqo=
Received: from LV2PR12MB903269.namprd12.prod.outlook.com
 (2603:10b6:408:40f::22) by BY5PR12MB4082.namprd12.prod.outlook.com
 (2603:10b6:a03:212::19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 05:35:24 +0000
Received: from LV2PR12MB903269.namprd12.prod.outlook.com
 ([fe80::29c8:652e:e2b0:4dd1]) by LV2PR12MB903269.namprd12.prod.outlook.com
 ([fe80::29c8:652e:e2b0:4dd1%4]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 05:35:24 +0000
From: "Vallem, Praneeth" <Praneeth.Vallem@amd.com>
To: "amd-gfx@lists.freedesktop.org" <amd-gfx@lists.freedesktop.org>
CC: "Deucher, Alexander" <Alexander.Deucher@amd.com>, "Koenig, Christian"
 <Christian.Koenig@amd.com>, "Lazar, Lijo" <Lijo.Lazar@amd.com>, "Zhang,
 Hawking" <Hawking.Zhang@amd.com>, "Kasiviswanathan, Harish"
 <Harish.Kasiviswanathan@amd.com>, "Averineni, Sai Ankith"
 <SaiAnkith.Averineni@amd.com>
Subject: [PATCH 1/2] drm/amdgpu: fix NULL dereference in mem_ecc_supported
 without VBIOS
Thread-Topic: [PATCH 1/2] drm/amdgpu: fix NULL dereference in
 mem_ecc_supported without VBIOS
Thread-Index: AQHdhtXsNXIH4gKj1UO1hckEIDJhFA==
Date: Tue, 8 Dec 2026 05:35:24 +0000
Message-ID: <d36ca8165b74713094655d790571baaa9b64159f.1796707799.git.praneeth.vallem@amd.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: LV2PR12MB903269:EE_|BY5PR12MB4082:EE_
x-ms-office365-filtering-correlation-id: 1814db84-9c39-4002-edb3-08df54ed0f12
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|376014|1800799024|23010399003|366016|11063799006|18002099003|261021121427099003|261021123027099003|261028144727099003|261102123227099003|56012099006|261026121527099003|261022105027099003|261026140227099003|261022075727099003|261022115727099003|261009223027099003|261009221227099003|38070700021|10067099003;
x-microsoft-antispam-message-info: A4EmoY0ddT/83dP5qRTflmJiwXipsj61nTrUCG/JRckFSlatVsZB/CstHGNaEfGgk4cUx/hYTKoqUQ/RiCK22F9A5nfORJ5YKONDLeRGN0VQ0MNccmAEfSimLGr4Jmw4/RzSAdz7DD4yRrUsyPzjwjXaeHSB7PfblhkDscRPBiBu5lIhONxK4setNCBRm/0uVcGnxBMdfCLoytK4vPPeTQxGL8bMRz8FSpyjmEfOTEj6b24tXf1WPnYAYOsFNznQKF0yO9R9LPfNTwVywG32zM5DDBZgI4p5YqCFjWWoLiJ/oJJy3IRyCV0dN2MmogTHrv4t05ORl0QmdEF8OhVFnV0NY9YERLbd6rR+u069Q/BwDZkW8PZHdnAZRdJVqLrWvMc4vg5TA/xzcs5PkNPlAJE1FxiFBmlUiOysxjjUgCde3qC3v+ZVLCRWVkjTKkc9ulslnFiT08otIpHHYhybjTSJ/eoM+zPk1DUkrNLokauhEItj17EMEn8EFr+hnkzlWYC++eFEb/oCb7aJbYD+Dvif53GTSoqfbQTAzOzQF6qglnSBtFX/dPlX/JN5Xvs9EEIa+gmIf5TZJiHGbZPnvkP1bfawCjUm817QSFgb+7j9RP6GJX7+yKt3YYAtb+LF8DSN3dMwyx1g+cVVOcugE0/ynhLd+PKSqIfyAQJKdmdm84vrsqyPGw2rNObwu8o13tkSdPZOM7AnzbusQoyBINPhOk9dugjcbnIkswkaYTI=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV2PR12MB903269.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(23010399003)(366016)(11063799006)(18002099003)(261021121427099003)(261021123027099003)(261028144727099003)(261102123227099003)(56012099006)(261026121527099003)(261022105027099003)(261026140227099003)(261022075727099003)(261022115727099003)(261009223027099003)(261009221227099003)(38070700021)(10067099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?bmNBZUppSWhkSlV2ZCtOaWNPWG95ZzUzVG1sSGR6d1lrb1lMNVhXY0lBczdK?=
 =?utf-8?B?MFN1RDg3eGQ5R2x1OGh2R3dqZUdEVEhrZG5HME5Bb0NNd0dvWW5hWThKclZT?=
 =?utf-8?B?d1Q0eWZFQjFZT2RkZ2lwMWJGMXVXaWhzeitVY2cyemJvOCtqb3UzWExzRVl0?=
 =?utf-8?B?NHlLOFM5dGswMVRuUGdpWXlIOXRXODRjeTh0bDdWRVBGU2dqREtMSk5neEdM?=
 =?utf-8?B?QWY5cUFrRW42YTJiL0hMdmUyMmwreVJqcjh5a0FCV1Vxakxsbk1id3BGYUFB?=
 =?utf-8?B?V2JPeU1DZnRrdDMvTDFoeWdiekdITnk4VTNJUy9vRktTS0Q0L3N1Q0JWWUZa?=
 =?utf-8?B?ZWFoQVErcjArQllCZ1NGTm5LNmdRQzgvblYybUVhYTNHVzRZVzVvYjZyOE85?=
 =?utf-8?B?MnZMTGNSZSsva0x3aTR1c01qQ0QraTdTa1BxQ0NSZ1V6S1hQc0NWOW9DanZW?=
 =?utf-8?B?OUk2K0gvOTFQR1FxN3ZsbHNLNkovcHU4aHVpUG9EbWFheXdpd3VCK2JQaWVh?=
 =?utf-8?B?N0MvUFc4SnNtcDVaRXBLSzcvRFVvY2ZwcVNTaG9Ga3Rkc2hJMDdiT1dtL1hv?=
 =?utf-8?B?em00MmRROGJNVWczeDlVQ3VXbllCZmxWWitqbERhelo4QmFuRlllNjFlM1F1?=
 =?utf-8?B?U0FLU2gvZnFJNnBpZUZTREdHQXdJekNhRmN5bEZWeDVTa2dKWm9BLzN3RW5w?=
 =?utf-8?B?WmpGb1QrWEJUSFhGZWJEOGNNTFVzMXNWaDcyRitxUmlpYUdQT0QwRkx2Qm1H?=
 =?utf-8?B?bUxVKzBTVC9OS3lrT25sRU5wT0l1UnZMWllkM3QyOVhqNmxGak5pVm1jeTd2?=
 =?utf-8?B?YnBxZ0xlM1N6cjZYdjMyWXdHOUdHNFAxTTNhZjBpZXgvMXVFWE1SZUFrN1ZY?=
 =?utf-8?B?QUYyVWhOUjQvTzh1K1VzbU1oejI2bFBTOXdBL2pTUXZiT3hxQXRoRUFsVGpO?=
 =?utf-8?B?ZlhBN3F3Nm5NNG5oQ1BKOWVuUDRQTHIvYm8xUFd5ejA0U0lOMkZQeVB0YWEz?=
 =?utf-8?B?YWRTWGljcjNrWkcwWlVaTlJsUnNXdnhVa0o1VzRvSklUd1RneEZhcWlIcU9D?=
 =?utf-8?B?enhDbkRCQ0NOOGFXcDNjZkkzT0gyR3N0VjJtdVhuaXJrMGh3bk1jNGU1Ti9S?=
 =?utf-8?B?ZFU0SnZYbFZpWmVDSWZLZUJBR1Jaemc2QjVjdHpSamNVdUdnVmhLTnVIeDFY?=
 =?utf-8?B?bWNtZFpjNnpjWHlDMjA5dllpMUhNZndYUUxINHY1UG4xWDd4L3dTVS9oRG9o?=
 =?utf-8?B?bEZPUFhjOEcvdkN5eS9VL3pYb3hmQkNKbldhQ2grSUxla1NtQm9XeS9STm5m?=
 =?utf-8?B?NTRjalYwUkoxOFg4YUpTR2x3YnpZdElKd3RrbTdOT1BUVDZZYnh0TkFFa1ls?=
 =?utf-8?B?K3VPQjNxcTJYK3pGYThWR2lUVzZuMUk3UEF0bHJjN3dZMmpOOHY0UnEzdXJs?=
 =?utf-8?B?YWhuckhrc3M0cTZENVFzMlBpMjZGRHkyWE5YNWJITmppbEVZbDVHZmNhL2Jj?=
 =?utf-8?B?NE1vYzk0SlR4cEtNNGZrOWZZbDZRQUE3dXMrWlVwRUNjVVRyM2g1TkpXcE5q?=
 =?utf-8?B?dlk2V09veTFIN3hrc0l0V2FQSnVVM09oYW9laVVSNGdpTjZDclQ1MXkyZ3c5?=
 =?utf-8?B?aXRVenZUK3d1aE4vbzJXVXJTcTRPZGdyRVBpWVhHK0thb0hoMVozRE5lZ3JC?=
 =?utf-8?B?b3FCUGllVDArNHpFQUQvdXdWZDY1MkVSU3BqS0RpVVpZT1YvTEVrRlgvYlk2?=
 =?utf-8?B?RkNoOEhZb2xzQklJc09QMld6NVB3K1BSZlExMnFwVG9sU2FVQ3FUN3dhRFdW?=
 =?utf-8?B?WmZ4M01qdHhKVkR6bjlnKzFZcjZUUnhPNVVxUENpM0dDNTlXd1Nhd3dBc3ZO?=
 =?utf-8?B?N0xTdDJPV3p2RGR1eVJ6U0xOYXdTZkhLWllmaW8zdlZUZ0twN2w3T3l1dEtX?=
 =?utf-8?B?RHAyM0VtcWxGckZOSEI3MGw0anNmMUV4S2lXTU0ydkUvUzJWNUFxQ1h0MVFH?=
 =?utf-8?B?WkZPREdVb1NyS1hZQ2N4RXN3U0VPQ25zUFpoQWlzbHZQK3ZQQ0tlNitpRmdD?=
 =?utf-8?B?Y0dORXdZaUtsMFAwT1FiUHNYbVBtOWhIY0RnZFE3aDhOS0VkSHhQeml4dkpz?=
 =?utf-8?B?cTEwRDQ0VUEvODJqVDd0c2dwSmVid1kyV29BWE12clk4d2c2ZE5GQTNYRVEx?=
 =?utf-8?B?ZGVUTERPa1JkQmtENGRKV2l1MDgzM2c4QmswdEVpaG90SFhDZHNUVTZvRWd4?=
 =?utf-8?B?L0d4NVNTRXNHY0x0R0M4MGhXTmt1TkZIM1FJZUdKa25UY3NIdW9MYlZHSGVq?=
 =?utf-8?Q?2y/YvaH5uED36fLANY?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LV2PR12MB903269.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1814db84-9c39-4002-edb3-08df54ed0f12
X-MS-Exchange-CrossTenant-originalarrivaltime: 08 Dec 2026 05:35:24.6034 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: wp5fNagYYu0J00HyuvLtrP2NDYGYrgOzRBduCjUjFAEQI+0rpMpA3eGjIIimhQk2
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BY5PR12MB4082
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
X-Spam-Status: No, score=-16.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

RnJvbTogUHJhbmVldGggVmFsbGVtIDxwcmFuZWV0aC52YWxsZW1AYW1kLmNvbT4KCkEgbXVsdGkt
QUlEIEdQVSBpbiB3aG9sZS1HUFUgcGFzc3Rocm91Z2ggbWF5IGNvbWUgdXAgd2l0aG91dCBhIFZC
SU9TCmltYWdlIChBTURHUFVfVkJJT1NfT1BUSU9OQUwpLCB3aGljaCBsZWF2ZXMgbW9kZV9pbmZv
LmF0b21fY29udGV4dCBOVUxMLgpXaGVuIHRoZSBQU1AgZG9lcyBub3QgcmVwb3J0IFJBUyBjYXBh
YmlsaXR5LCBhbWRncHVfcmFzX2NoZWNrX3N1cHBvcnRlZCgpCmZhbGxzIGJhY2sgdG8gYW1kZ3B1
X3Jhc19xdWVyeV9yYXNfY2FwYWJsaXR5X2Zyb21fdmJpb3MoKSwgd2hpY2ggY2FsbHMKYW1kZ3B1
X2F0b21maXJtd2FyZV9tZW1fZWNjX3N1cHBvcnRlZCgpLiBUaGF0IGhlbHBlciBwYXNzZXMgdGhl
IE5VTEwKYXRvbV9jb250ZXh0IHRvIGFtZGdwdV9hdG9tX3BhcnNlX2RhdGFfaGVhZGVyKCkgYW5k
IHRoZSBwcm9iZSBvb3BzZXM6CgogIEJVRzoga2VybmVsIE5VTEwgcG9pbnRlciBkZXJlZmVyZW5j
ZSwgYWRkcmVzczogMDAwMDAwMDAwMDAwMDAyMAogIFJJUDogMDAxMDphbWRncHVfYXRvbV9wYXJz
ZV9kYXRhX2hlYWRlcisweGYvMHhiMCBbYW1kZ3B1XQogIENhbGwgVHJhY2U6CiAgIGFtZGdwdV9h
dG9tZmlybXdhcmVfbWVtX2VjY19zdXBwb3J0ZWQrMHg1Zi8weDEwMCBbYW1kZ3B1XQogICBhbWRn
cHVfcmFzX2luaXQrMHg2NTMvMHg4ZjAgW2FtZGdwdV0KICAgYW1kZ3B1X2RldmljZV9pbml0KzB4
MTY1ZC8weDI2OTAgW2FtZGdwdV0KICAgYW1kZ3B1X2RyaXZlcl9sb2FkX2ttcysweDE0LzB4ODAg
W2FtZGdwdV0KICAgYW1kZ3B1X3BjaV9wcm9iZSsweDI0Ny8weDY1MCBbYW1kZ3B1XQoKUmV0dXJu
IGZhbHNlIHdoZW4gdGhlcmUgaXMgbm8gVkJJT1MgaW1hZ2UsIGFzCmFtZGdwdV9hdG9tZmlybXdh
cmVfYXNpY19pbml0KCkgYWxyZWFkeSBkb2VzIGZvciBhIE5VTEwgYXRvbV9jb250ZXh0LgoKRml4
ZXM6IGNjMGU5MWE3NTUzMyAoImRybS9hbWRncHU6IE1ha2UgVkJJT1MgaW1hZ2UgcmVhZCBvcHRp
b25hbCIpCkNvLWRldmVsb3BlZC1ieTogU2FpIEFua2l0aCBBdmVyaW5lbmkgPFNhaUFua2l0aC5B
dmVyaW5lbmlAYW1kLmNvbT4KU2lnbmVkLW9mZi1ieTogU2FpIEFua2l0aCBBdmVyaW5lbmkgPFNh
aUFua2l0aC5BdmVyaW5lbmlAYW1kLmNvbT4KU2lnbmVkLW9mZi1ieTogUHJhbmVldGggVmFsbGVt
IDxwcmFuZWV0aC52YWxsZW1AYW1kLmNvbT4KLS0tCiBkcml2ZXJzL2dwdS9kcm0vYW1kL2FtZGdw
dS9hbWRncHVfYXRvbWZpcm13YXJlLmMgfCA2ICsrKysrLQogMSBmaWxlIGNoYW5nZWQsIDUgaW5z
ZXJ0aW9ucygrKSwgMSBkZWxldGlvbigtKQoKZGlmZiAtLWdpdCBhL2RyaXZlcnMvZ3B1L2RybS9h
bWQvYW1kZ3B1L2FtZGdwdV9hdG9tZmlybXdhcmUuYyBiL2RyaXZlcnMvZ3B1L2RybS9hbWQvYW1k
Z3B1L2FtZGdwdV9hdG9tZmlybXdhcmUuYwppbmRleCA2ZDk3Y2YzNTVkZTcuLmEwYjM2MTQ0M2Fl
ZSAxMDA2NDQKLS0tIGEvZHJpdmVycy9ncHUvZHJtL2FtZC9hbWRncHUvYW1kZ3B1X2F0b21maXJt
d2FyZS5jCisrKyBiL2RyaXZlcnMvZ3B1L2RybS9hbWQvYW1kZ3B1L2FtZGdwdV9hdG9tZmlybXdh
cmUuYwpAQCAtNjU0LDcgKzY1NCw4IEBAIGludCBhbWRncHVfYXRvbWZpcm13YXJlX2dldF92cmFt
X2luZm8oc3RydWN0IGFtZGdwdV9kZXZpY2UgKmFkZXYsCiAKIC8qCiAgKiBSZXR1cm4gdHJ1ZSBp
ZiB2YmlvcyBlbmFibGVkIGVjYyBieSBkZWZhdWx0LCBpZiB1bWMgaW5mbyB0YWJsZSBpcyBhdmFp
bGFibGUKLSAqIG9yIGZhbHNlIGlmIGVjYyBpcyBub3QgZW5hYmxlZCBvciB1bWMgaW5mbyB0YWJs
ZSBpcyBub3QgYXZhaWxhYmxlCisgKiBvciBmYWxzZSBpZiBlY2MgaXMgbm90IGVuYWJsZWQsIHVt
YyBpbmZvIHRhYmxlIGlzIG5vdCBhdmFpbGFibGUsIG9yIHRoZXJlIGlzCisgKiBubyB2YmlvcyBp
bWFnZSBhdCBhbGwgKEFNREdQVV9WQklPU19PUFRJT05BTCBkZXZpY2VzIG1heSBydW4gd2l0aG91
dCBvbmUpCiAgKi8KIGJvb2wgYW1kZ3B1X2F0b21maXJtd2FyZV9tZW1fZWNjX3N1cHBvcnRlZChz
dHJ1Y3QgYW1kZ3B1X2RldmljZSAqYWRldikKIHsKQEAgLTY2OCw2ICs2NjksOSBAQCBib29sIGFt
ZGdwdV9hdG9tZmlybXdhcmVfbWVtX2VjY19zdXBwb3J0ZWQoc3RydWN0IGFtZGdwdV9kZXZpY2Ug
KmFkZXYpCiAJdTMyIHVtY19jb25maWcxOwogCWFkZXYtPnJhc19kZWZhdWx0X2VjY19lbmFibGVk
ID0gZmFsc2U7CiAKKwlpZiAoIW1vZGVfaW5mby0+YXRvbV9jb250ZXh0KQorCQlyZXR1cm4gZmFs
c2U7CisKIAlpbmRleCA9IGdldF9pbmRleF9pbnRvX21hc3Rlcl90YWJsZShhdG9tX21hc3Rlcl9s
aXN0X29mX2RhdGFfdGFibGVzX3YyXzEsCiAJCQl1bWNfaW5mbyk7CiAKLS0gCjIuNDMuMAoK
