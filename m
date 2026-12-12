Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E66B5606A31A
	for <amd-gfx@archiver.kernel.org>; Sat, 12 Dec 2026 19:01:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=tYkZseyz
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8832310F053;
	Sat, 12 Dec 2026 19:01:36 +0000 (UTC)
Received: from BYAPR05CU005.outbound.protection.outlook.com
 (mail-westusazon11010063.outbound.protection.outlook.com [52.101.85.63])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6A9B010F053
 for <amd-gfx@lists.freedesktop.org>; Sat, 12 Dec 2026 19:01:30 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=C94hNU7aIiJVMHili0Pgl6fb1WEIEdK9qzxi7xD2OTe1usejAOdTF6KosL8wgxBcCKBoTSp2/kj+htE93X2dliJ7mdqknWIruaUZnX/wWjCX73EnMhDd/lutZN4J0BpDwGF8UkAyTcEGra+b67+RDs+0PLNpeJ2DFDeOy67HPuWq9g0Y8saJJAxbU9juHCwFi+ARx1nFdI+BM9IiYZiBmZUvXs6FQODeUdEKXdsaSFTKcj7ug9UqiAs7muI+FVD7rAadXlVDEt7PuTgqI65wf0KVV9UeiEVU6CtCZEcXojjhhkwmsWTYj3idIwRjQby8Ao/svfDiLwHELeYiO1patg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=jhViiK9sQAZ6eUDBRzQCwzcmpZBq6qNW4sGi5/27Taw=;
 b=LSWjgPQKyA+uFqHeixxahl3SDXyq6rfkgrK7ldCKYm7fxSBoPc0YwQlOUb9LOkB1+iTrRbkIpZaA2Cz9ASjDrCMvGqYLAynycDul5bxNN1AzezLMM0/22/lvVCmak8+rLJ4ArUcVWuRw4mXK1ZTrqs1kymIkP0z9KQBCBcgsLQCA+WY8dEzTYCsj72KeZr5CVn05xRGJLgT+TBgF3D3hAG7XqAxek3Nv2VZqCV8p9wGr89UnbVx75SfMPl/3pYB21pF1Qr1dOnG9tu1NP1VmzJbmmcGSlbLChwyK3FFy9XxyAqC45LqSdHvKjaDCRXNHrciXgouI9/oqhFY7Hzb+bQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=jhViiK9sQAZ6eUDBRzQCwzcmpZBq6qNW4sGi5/27Taw=;
 b=tYkZseyzUCAqd721z/zVyMKeIj0wLRWOTwRgz1RZileX3kao9HqLZGyk6ugFDv3wAjN6ns1e4iPHy99XCX3m1OURI8eHRvRxaTOjE8+Fe44mASbj0GPYEWJTz5Go8dQOJkQqppD9RiU8Z00rLdez6Zzoah+hsrqrh6ZozcNPhVM=
Received: from LV2PR12MB903269.namprd12.prod.outlook.com
 (2603:10b6:408:40f::22) by CH3PR12MB8726.namprd12.prod.outlook.com
 (2603:10b6:610:17b::15) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Sat, 12 Dec
 2026 19:01:07 +0000
Received: from LV2PR12MB903269.namprd12.prod.outlook.com
 ([fe80::29c8:652e:e2b0:4dd1]) by LV2PR12MB903269.namprd12.prod.outlook.com
 ([fe80::29c8:652e:e2b0:4dd1%4]) with mapi id 15.21.0688.013; Sat, 12 Dec 2026
 19:01:05 +0000
From: "Vallem, Praneeth" <Praneeth.Vallem@amd.com>
To: "amd-gfx@lists.freedesktop.org" <amd-gfx@lists.freedesktop.org>
CC: "Kuehling, Felix" <Felix.Kuehling@amd.com>, "Deucher, Alexander"
 <Alexander.Deucher@amd.com>, "Koenig, Christian" <Christian.Koenig@amd.com>,
 "Yang, Philip" <Philip.Yang@amd.com>, "Averineni, Sai Ankith"
 <SaiAnkith.Averineni@amd.com>
