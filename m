Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDF57606A31A
	for <amd-gfx@archiver.kernel.org>; Sat, 12 Dec 2026 21:06:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=bz2xMBsy
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 681E210F0C7;
	Sat, 12 Dec 2026 21:06:54 +0000 (UTC)
Received: from CY3PR05CU001.outbound.protection.outlook.com
 (mail-westcentralusazon11013062.outbound.protection.outlook.com
 [40.93.201.62])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9A2E110F0C7
 for <amd-gfx@lists.freedesktop.org>; Sat, 12 Dec 2026 21:06:45 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tRwcOKmGJnP6rCEBv+U+dyAB9v/6JCojBQyxeozh5Q4EVThluIovwxJYQoXCrfcKuhycg1komDtO9Z6Pj7pUMnqR+nZ0E/M2+20T0PbQIgO/oi5AS+J1qLz32rJq/m5VJ/tByt80yE+/sYPHfS67sMSA0j8K+wZT8syn7DseWCSimkhGoOF5nGaYq6pYUprXbUhL6bxIMYKCcTaZTmqlH8THLa9jiSy+ciMQ6KLfIgJ+nZLIFJHK5OOoo1gsmkir/hP8cAd77weFdXp0eIPC6CXAwCSpdio0qQH12INyDxegC2YM36V3506ZsIEMfHt/UyiKXe8LceQ29QWJvmj4yg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=tG6XtrHMgvM3YAzDAxdnQHISXRdiZQHL+V+SBdKoay4=;
 b=BCDqJeU/APlbqct6lRCps4j2up1xV7k3glQPTHxR39AONF+cMRLYP4qoymcfqgMgGOLnVYy1hDgcmSsI3EOXVGkV8xOMno6r3Ace3CPyHjHrDTwdx6L3ltPGVsTqBc6BnHUOu0jdlgqLoThnoDYrIMvXtfvrmIpq4Ht7IKT1IuY/vVI+2XCm/bTU6tQ5Y3I2rLogIQpAmwSHKdFbPiBKMDMqej5cMBpjqApUQWjghus9Nwgpd8aORUSSuM0r3oB91sfzBWMim5/SgW1OSMy35fu94ctbHZQNTjDgjwXzokfUjaSoQvAiEFyD6NlfnKPU6AhbsqJePY0m7oOWdVFyNw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=tG6XtrHMgvM3YAzDAxdnQHISXRdiZQHL+V+SBdKoay4=;
 b=bz2xMBsycf6CDFRZ3NN9CmGo9lX4XFB7Y1EsjY2DI9aylpUeLGU20wKMHd4J/hmP9rRSc7OYPB2eVPPBGMZIgNJLh0AYiaEAuktzggIAOx9qH4ASXYfsF4MYoHeWIY1O+EncukIzv7TfJrtRT6LC3riqd57FFULvC8gSYXP1qxc=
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
Subject: [PATCH v2 5/7] drm/amdkfd: reject the render fd of another GPU in
 ACQUIRE_VM
Thread-Topic: [PATCH v2 5/7] drm/amdkfd: reject the render fd of another GPU
 in ACQUIRE_VM
