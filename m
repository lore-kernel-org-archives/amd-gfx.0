Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FF18606A6A3
	for <amd-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 18:25:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=ehb+zEQB
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BE6A410E107;
	Mon,  7 Dec 2026 18:25:06 +0000 (UTC)
Received: from CH5PR02CU005.outbound.protection.outlook.com
 (mail-northcentralusazon11012054.outbound.protection.outlook.com
 [40.107.200.54])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2F29210E107
 for <amd-gfx@lists.freedesktop.org>; Mon,  7 Dec 2026 18:25:00 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ChLQ2inOYsN2P8sg4O5eDNHtOgO8MJqoaeLeJWKkuBp0hzwS96dyCwmZ55dbWvyop9Rr4HeNkVNm5RBgBQ/qN+MUujtxT/V0wiym7BWckX+kLJuH0fUsA/fyNl+5jdjCoEj9P1zuyH9xiZvcofcrVDbnqf/AC+h7z6ydzIBgAsbr0whQFe1yB2dOQiV6SlTXIZyTv9v/ie7HIRiZZmmxEB4ZSRqcvR/BeeZxQ+usBuDENTmxfhIavTSIoodxRntJPUiSBeXDjBPEe8w9k6t2SkC2o4WKKgFmbjEw4HUfidvCyQJNUtheHvcoH3lM90Wsjifkc2rjZgy3eZuH38/h/w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/aUzoxAMNZkXedVu/mfFLIsrquc3ooOecFnOfJLEVdg=;
 b=Quz7rRXdXqQ920gmvp1RB4fWSwj71VadVXzFqO4HJVM6Z2flqvBlkDCmCr6+6lDUYE7r5cCt4EZ7U2HH8xbkfkZZRfptFqSDsFd+EScMLPOrRZOUmXSehwUpGkMH8MJl28LhLcu6r09yAZQOSH8NdRuOItwry0pELFbNZWTIFjvvAbj3rlqEPMP40ZWer659AiC5fLDypVvRD2xmN+amVjY8omnEFwZN7zwzLAj7GL06Oov9FOxRHtAeB/EVMibU9CZmr0PXrTsArANRTknVoT6EDffyOpEL8bmcnoIk0ye0rWp/sIZiGXlLc6ZIMm5Z+lMoF7ud2TocNFSnZBiyBQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/aUzoxAMNZkXedVu/mfFLIsrquc3ooOecFnOfJLEVdg=;
 b=ehb+zEQBiPhM7TW4J6dEcsTaB5dSUbciB+GLQU9vMWl2mMv50f9YXFj8aA3W0Znt2SYIFWpWY4ekRpmAixtHwCkzgaHhUX0g4sjOO1p3PMJis23ps70s+iuIpjsEdXTsNpo4h+vod75vcY16cyjMdq41QK3qGEqb9MZrq5Tttcc=
Received: from IA1PR12MB8223.namprd12.prod.outlook.com (2603:10b6:208:3f3::10)
 by SJ2PR12MB8012.namprd12.prod.outlook.com (2603:10b6:a03:4c7::9)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 18:24:56 +0000