Subject: [PATCH 0/6] drm/amdkfd: argument checks in the GPUVM memory ioctls
Thread-Topic: [PATCH 0/6] drm/amdkfd: argument checks in the GPUVM memory
 ioctls
Thread-Index: AQHdimsjEj0mnzTe3kiH6qeFh15RWg==
Date: Sat, 12 Dec 2026 19:01:05 +0000
Message-ID: <cover.1797102002.git.praneeth.vallem@amd.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: LV2PR12MB903269:EE_|CH3PR12MB8726:EE_
x-ms-office365-filtering-correlation-id: d85c9cfe-2e45-4245-831e-08df58824612
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|56012099006|11063799006|261009223027099003|38070700021|18002099003|261102123227099003|261026121527099003|261021123027099003|261021121427099003|261022075727099003|10067099003;
x-microsoft-antispam-message-info: S62ns+um5m5hKiubHXeEheIUv+KghFJKktu8VIpA5rRyHArLJySM0ID1w7SC/tm8ALHRR0uSK7LCk1DO5CDfEasUeetVGeaueSS1UYAoucCagdmyLSV9ok86psL9AvDjxsJ33bv658coh1rqcJvdROSyJzq9bgMdk5OaqwOWMC9/FSVAhw36NudajO2PHzaPKwJE4LUnUp5N8P4VY8iq8xtoG4XwhaQtspRf0AFghvsBlTSQSJoIW8OdF63g2xPEbfK6d4v3goqLt8Nl2NNgF8qcXsI3krR7VkWoHZh1XehtHLmS/v6EPNnbg04+QQ9DvRwi3ZDnUPItL0B1JGWAwtB8+rGmMDoeek6GKw7IbgIIS+tHQh7O/gyyJyYySL0NcEXTcJ86A0BmDOcM/4GbIrxhVh8MLQRVSu83AFBvibvvgvf3tiXQ+7RQXVJB5f0AgiMECLmwsSnBDo2UMh4LycFkBRcPcWafZ5oNF9E22DrXK+LXqOKga9WCOryUsdc6zV389oRRVT9WpIHfDjtxB09+nNUhLc1a2DeAbS587Q7ZtwVvzXEZlH9372HMNYUiE99fTxjpnmYuCQg+OjhC/9L5YGIFWLHWcluTRoRY4UWh35cb07bmq3znVFbpvDJr9TBKJuG+zICgTWqpuJLdebevnJk/L+PQrBMz2vYXbDUzU91lf3W39+AMT+TYLAUd1A3+xo0kyp3hG4uC9waQhmu1O+YQkx029zOqe8Pu/DY=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV2PR12MB903269.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(56012099006)(11063799006)(261009223027099003)(38070700021)(18002099003)(261102123227099003)(261026121527099003)(261021123027099003)(261021121427099003)(261022075727099003)(10067099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?aUZOVzdYZUFneHVHTDFXbTlQeGJibFFuRW0vR1RpcmY5Q3hteXpQcGY3MW9l?=
 =?utf-8?B?TXJYaFd6SXVuZmpuQVJROFR4SzVhMG9WY3V4OWZMOE5qY0RTTlBrOVUwK1F0?=
 =?utf-8?B?Q2pKSmtxblQvSnYzM0dXbVlMK2RNQU0wNy9Cb1dTSkJtS2R3NEVjdU9qRHF3?=
 =?utf-8?B?YUMzYm5qbVE0OGdlRGh1YVo4eEtpaDRTdmpNRmpmaEVhVVk5dnRHdWFTQ1lv?=
 =?utf-8?B?YThlLzNrbzdkWWF4b2hucmgvTVoyajdnb3VDYVJGaDlKNVZPdjhQRjIyMklW?=
 =?utf-8?B?QWhhakF6RFpCNlUxRWdWNU9POC91ZDg0UTVVZlRTYlM5RHpoV2pvWTZXaG4y?=
 =?utf-8?B?Q2V0SVpZSndkL2pvR2xxbGc4YVF1K0lldzU3NjhGd281NHQrWkQ5cHVYbmpv?=
 =?utf-8?B?UTVOdXFiM2tKZ0VpdGdkUitrSkVnVytFbVN6LzZRQmt0VWdMSEZrUTBObUtT?=
 =?utf-8?B?aFg4M0xVbjNCbC9QK08vR0VXSkhIVXFuZjlQOFVTTkFZWFNDRGprNFk3MnNG?=
 =?utf-8?B?cEl1QllwZDE3VFZJUlpMN25DamJadEluVSs1YzVCSTRHZ2k3TURwNjVHdnh1?=
 =?utf-8?B?SWpjYnltYjZKaW5MWm1WeHdUK3o4UjRXUUZEYzRVeXlSWWtPZXJXbUJtQzF3?=
 =?utf-8?B?YnNaeGtWRkVWOG1ScWxWU2xXb2pFdmx4MmdqTVBSdTdDV1RuV2VTd09CTXUr?=
 =?utf-8?B?bm93Qkp3MnpFTFJGQXpsYy9UcURMTUVUMWx3NE9GbnM1L1kzSjlldjZCWUhE?=
 =?utf-8?B?Ym5XTEJ5VWsrbTROb1k5SHlqb2gxekl1TUpISWpoVHRsS3dVTjFwZmNSOGh6?=
 =?utf-8?B?TlN5MzZXV3BtSDBzajJWd0hqaHRSRkNiRGh5bnNmTUJqVXFaazNVZVBCM0k3?=
 =?utf-8?B?cTUydGtDMTFkbE9NRE15SmhhQVl1TFRScXVYTjVEcS9GU0ExTkI3bU5nOEo1?=
 =?utf-8?B?c0lmclpCdEdsZUE2TXhuQlY5SWJDSVgyMVZoUTU4NnFuaFJLRHRzRXdoSEZW?=
 =?utf-8?B?UWU0ZWJDaWN2VzU0bytBTEVJNGdRaTgva3hsV1FHMEdnZ2I4ZDNKalllRHpY?=
 =?utf-8?B?YlNsU1lCYlF5czNJTHg2Yks1cUp5M1VKZ1lDMUhWZWZnQVI2M2JjamJyUDNo?=
 =?utf-8?B?Wms5elF5QWVNenBuYXNqTE02NFlQK1dMc2hRV1I0SG5uM1BFaWpFWUd2YnF3?=
 =?utf-8?B?MVJPQXg2NVNSNCtyak5tMFpKSWFtZkx2cVN6Rzk2RldUa01CZDYwWDBQVDYx?=
 =?utf-8?B?cDhRazlROFpKbVBxb3Z5QVVUUEg4cEt2dE9GYWppdHNJYWNzTjRiT0dqdk9l?=
 =?utf-8?B?V3ZKbjVhL000YWpIdUw3cGdOZXQ0VWZOTzdWVGpQWGUrUnlOd0o4WUVJY2lN?=
 =?utf-8?B?QkFoSWdEa29DcSs0eDVBSWRNZDJXTTVPUkdpUEdTNkowS1MvSllPN0d4M0Vx?=
 =?utf-8?B?Wk0vQXduR1RBL3VtRkNUVGhaaTBDNjF1SzNDUTVPMkp5dkVPWkgvbmZNRzcr?=
 =?utf-8?B?R0wvdGlNdEtyQThHNSsva0lNamd4ZGo5NVVPWktvRmd3MGx5cm51bVBnaWli?=
 =?utf-8?B?M3hwMXZpTWhDT2Z4Q2o3ZTJESkRUNCtDTDc3VW54cHB3ZjVQb1BhcTVzbmFN?=
 =?utf-8?B?aXNhZ0V6clpBRnpXTXVOeXZkUU9nRFFsRVNwVVVXSW4wTTBmSEpRclFMWVBP?=
 =?utf-8?B?cUVmN2lGTStKNDRaSkFTZkd6SUlIZFVvV1pTQ1k0NG9VbVB5ZVdFYXU1K25o?=
 =?utf-8?B?cDVRNEg3WU9IclQ5SzdqOUlkK2FYWWViSDYzREVZSGVWdUxrb29MTkZkZTI5?=
 =?utf-8?B?MUtZbmxXSG5iZVNwMG1yeHdFbWZBL05RVi8xbjZ2WWw1RmtPalFYVndsTXNO?=
 =?utf-8?B?VTJZeHY3cS81SE11TFR2WURKajNiV3dLYWVybW8rZ2VHb3B5MnhNSWQ2MHBH?=
 =?utf-8?B?L28yMXRtdHNiVXBaSVJ2Z0UrcDBhbzBwVlVTUUlVcWJhanE5MVhVYk5aN09w?=
 =?utf-8?B?SUFaVTNZUFRUVzg4OTBsQXdPN3QyL2Y5bEpET1ExRWxsQXlJOTNxaGlTOU8z?=
 =?utf-8?B?QU1Scjk5YlZzNkNSSFpsbWVaUzNyUW9tVDJ0UE90NXFkUlV1U1ZqM0NIN014?=
 =?utf-8?B?aGxjY3FwZmx4dXFZOFZiN2pLcWUwTENsZGZVeDBlYVJWbWZBZkRMTXJwVHRN?=
 =?utf-8?B?SksxYUpZYzFVRHoreWdrQ0Nnby8rRVA4b0tjUWZDT283dmtwaHlTWkYwUXBF?=
 =?utf-8?B?elRWSW9rbXN2dFRBcVVoVTYvZlZ5Q2laU3VDanJTbUE5Q2x6YmlOaXZEeTQv?=
 =?utf-8?Q?59/KVXazT1DWFsp1nw?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LV2PR12MB903269.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d85c9cfe-2e45-4245-831e-08df58824612
X-MS-Exchange-CrossTenant-originalarrivaltime: 12 Dec 2026 19:01:05.4096 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: BJcj1zuLdCaxq5CMlyvnonG3LvaARZzUOxnUucJmmNdKE41jWNY+9m+rNDYAfuxE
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhpcyBzZXJpZXMgZml4ZXMgbWlzc2luZyBhcmd1bWVudCBjaGVja3MgaW4gdGhlIEtGRCBtZW1v
cnkgaW9jdGxzCnRoYXQgYW55IHByb2Nlc3Mgd2l0aCBhY2Nlc3MgdG8gL2Rldi9rZmQgY2FuIHJl
YWNoLgoKUGF0Y2hlcyAxIGFuZCAyIG1ha2UgTUFQX01FTU9SWV9UT19HUFUgYW5kIFVOTUFQX01F
TU9SWV9GUk9NX0dQVSBjaGVjawpldmVyeSBkZXZpY2UgSUQsIGluY2x1ZGluZyB0aG9zZSBiZWxv
dyBuX3N1Y2Nlc3MsIGFuZCByZWplY3QgYSBkZXZpY2Ugb24Kd2hpY2ggdGhlIHByb2Nlc3MgbmV2
ZXIgY2FsbGVkIEFDUVVJUkVfVk0uIFdpdGhvdXQgdGhlbSwgYW4gdW5rbm93biBJRApoaXRzIGEg
V0FSTiBhbmQgdGhlIGNhbGwgcmV0dXJucyAwLCBhbmQgYSBkZXZpY2Ugd2l0aG91dCBhIFZNIGxl
YWRzIHRvIGEKTlVMTCBwb2ludGVyIGRlcmVmZXJlbmNlLgoKUGF0Y2hlcyAzIGFuZCA0IHJlamVj
dCB0aGUgYWxsb2NhdGlvbiBmbGFnIGNvbWJpbmF0aW9ucyB0aGF0IHRoZSBCTwpwYXRocyBkbyBu
b3Qgc3VwcG9ydDogVVNFUlBUUiB0b2dldGhlciB3aXRoIERPT1JCRUxMIG9yIE1NSU9fUkVNQVAs
IGFuZApBUUxfUVVFVUVfTUVNIG9uIERPT1JCRUxMIG9yIE1NSU9fUkVNQVAgQk9zLgoKUGF0Y2gg
NSBtYWtlcyBBQ1FVSVJFX1ZNIHJlamVjdCB0aGUgcmVuZGVyIG5vZGUgZmQgb2YgYW5vdGhlciBH
UFUsIHNvIGEKR1BVIGNhbiBubyBsb25nZXIgYmUgYm91bmQgdG8gdGhlIFZNIG9mIGEgZGlmZmVy
ZW50IGRldmljZS4KClBhdGNoIDYgRE1BLW1hcHMgYW4gTU1JT19SRU1BUCBCTyBvbiBpdHMgb3du
IEdQVSB0b28sIGFzIHRoZSBydWxlCmRvY3VtZW50ZWQgaW4ga2ZkX21lbV9hdHRhY2goKSBhbHJl
YWR5IHNheXMsIGFuZCBrZWVwcyB0aGUgY2FjaGluZyBmbGFncwpvZiB0aGUgb3JpZ2luYWwgQk8u
CgpUaGUgc2VyaWVzIGlzIGJ1aWxkLXRlc3RlZCBvbiBhbWQtc3RhZ2luZy1kcm0tbmV4dCAoVz0x
IGNsZWFuIGZvciB0aGUKdG91Y2hlZCBmaWxlcykgYW5kIHdhcyB0ZXN0ZWQgd2l0aCB1bml0IHRl
c3RzIGFuZCByZXByb2R1Y2VycyBvbiBvdXIKREtNUyB0cmVlLgoKUHJhbmVldGggVmFsbGVtICg2
KToKICBkcm0vYW1ka2ZkOiBjaGVjayBldmVyeSBkZXZpY2UgSUQgaW4gdGhlIG1hcCBhbmQgdW5t
YXAgaW9jdGxzCiAgZHJtL2FtZGtmZDogcmVqZWN0IGRldmljZXMgd2l0aG91dCBhIFZNIGluIHRo
ZSBtYXAgYW5kIHVubWFwIGlvY3RscwogIGRybS9hbWRrZmQ6IHJlamVjdCBVU0VSUFRSIHdpdGgg
RE9PUkJFTEwgb3IgTU1JT19SRU1BUCBvbiBhbGxvYwogIGRybS9hbWRrZmQ6IHJlamVjdCBBUUxf
UVVFVUVfTUVNIGZvciBET09SQkVMTCBhbmQgTU1JT19SRU1BUCBCT3MKICBkcm0vYW1ka2ZkOiBy
ZWplY3QgdGhlIHJlbmRlciBmZCBvZiBhbm90aGVyIEdQVSBpbiBBQ1FVSVJFX1ZNCiAgZHJtL2Ft
ZGtmZDogRE1BIG1hcCBhbiBNTUlPX1JFTUFQIEJPIG9uIGl0cyBvd24gR1BVIHRvbwoKIC4uLi9n
cHUvZHJtL2FtZC9hbWRncHUvYW1kZ3B1X2FtZGtmZF9ncHV2bS5jICB8IDMyICsrKysrKysrKysr
KysrKystLS0KIGRyaXZlcnMvZ3B1L2RybS9hbWQvYW1ka2ZkL2tmZF9jaGFyZGV2LmMgICAgICB8
IDI4ICsrKysrKysrKysrKysrLS0KIGRyaXZlcnMvZ3B1L2RybS9hbWQvYW1ka2ZkL2tmZF9wcm9j
ZXNzLmMgICAgICB8IDIyICsrKysrKysrKy0tLS0KIDMgZmlsZXMgY2hhbmdlZCwgNjggaW5zZXJ0
aW9ucygrKSwgMTQgZGVsZXRpb25zKC0pCgotLSAKMi40My4wCgo=