Thread-Index: AQHdinyojCrdgk/l/U6HsQmEs5nWZQ==
Date: Sat, 12 Dec 2026 21:06:29 +0000
Message-ID: <357d4b146901e23b99f7f108a846c5b705c3fef9.1797109217.git.praneeth.vallem@amd.com>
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
x-ms-office365-filtering-correlation-id: 45ce40e2-a58a-480e-85b2-08df5893cb7d
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|376014|1800799024|366016|23010399003|18002099003|22082099003|38070700021|10067099003|56012099006|261026121527099003|261028144727099003|261026140227099003|261102123227099003|261021123027099003|261021121427099003|261009223027099003|261022105027099003|11063799006;
x-microsoft-antispam-message-info: 045NjqSf/rLNbm1DQ4O9FTWEZoqrVrhxpSbxDbArgr03jEIl1jteYWwwDcDIqTn5DLH8S2taoSSzHBTXIfpqHsgO0AWno/IGqdwgsZmKj5zgK1tVrzt2OFZV4LZCeU5C9+IEW2n39jxuPmXJTT/m67uvbEcGejPcZK5GENb7jRBNgDCMMSSQhRTF7hSZHQFjA5fiWwaSxQGfx/behGgZCAmEUMvmkNP/mUl6FEj8Ifo0yLmmQ9bPifG8wFXKKjDwQc9q88QVaHj7CYvN2jzIw5PNHVQlKe/v+hYIfZxKySwGR9NTOM8Pib2F7343HzbCyMcFVJFdxrGobhGPt7MSDTZoMbq9z72sPm+Si0L677k5DeWfulPJLT7aY4hOyBo2e0K/ao8DoWkXv/FM5kp9Z3vdA5NPubbz+0lXRR6QOSUKY8+DRyS7aSx6Cu0N7lSHKdC1W8AhB8B2tsnvu0wXikAHxWTfqGKopk4ZSy/rs0RBKjbD5kFf8f1zzKvpjCgpcjmd78FSduS/FxCDqw9BJH2dXG8Cgbjp6oFSRQn/AgRlHb70wovp/SCpPnlwoI5W8Hjh6d38rnF1uqEuweuGRz3G12wBPqCRzNj0ciBpkiW8DX8NJZjYXxKO5ui58sxOUvIolpLiVbDykFSAkN19sy3k6R7zTkcaL9KglJgv8pdqzdmFJXcIm6g0vX0DOKnReA9FSTthPDw6Jz9Vs4LIOwce+isNF2bl4AI+O2GricA=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV2PR12MB903269.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(18002099003)(22082099003)(38070700021)(10067099003)(56012099006)(261026121527099003)(261028144727099003)(261026140227099003)(261102123227099003)(261021123027099003)(261021121427099003)(261009223027099003)(261022105027099003)(11063799006);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?WlVhc3R1ekVKcTVZY3ZNcENlRStld2Z2cXo2MHFIb2UycW4wWkx3RVJkbEs2?=
 =?utf-8?B?YndJbFhQNk9CZERRaXlRVWtTTU5ESWZpNWFVOFRWaXoyQWJIbDZ0c013UFg3?=
 =?utf-8?B?clBNQWdqUkdqcGs3WHF1azUyQk11KzZLWitOSEF1aFRmeVg4RTNFUzJKY2Zq?=
 =?utf-8?B?L3pOTXJ5ajJickdWeGxCVitibEl6a0oxVk01Njg2Q1JxVVlybm1RVkhEZE5V?=
 =?utf-8?B?bnBpeGpaYkZ1cGNHa0x1QUFBSGlsdzl3ZlVLYWhmNDB4dC92NTBGaWtYcUtH?=
 =?utf-8?B?OUpONHFwRE1HU1QwL0xzS2lhTW5xc2VJcUlZUDc4K1JJMS8za3NPblFVTGhB?=
 =?utf-8?B?ZU1kRlNGSjZIOGNsbmhka1UvVitaNW4rbktpZW9mUXcrUGVKK3ljNktlQ2xa?=
 =?utf-8?B?cDJ4T1BLTFVWTGhIanJZR3pqdHEzaVd2L3FtdGs4aWlsT2FOQWUxdDhBdzZG?=
 =?utf-8?B?WnozSGxxS0VoSUY2cWIwTXc1TTFDMTNCTmVFTFZ2dmUzM1dZKzdpeGl4WS9H?=
 =?utf-8?B?Z1F0d3RIQVZxcmVydjdxbXVHRVduVThoaTk2M2xMeDNWMHROUHhBQ3U1dTEw?=
 =?utf-8?B?blhqWnJhcXN2dkJ6cUdHa0xuc21GaTh1SmFJank2RmhpYnJqdnNzWUtOaHVu?=
 =?utf-8?B?VFhJUDVGZjEwWDhNTnViQzlJWVlSMEhXVkNHUGc0Q05vTTIwQXRlRUI4ZWJJ?=
 =?utf-8?B?MFB1Qm5QZ0RnY1d5TGR2Q2tvUjBvN09wU01TQlUyZ0hLVlJ5ai9WMzJ4Z2Z4?=
 =?utf-8?B?cXZyN2hlTHFPM1VKUVlqY25PODYyWWZJQVoxVkhOR1Z6TldjVE1nS1VVWDU2?=
 =?utf-8?B?eGlzUG5Xa2dKSEFlSkF4TVNCZkJTdkJJZHJMdnB3cGVpNVN2cHhvVVZ0bVhY?=
 =?utf-8?B?OUJQcWo3Sk12UTE2ZkhROFFicVpmNFVTalJZTWZ0TmprWlNXNE8yM0NESmdo?=
 =?utf-8?B?am9JdWp5N1NETnhlMENOVWU1Ky91alZ5dEdhdi9WQjhIK0xrazlXcnJoWGxI?=
 =?utf-8?B?dlZlV2NBMHlxMXFoNitRSjVLNTE2QWV2clh0ZjJjMUdySXJiV3lUdERQSndv?=
 =?utf-8?B?enNvTEgwNUMrUFdKM1BHeExReDA4M3NCb3cyMzVpaWYwR2JIZVhtVzZWODNK?=
 =?utf-8?B?cjIzbytra00vRHI4U0FaVGFIUGY1ZFJaQW14b05EcmViUHFTTjVOcEhtRlpn?=
 =?utf-8?B?S3B5Wm8rc3hJSXBlRGhkVjFlb05LREtoQlBEMTZuWTNRaEF2TTExcEJZZmFa?=
 =?utf-8?B?c1YxNmJPLzZsbXNjNldxb3VGWkJKRHpEd05JSGRlTUFoZ3lCNGpKUThoalZD?=
 =?utf-8?B?d3pDQ1V3dEJpNDhmREJuNjJ0Uk16LzM5RjBjRDFHSXlwdXVDd2ExMk8rK2VI?=
 =?utf-8?B?MCt0RXRJKzhvOWdBVjRqV21EeU9lWXJWUU1xL3craVN1OW9ZS0lPR3daL1RD?=
 =?utf-8?B?YktMN01xb3duMFRoRVE0Y0x5U2tJVWRXaE0zdWliNmFvZGE2YmdLTE5RN2JQ?=
 =?utf-8?B?TGd4S2tROVlDRTBJNUJSUHl6SnNGY2llcXgxREpIemh5NmwrVEtlUHBRUU9V?=
 =?utf-8?B?KzJCd3dyQUhoVWtOMzNkd0dRRWpYaExJZjZzZFYyQW9Nalk2Q3R5UmliNmFT?=
 =?utf-8?B?VHVMd1lxMXJXREZKSGJSZ0R1UEdOcFEwUHdyUzdxTHB2azdsVGxvM0VTOXB4?=
 =?utf-8?B?b0JwdlhOcXVsNHNuVTYzMjA3czZsQzc5M2dqaFpEZldmTEU1ZVhweTMyYUxZ?=
 =?utf-8?B?Zk9WV2dOZ1dkU05WVnNrbzdoQlpCcGJSUXFneFdSei9IR2FuUTdOR3RvUFlk?=
 =?utf-8?B?QmVTNS9LSWMzOURuMVBadXhON2RldkxpTU5NeDg5dE9MWm9tNklJZXMrbDBj?=
 =?utf-8?B?RUR3Uzc4OUIxdDBDOWtJYmNQb09kR2JXK1hWTFdPalRaVitjM2NiNjhlb3FV?=
 =?utf-8?B?a0trNjVYVTlCcXVJcjJ6ME1OSmlOUmRIYUNoc05UNWptTkRkekhnN25INDNZ?=
 =?utf-8?B?OXpkMWZOT09IYkhWQXpYUTVDR1gwVEsyN2dlQ09YWXdXVTFtWmVueHFDd2dx?=
 =?utf-8?B?VHdsV0FTTEZrdk10Ulh2WWVjVExROEQyOHc2aUJPSHl6Qzc3Uyt6dld5d0xx?=
 =?utf-8?B?cUxiVnJzQ2JrdWlMclhjUFZuUjdNdTgvR3BqZFh2bVRVaFNqbDFKekxkRlVo?=
 =?utf-8?B?TE9lSUUwSWtJbFZrT0R0UkJyWHJJbWhnOCtzMkZYcDVJd2xUdWNqbExBb0Rl?=
 =?utf-8?B?NWphblI5eElVMTI0Y25IaVZNZEp3SmQ1UVpudlV5U0g3MDBxb3oxYXNGRXpq?=
 =?utf-8?Q?Yw++6tgHmqlg8VNoqT?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LV2PR12MB903269.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 45ce40e2-a58a-480e-85b2-08df5893cb7d