Received: from IA1PR12MB8223.namprd12.prod.outlook.com
 ([fe80::c940:7ac5:21ad:534a]) by IA1PR12MB8223.namprd12.prod.outlook.com
 ([fe80::c940:7ac5:21ad:534a%3]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 18:24:56 +0000
From: "Kamal, Asad" <Asad.Kamal@amd.com>
To: "Lazar, Lijo" <Lijo.Lazar@amd.com>, "amd-gfx@lists.freedesktop.org"
 <amd-gfx@lists.freedesktop.org>
CC: "Zhang, Hawking" <Hawking.Zhang@amd.com>, "Deucher, Alexander"
 <Alexander.Deucher@amd.com>, "Wang, Kevin" <Kevin.Wang@amd.com>
Subject: RE: [PATCH] drm/amd/pm: Use min/2 as deep sleep threshold
Thread-Topic: [PATCH] drm/amd/pm: Use min/2 as deep sleep threshold
Thread-Index: AQHdewHNHbh3XLJ6WUSFCK5r6YBFw7c/0F0AgBHab4CAAE+vUA==
Date: Mon, 7 Dec 2026 18:24:55 +0000
Message-ID: <IA1PR12MB822340C15A37D92F855E87138E572@IA1PR12MB8223.namprd12.prod.outlook.com>
References: <20261123041850.2586764-1-lijo.lazar@amd.com>
 <a5e7f3df-7a50-468b-95a5-35fa675139ee@amd.com>
 <196a8e3f-bd40-44f5-acac-fe8b346b9e05@amd.com>
In-Reply-To: <196a8e3f-bd40-44f5-acac-fe8b346b9e05@amd.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Enabled=True;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_SiteId=3dd8961f-e488-4e60-8e11-a82d994e183d;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_SetDate=2026-12-07T18:24:50.0000000Z;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Name=AMD General
 v26; MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_ContentBits=3;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Method=Standard
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: IA1PR12MB8223:EE_|SJ2PR12MB8012:EE_
x-ms-office365-filtering-correlation-id: ae9d0ae9-5e29-4f48-e442-08df548f64de
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|366016|23010399003|376014|1800799024|11063799006|4143699003|6133799003|261021121427099003|261009223027099003|261021123027099003|261102123227099003|22082099003|18002099003|56012099006|261022105027099003|261026140227099003|261028144727099003|10067099003|38070700021;
x-microsoft-antispam-message-info: tAZnAnjGaHekO8LfSAhLNqv8Sa/d154IJCi+bb7vLPdd5O3vGTpnrWqyXvMDQOR7+kT8h6kfaMjPMAbEtMr2b7CQYBf+B1dJNUPdGZVw3SGIQvcvt202Tw/UDX/DLr+dMc5myMaXSlM9q/73tfR+X0eFlCIIPyk6aojJRoR5J3y7pJkLt1ztOK1CUwzPOjnqBhq1oMZAc+xwR7hoM8wCgX5XAXTjefJwCD5FilL6tytYjnU3YZ09Z5V+5eqkG0TeED51QbaeDulSy5oYXKcZr0D1i/UPe5sE6pvck98tdyODWKpCJ6WaEh73kVliniZYhxstpIa2laRhHyPZBQKmGTUUa6RvFDlmcvxyrXgN/vg8kjiVmoZmw8XXF2FjL/amsF+iheqH1fVeD/Td3kLrqBGQCUQrJURiOOUxszw3f9hjWo7fSCnDmUt1ior2OJdnEWpiLVR8g3GgMdkkt0+IFP7f8r7cimhCC6vqoa0xzmplI4WtKMRqP3Nx/N+VETLtNnDK7XJjCxqJdyA6KeHlQ+sOxd1sNJOkpyCcYCrajXNF/nONdUxRnyGj2hq1Xqi9UI9DvvXsaoncPU5o/H1fqXnpxAwNFsB1iB57bB1o/uzrfemOiC4l9xrHkQXbjNhO7bWiVXMvD3Ol/9SA8AE3f9fB129gMSJ8ZHOAtsXjZkim3Ww4Fvl6hbQiszdkvSTsiMjapLKzF1/CGtWNAhSqBA==
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:IA1PR12MB8223.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(11063799006)(4143699003)(6133799003)(261021121427099003)(261009223027099003)(261021123027099003)(261102123227099003)(22082099003)(18002099003)(56012099006)(261022105027099003)(261026140227099003)(261028144727099003)(10067099003)(38070700021);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?OHEycVdKWE9kOHd0UG5MdUhnSXMrNG5yd3NOWGdidlhZTUhZaStnZzVwSkVC?=
 =?utf-8?B?a0dsL1crMmpzbDdqaUlsMWxMSnZpcWJMTXkveUl5Sk5FR1RobWpHY0NBZzJD?=
 =?utf-8?B?eUVTdTdpMU5NV2ptOVRzdWFBNTRPbnJHbVlBenZPTFR3b0R1OUNNRFo2Vjg0?=
 =?utf-8?B?Myt0MVY2NHdzUytKSWhGVXlkTDE3eTZxU2pSS2tFNmdmRjhPSEJkT3c1em5K?=
 =?utf-8?B?U1hrdDNTUGk0NTFWVk1LcWw1d2RsVjliWENGUzhzcjF3eEQvSldGU1lWTkpY?=
 =?utf-8?B?SUg3cWUvUlFTOXFxdksvbXVyVUVkN3JocmdYL0V6Smh6MUtHc3dKY2Z0TW51?=
 =?utf-8?B?STdVOU9tVzBzYk0vaHFvTGV6ZlIydzBOekVRWjB2Y1hjVCt6cDZ6cVl4bCtF?=
 =?utf-8?B?MitMTnR2VEJZZVdkS1MyQnlRT203bVVmdXdoNGlGTlgrbGJYNFhsRUE0Ylo3?=
 =?utf-8?B?d0tWK3V0ZHp4VWRvOTNHeFlEL3J0T2hWMGx1K2VqTU80V3lPRTNsMGpaYVFu?=
 =?utf-8?B?ODdZYTdyQWdFdjdCM0dLZEhYUGdrM3RlZU9zai9hYjYrZ2NIRVNrR0UwNjg3?=
 =?utf-8?B?SGZ6elR4Sk1waG1wU1FHTmNCN2J5YzV3OVEzUlZlNU1xQ2RQUFdKSTNvREJy?=
 =?utf-8?B?ZW9lNWMyaDZBWWRwbFVrcm5lTWdPN0ZJc1g1dVp5L3JiRmp6VUxSSWxWa1lu?=
 =?utf-8?B?c2g2TW03czF6ZjNINHh2TjVTa3JDc281dW9hSlR3VFRZcHhjQUx0ODlWTlpy?=
 =?utf-8?B?OGpEN3pKakZRQ04vYURpZURMN0hHdW8yOXdpaUZRWEpjbWdVZUFTRUcvdVJ6?=
 =?utf-8?B?NklnbEcrYmFGaGNZOWtabUliU3NMejhWc2l5UjBXZUZpQ2hONCtKVVZtdVlK?=
 =?utf-8?B?dGZheTFFeVFQT0NpRUY2WWtqR1EvZG5UNE5zb0ZoNkdBZms2dkxzc3djL2NE?=
 =?utf-8?B?UVVpZkVGU1RVdzVLVG5jTk83NEN6RS9wZTAxZnVoWXV4SEZ1Q0lhQjg3dExx?=
 =?utf-8?B?SmdlUGRTeDk4ek13ZlBwajVWZVFDUGNhUEpGRk5ucjFPZW82clNIK1dGekRJ?=
 =?utf-8?B?NFp3dCtmeE1jWDRJeUVJUzRFV2ZLRDZOTWRSb1c4V3FTdThvS2xFRjdISlE5?=
 =?utf-8?B?cnZ2OVVRY0JaZDVWbnV3elUrMWRLaFcrMVQvemlLd3NMUFl1bzRrdjZJNlEw?=
 =?utf-8?B?WTV5Y2hia2xBRmpmK0VNY3d4ODQvRVlPblB4bTQ3WkVvRko3R1pjdjk5Qkd3?=
 =?utf-8?B?U2ZOME50dTFrbm5oV3JpYTM5VTlRaTRBTmVIVE1ZcjR2MUFpMjJZRkJkRE1O?=
 =?utf-8?B?cFdUeHZ6VTlpTXlvOVRPRDBpVzFyZU8zaWR6SHREc1BldWRJZXdYZm9YclZw?=
 =?utf-8?B?b01yZExTLzFMaURpclUxemR6ckE2WmhmK2l5cFBQZWpDMWlJbW5rUkpVcWNU?=
 =?utf-8?B?WTZqNTROTE5pbWljVnlUeDkrWDVLQkR5bEV2QnhleUVQdHRESjQwUTJ0a3FJ?=
 =?utf-8?B?ZHQ0eE5RY2VlWFBJOWt3eklESUtEK2NuQWFNZzdoakVUUHZ1UzV3Wm1iaHRE?=
 =?utf-8?B?aDNyMnlqd2diNngxOXpkeFVZeHpTUUpDNktCSDI4ajlkdDUzdUl2UElENUha?=
 =?utf-8?B?SDRmem9JTVRGWlo3azFvc3lJQUJmczJ2ZHpBUjZkdWsya3paQzZ4VFdMUFdD?=
 =?utf-8?B?UHlMcnhpWkFDdFh0K2huYlZBMDVqVnc3aUZhWFpFTDlRUGplcXhQSUdyVUpB?=
 =?utf-8?B?WjVNMkpJT2RuV2phT1VSNThTWGt0NlpNMmdkMzFkNXZmaHF1b1ZrN3NaMjhv?=
 =?utf-8?B?T2xrMkh2cGI3akJKbDVFNDVIRkpMWHJOTlNBMTVmQVBVOTZSYUc3T2lqVlow?=
 =?utf-8?B?L3BIWWZSTmd2YXBFdnR5SnNMdHdJMUFQWjc0MjQwVFZKRXgwTzYxYzNsWWJB?=
 =?utf-8?B?SS8wRmxDTU1YWlB2NjBHd3hMajdyWG00UnAvdkdZRUszYUluNXJ3QWtDdjVl?=
 =?utf-8?B?Wjdmb0ltVkdGbnpuMlJhVmJYZjlSNUpIWllnSFZQRkFPclFhcWFZb2xmRk5L?=
 =?utf-8?B?WmcxZEZVdzNueVc4Sk1SY1g3ZG9COGcvRFpzU0g4WUtxMVhEOUJKQldKSE9O?=
 =?utf-8?B?VHJHWkVkWis0dGNEZndYNXY4NmFITFNDRkJSdW1oWVNvcDBTeG1kL0hSMXR5?=
 =?utf-8?B?eFR4ZE1CMzl6bVVqMm5MNjAzcFo0cXdmL0VvaE10NGtxdlFGaHllUk5IcTZN?=
 =?utf-8?B?WXU2dmQwU0R3bFRNekhxS09Ya1UwQjVsL3ZoYmFMSkZzb2tiYVR0T0RiNEdQ?=
 =?utf-8?Q?axIeEQ63oXKUBmOfRt?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: IA1PR12MB8223.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ae9d0ae9-5e29-4f48-e442-08df548f64de
X-MS-Exchange-CrossTenant-originalarrivaltime: 07 Dec 2026 18:24:55.9090 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: hSX4hJUvWe0wAFnboXF6VtYjGdNmdCQll5zjE4+Pb2l3GRtLGAIYB85t9ZwHZz28ADjv5gnhPjfR/gZtTYsv7Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR12MB8012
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

QU1EIEdlbmVyYWwNCg0KUmV2aWV3ZWQtYnk6IEFzYWQgS2FtYWwgPGFzYWQua2FtYWxAYW1kLmNv
bT4NCg0KVGhhbmtzICYgUmVnYXJkcw0KQXNhZA0KDQotLS0tLU9yaWdpbmFsIE1lc3NhZ2UtLS0t
LQ0KRnJvbTogTGF6YXIsIExpam8gPExpam8uTGF6YXJAYW1kLmNvbT4NClNlbnQ6IE1vbmRheSwg
RGVjZW1iZXIgNywgMjAyNiA3OjEwIFBNDQpUbzogYW1kLWdmeEBsaXN0cy5mcmVlZGVza3RvcC5v
cmcNCkNjOiBaaGFuZywgSGF3a2luZyA8SGF3a2luZy5aaGFuZ0BhbWQuY29tPjsgRGV1Y2hlciwg
QWxleGFuZGVyIDxBbGV4YW5kZXIuRGV1Y2hlckBhbWQuY29tPjsgS2FtYWwsIEFzYWQgPEFzYWQu
S2FtYWxAYW1kLmNvbT47IFdhbmcsIEtldmluIDxLZXZpbi5XYW5nQGFtZC5jb20+DQpTdWJqZWN0
OiBSZTogW1BBVENIXSBkcm0vYW1kL3BtOiBVc2UgbWluLzIgYXMgZGVlcCBzbGVlcCB0aHJlc2hv
bGQNCg0KPHBpbmc+DQoNCk9uIDI2LU5vdi0yNiAxMDozMSBBTSwgTGF6YXIsIExpam8gd3JvdGU6
DQo+IDxwaW5nPg0KPg0KPiBPbiAyMy1Ob3YtMjYgOTo0OCBBTSwgTGlqbyBMYXphciB3cm90ZToN
Cj4+IERlZXAgc2xlZXAgY2xvY2sgbGV2ZWxzIGFyZSBsb3dlciB0aGFuIG1pbiBjbG9jay8yLiBS
ZXBvcnQgYXMgZGVlcA0KPj4gc2xlZXAgbGV2ZWwgb25seSBpZiBjdXJyZW50IGNsb2NrIGlzIGxv
d2VyIHRoYW4gaGFsZiBvZiBtaW4gY2xvY2suDQo+Pg0KPj4gU2hvdyBjdXJyZW50LCBtaW4sIG1h
eCBpbiBhc2NlbmRpbmcgb3JkZXIgZm9yIGZpbmUgZ3JhaW5lZCBjbG9jay4NCj4+DQo+PiBTaWdu
ZWQtb2ZmLWJ5OiBMaWpvIExhemFyIDxsaWpvLmxhemFyQGFtZC5jb20+DQo+PiAtLS0NCj4+ICAg
ZHJpdmVycy9ncHUvZHJtL2FtZC9wbS9zd3NtdS9zbXVfY21uLmMgfCAyNg0KPj4gKysrKysrKysr
KysrKysrKysrKystLS0tLS0NCj4+ICAgMSBmaWxlIGNoYW5nZWQsIDIwIGluc2VydGlvbnMoKyks
IDYgZGVsZXRpb25zKC0pDQo+Pg0KPj4gZGlmZiAtLWdpdCBhL2RyaXZlcnMvZ3B1L2RybS9hbWQv
cG0vc3dzbXUvc211X2Ntbi5jDQo+PiBiL2RyaXZlcnMvZ3B1L2RybS8gYW1kL3BtL3N3c211L3Nt
dV9jbW4uYyBpbmRleA0KPj4gNGIzMWM5OWFiN2U5Li5iODNlZTdjZjU2ZTMgMTAwNjQ0DQo+PiAt
LS0gYS9kcml2ZXJzL2dwdS9kcm0vYW1kL3BtL3N3c211L3NtdV9jbW4uYw0KPj4gKysrIGIvZHJp
dmVycy9ncHUvZHJtL2FtZC9wbS9zd3NtdS9zbXVfY21uLmMNCj4+IEBAIC0xNDI4LDggKzE0Mjgs
OCBAQCBpbnQgc211X2Ntbl9wcmludF9kcG1fY2xrX2xldmVscyhzdHJ1Y3QNCj4+IHNtdV9jb250
ZXh0ICpzbXUsDQo+PiAgICAgICBtaW5fY2xrID0gU01VX0RQTV9UQUJMRV9NSU4oZHBtX3RhYmxl
KTsNCj4+ICAgICAgIG1heF9jbGsgPSBTTVVfRFBNX1RBQkxFX01BWChkcG1fdGFibGUpOw0KPj4g
LSAgICAvKiBBIGNsb2NrIGJlbG93IERQTTAgaXMgcmVwb3J0ZWQgYXMgYSBzcGVjaWFsIGRlZXAt
c2xlZXAgbGV2ZWwuDQo+PiAqLw0KPj4gLSAgICBpc19kZWVwX3NsZWVwID0gY3VyX2NsayA8IG1p
bl9jbGs7DQo+PiArICAgIC8qIERlZXAgc2xlZXAgdGhyZXNob2xkIGlzIGhhbGYgb2YgdGhlIG1p
biBjbG9jayAqLw0KPj4gKyAgICBpc19kZWVwX3NsZWVwID0gY3VyX2NsayA8IG1pbl9jbGsgLyAy
Ow0KPj4gICAgICAgaWYgKGlzX2RlZXBfc2xlZXApIHsNCj4+ICAgICAgICAgICBzaXplICs9IHN5
c2ZzX2VtaXRfYXQoYnVmLCBzaXplLCAiUzogJXVNaHogKlxuIiwgY3VyX2Nsayk7DQo+PiAgICAg
ICAgICAgbGV2ZWxfaW5kZXggPSAxOw0KPj4gQEAgLTE0NzUsMTEgKzE0NzUsMjUgQEAgaW50IHNt
dV9jbW5fcHJpbnRfZHBtX2Nsa19sZXZlbHMoc3RydWN0DQo+PiBzbXVfY29udGV4dCAqc211LA0K
Pj4gICAgICAgICAgICAgICB9IGVsc2UgaWYgKHNtdV9jbW5fZnJlcXNfbWF0Y2goY3VyX2Nsaywg
bWF4X2NsaykpIHsNCj4+ICAgICAgICAgICAgICAgICAgIGx2bCA9IDE7DQo+PiAgICAgICAgICAg
ICAgIH0gZWxzZSB7DQo+PiAtICAgICAgICAgICAgICAgIC8qIE5PVEU6IHVzZSBpbmRleCAnMScg
dG8gc2hvdyBjdXJyZW50IGNsb2NrIHZhbHVlDQo+PiAqLw0KPj4gLSAgICAgICAgICAgICAgICBs
dmwgPSAxOw0KPj4gICAgICAgICAgICAgICAgICAgY291bnQgPSAzOw0KPj4gLSAgICAgICAgICAg
ICAgICBmcmVxX3ZhbHVlc1sxXSA9IGN1cl9jbGs7DQo+PiAtICAgICAgICAgICAgICAgIGZyZXFf
dmFsdWVzWzJdID0gbWF4X2NsazsNCj4+ICsgICAgICAgICAgICAgICAgLyoNCj4+ICsgICAgICAg
ICAgICAgICAgICogQ3VycmVudCBjbG9jayBtYXkgbGllIG91dHNpZGUgW21pbiwgbWF4XS4NCj4+
ICsgICAgICAgICAgICAgICAgICogUHJpbnQgdmFsdWVzIGluIGFzY2VuZGluZyBvcmRlci4NCj4+
ICsgICAgICAgICAgICAgICAgICovDQo+PiArICAgICAgICAgICAgICAgIGlmIChjdXJfY2xrIDwg
bWluX2Nsaykgew0KPj4gKyAgICAgICAgICAgICAgICAgICAgZnJlcV92YWx1ZXNbMF0gPSBjdXJf
Y2xrOw0KPj4gKyAgICAgICAgICAgICAgICAgICAgZnJlcV92YWx1ZXNbMV0gPSBtaW5fY2xrOw0K
Pj4gKyAgICAgICAgICAgICAgICAgICAgZnJlcV92YWx1ZXNbMl0gPSBtYXhfY2xrOw0KPj4gKyAg
ICAgICAgICAgICAgICAgICAgbHZsID0gMDsNCj4+ICsgICAgICAgICAgICAgICAgfSBlbHNlIGlm
IChjdXJfY2xrID4gbWF4X2Nsaykgew0KPj4gKyAgICAgICAgICAgICAgICAgICAgZnJlcV92YWx1
ZXNbMl0gPSBjdXJfY2xrOw0KPj4gKyAgICAgICAgICAgICAgICAgICAgbHZsID0gMjsNCj4+ICsg
ICAgICAgICAgICAgICAgfSBlbHNlIHsNCj4+ICsgICAgICAgICAgICAgICAgICAgIGZyZXFfdmFs
dWVzWzBdID0gbWluX2NsazsNCj4+ICsgICAgICAgICAgICAgICAgICAgIGZyZXFfdmFsdWVzWzFd
ID0gY3VyX2NsazsNCj4+ICsgICAgICAgICAgICAgICAgICAgIGZyZXFfdmFsdWVzWzJdID0gbWF4
X2NsazsNCj4+ICsgICAgICAgICAgICAgICAgICAgIGx2bCA9IDE7DQo+PiArICAgICAgICAgICAg
ICAgIH0NCj4+ICAgICAgICAgICAgICAgfQ0KPj4gICAgICAgICAgIH0NCj4NCg0K