X-MS-Exchange-CrossTenant-originalarrivaltime: 12 Dec 2026 21:06:29.4472 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 8e7XT0a31AM6git77A1r43uTfBG2uhZ1wh8tKQ+PfAPvF9BOYFVNk9aVff8sYz6Q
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

a2ZkX3Byb2Nlc3NfZGV2aWNlX2luaXRfdm0oKSBvbmx5IGNoZWNrcyB0aGF0IHRoZSBmaWxlIHBh
c3NlZCB0bwpBTURLRkRfSU9DX0FDUVVJUkVfVk0gaXMgYW4gYW1kZ3B1IERSTSBmaWxlLCBub3Qg
dGhhdCBpdCBiZWxvbmdzIHRvIHRoZQpHUFUgb2YgdGhlIHByb2Nlc3MgZGV2aWNlLiBBbnkgcHJv
Y2VzcyB3aXRoIGFjY2VzcyB0byAvZGV2L2tmZCBhbmQgdHdvCkdQVXMgY2FuIHBhc3MgdGhlIHJl
bmRlciBmZCBvZiBHUFUgQSB3aXRoIHRoZSBncHVfaWQgb2YgR1BVIEI6IHRoZSBjYWxsCnJldHVy
bnMgMCwgYW1kZ3B1X3ZtX21ha2VfY29tcHV0ZSgpIHJ1bnMgd2l0aCBCJ3MgYWRldiBvbiBBJ3Mg
Vk0sIEEncyBWTQpiZWNvbWVzIGEgY29tcHV0ZSBWTSBhbmQgQidzIHByb2Nlc3MgZGV2aWNlIGtl
ZXBzIEEncyBmaWxlIGFuZCBWTS4KTGF0ZXIgS0ZEIGFsbG9jYXRpb25zIGFuZCBtYXBwaW5ncyBv
biBCIHRoZW4gZ28gdG8gdGhlIFZNIG9mIEEuIENSSVUKcmVzdG9yZSBwYXNzZXMgaXRzIHJlbmRl
ciBmZHMgdGhyb3VnaCB0aGUgc2FtZSBmdW5jdGlvbi4KClJldHVybiAtRUlOVkFMIHVubGVzcyB0
aGUgZmlsZSBiZWxvbmdzIHRvIHRoZSBEUk0gZGV2aWNlIG9mIHRoZSBwcm9jZXNzCmRldmljZS4g
UGFydGl0aW9uIHJlbmRlciBub2RlcyBwb2ludCBhdCB0aGUgRFJNIGRldmljZSBvZiB0aGUgd2hv
bGUKR1BVLCBzbyB0aGUgcmVuZGVyIGZkIG9mIGFueSBwYXJ0aXRpb24gb2YgdGhlIHNhbWUgR1BV
IGlzIHN0aWxsCmFjY2VwdGVkLCBhcyBiZWZvcmUuIEFsc28gZHJvcCB0aGUgc3RhbGUga2VybmVs
LWRvYyBhYm91dCBhIE5VTEwgZmlsZSwKd2hpY2ggYW1kZ3B1X2ZpbGVfdG9fZnByaXYoKSBoYXMg
cmVqZWN0ZWQgZm9yIGEgbG9uZyB0aW1lLgoKRml4ZXM6IDVlYzdlMDI4NTRiMyAoImRybS9hbWRr
ZmQ6IEFkZCBpb2N0bHMgZm9yIEdQVVZNIG1lbW9yeSBtYW5hZ2VtZW50IikKQ28tZGV2ZWxvcGVk
LWJ5OiBTYWkgQW5raXRoIEF2ZXJpbmVuaSA8U2FpQW5raXRoLkF2ZXJpbmVuaUBhbWQuY29tPgpT
aWduZWQtb2ZmLWJ5OiBTYWkgQW5raXRoIEF2ZXJpbmVuaSA8U2FpQW5raXRoLkF2ZXJpbmVuaUBh
bWQuY29tPgpTaWduZWQtb2ZmLWJ5OiBQcmFuZWV0aCBWYWxsZW0gPHByYW5lZXRoLnZhbGxlbUBh
bWQuY29tPgotLS0KIGRyaXZlcnMvZ3B1L2RybS9hbWQvYW1ka2ZkL2tmZF9wcm9jZXNzLmMgfCAy
MiArKysrKysrKysrKysrKystLS0tLS0tCiAxIGZpbGUgY2hhbmdlZCwgMTUgaW5zZXJ0aW9ucygr
KSwgNyBkZWxldGlvbnMoLSkKCmRpZmYgLS1naXQgYS9kcml2ZXJzL2dwdS9kcm0vYW1kL2FtZGtm
ZC9rZmRfcHJvY2Vzcy5jIGIvZHJpdmVycy9ncHUvZHJtL2FtZC9hbWRrZmQva2ZkX3Byb2Nlc3Mu
YwppbmRleCBhNWVjODIyMDc3YjYuLjBlNjI1OTNmM2Y0NyAxMDA2NDQKLS0tIGEvZHJpdmVycy9n
cHUvZHJtL2FtZC9hbWRrZmQva2ZkX3Byb2Nlc3MuYworKysgYi9kcml2ZXJzL2dwdS9kcm0vYW1k
L2FtZGtmZC9rZmRfcHJvY2Vzcy5jCkBAIC0xOTM5LDEzICsxOTM5LDEyIEBAIHN0cnVjdCBrZmRf
cHJvY2Vzc19kZXZpY2UgKmtmZF9jcmVhdGVfcHJvY2Vzc19kZXZpY2VfZGF0YShzdHJ1Y3Qga2Zk
X25vZGUgKmRldiwKICAqIGtmZF9wcm9jZXNzX2RldmljZV9pbml0X3ZtIC0gSW5pdGlhbGl6ZSBh
IFZNIGZvciBhIHByb2Nlc3MtZGV2aWNlCiAgKgogICogQHBkZDogVGhlIHByb2Nlc3MtZGV2aWNl
Ci0gKiBAZHJtX2ZpbGU6IE9wdGlvbmFsIHBvaW50ZXIgdG8gYSBEUk0gZmlsZSBkZXNjcmlwdG9y
CisgKiBAZHJtX2ZpbGU6IFBvaW50ZXIgdG8gYSBEUk0gZmlsZSBkZXNjcmlwdG9yCiAgKgotICog
SWYgQGRybV9maWxlIGlzIHNwZWNpZmllZCwgaXQgd2lsbCBiZSB1c2VkIHRvIGFjcXVpcmUgdGhl
IFZNIGZyb20KLSAqIHRoYXQgZmlsZSBkZXNjcmlwdG9yLiBJZiBzdWNjZXNzZnVsLCB0aGUgQHBk
ZCB0YWtlcyBvd25lcnNoaXAgb2YKLSAqIHRoZSBmaWxlIGRlc2NyaXB0b3IuCi0gKgotICogSWYg
QGRybV9maWxlIGlzIE5VTEwsIGEgbmV3IFZNIGlzIGNyZWF0ZWQuCisgKiBAZHJtX2ZpbGUgaXMg
dXNlZCB0byBhY3F1aXJlIHRoZSBWTSBmcm9tIHRoYXQgZmlsZSBkZXNjcmlwdG9yLiBJdCBtdXN0
CisgKiBiZSBhIERSTSBmaWxlIG9mIHRoZSBHUFUgb2YgQHBkZCAob2YgYW55IG9mIGl0cyBwYXJ0
aXRpb25zKSwgb3RoZXJ3aXNlCisgKiAtRUlOVkFMIGlzIHJldHVybmVkLiBJZiBzdWNjZXNzZnVs
LCB0aGUgQHBkZCB0YWtlcyBvd25lcnNoaXAgb2YgdGhlCisgKiBmaWxlIGRlc2NyaXB0b3IuCiAg
KgogICogUmV0dXJucyAwIG9uIHN1Y2Nlc3MsIC1lcnJubyBvbiBmYWlsdXJlLgogICovCkBAIC0x
OTUzLDYgKzE5NTIsNyBAQCBpbnQga2ZkX3Byb2Nlc3NfZGV2aWNlX2luaXRfdm0oc3RydWN0IGtm
ZF9wcm9jZXNzX2RldmljZSAqcGRkLAogCQkJICAgICAgIHN0cnVjdCBmaWxlICpkcm1fZmlsZSkK
IHsKIAlzdHJ1Y3QgYW1kZ3B1X2Zwcml2ICpkcnZfcHJpdjsKKwlzdHJ1Y3QgZHJtX2ZpbGUgKmZp
bGVfcHJpdjsKIAlzdHJ1Y3QgYW1kZ3B1X3ZtICphdm07CiAJc3RydWN0IGtmZF9wcm9jZXNzICpw
OwogCXN0cnVjdCBkbWFfZmVuY2UgKmVmOwpAQCAtMTk3MCw2ICsxOTcwLDE0IEBAIGludCBrZmRf
cHJvY2Vzc19kZXZpY2VfaW5pdF92bShzdHJ1Y3Qga2ZkX3Byb2Nlc3NfZGV2aWNlICpwZGQsCiAJ
cCA9IHBkZC0+cHJvY2VzczsKIAlkZXYgPSBwZGQtPmRldjsKIAorCS8qCisJICogUmVqZWN0IGEg
RFJNIGZpbGUgb2YgYW5vdGhlciBHUFUuIFBhcnRpdGlvbiByZW5kZXIgbm9kZXMgcG9pbnQgYXQK
KwkgKiB0aGUgRFJNIGRldmljZSBvZiB0aGUgd2hvbGUgR1BVLCBzbyBhbnkgcGFydGl0aW9uIG9m
IGl0IGlzIGFjY2VwdGVkLgorCSAqLworCWZpbGVfcHJpdiA9IGRybV9maWxlLT5wcml2YXRlX2Rh
dGE7CisJaWYgKGZpbGVfcHJpdi0+bWlub3ItPmRldiAhPSBhZGV2X3RvX2RybShkZXYtPmFkZXYp
KQorCQlyZXR1cm4gLUVJTlZBTDsKKwogCXJldCA9IGFtZGdwdV9hbWRrZmRfZ3B1dm1fYWNxdWly
ZV9wcm9jZXNzX3ZtKGRldi0+YWRldiwgYXZtLAogCQkJCQkJICAgICAmcC0+a2dkX3Byb2Nlc3Nf
aW5mbywKIAkJCQkJCSAgICAgcC0+ZWYgPyBOVUxMIDogJmVmKTsKQEAgLTE5ODEsNyArMTk4OSw3
IEBAIGludCBrZmRfcHJvY2Vzc19kZXZpY2VfaW5pdF92bShzdHJ1Y3Qga2ZkX3Byb2Nlc3NfZGV2
aWNlICpwZGQsCiAJaWYgKCFwLT5lZikKIAkJUkNVX0lOSVRfUE9JTlRFUihwLT5lZiwgZWYpOwog
Ci0JcGRkLT5kcm1fcHJpdiA9IGRybV9maWxlLT5wcml2YXRlX2RhdGE7CisJcGRkLT5kcm1fcHJp
diA9IGZpbGVfcHJpdjsKIAogCXJldCA9IGtmZF9wcm9jZXNzX2RldmljZV9yZXNlcnZlX2liX21l
bShwZGQpOwogCWlmIChyZXQpCi0tIAoyLjQzLjAKCg==
