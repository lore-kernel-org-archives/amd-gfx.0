Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DE55606A31F
	for <amd-gfx@archiver.kernel.org>; Mon, 28 Dec 2026 01:57:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=McLJwErb
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 957AB10E095;
	Mon, 28 Dec 2026 01:57:27 +0000 (UTC)
Received: from MW6PR02CU001.outbound.protection.outlook.com
 (mail-westus2azon11012069.outbound.protection.outlook.com [52.101.48.69])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 03B3010E095
 for <amd-gfx@lists.freedesktop.org>; Mon, 28 Dec 2026 01:57:21 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=XfW+B4pBuci1dRJHyNB+zfZgMfwsvx3nw5JAqPkJRRXPnGQQo7/Zd1Ji6bzZytRdba4AB6FJzGWDKqlRezsCAmS/dCGsg+RzhmENc45LXceoQFasLkJhvmCwEGCHeisFadFF1rOsqRA8COq9XnZOoY1z/9b/Ous+xaFJnTgB6kZZDHBVUtXxz8hSnnRpYwewRF5QzRGDu52LpAXan2P0d2DkiIs7yGJVOcND+Ai/BBFPvhXlGrP2zylfpxPQG2nAE1FUwv89vbRdpmBjTr3BSS+VcJp3ebT4/wupHuGsOVacLQw77D3f+u79uu++G5Gr1al21pie7dwrM7MynKH/PA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=b4KTazXgcx4jD6legdNBX3izz/nhB1rkcx+a2kwYY6s=;
 b=BUuulaiIZAG/hl333kU5TRhqUzx9DEvY8X2dYaXaXWgo/5rWXs16uyUE8+CEVqhmZ9ru5H6B04qTBZVqb1puYLIrC0ZXPurFQmvuoviTNLQuGH8A2wdNGPb2fkaXEY86+8ODpP+cPZ4wXnbV6z/bcehuz0IYJuCqCg6zhySXIx4XXO5ND/VXotQpDV/R5o0rY7SSZWSjt58oiwHVjsa8LokOW7/dzG7w7/eastNqTGhDjz7i16g7XoUAY279iFMW4ByLvMQFtt5W/N7VjhMlKsBvuQ+8vsUyE4LlCGz1kwBxMLrNlFXDNRXjz3HH4liQTShZ5JlqTtE9bZQepktIjQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=b4KTazXgcx4jD6legdNBX3izz/nhB1rkcx+a2kwYY6s=;
 b=McLJwErbenCYvyTusukGbwyZZaHwv+qfO7hKLuY98FSJXQES91tKjH9kHaA+l/c3X/SPCgGuIwKb6CLiq6h79WewQKMSjTfMYVtrmkkv8+t2ebqICE6f9XSGdVdHhHiBD6gEqN4MGmPVhKMld06ji310UYcW70s5lBWExiTo/Jc=
Received: from MW4SPRMB0025.namprd12.prod.outlook.com (2603:10b6:303:18f::13)
 by CY3PR12MB9677.namprd12.prod.outlook.com (2603:10b6:930:101::5)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 01:57:18 +0000
Received: from MW4SPRMB0025.namprd12.prod.outlook.com
 ([fe80::8743:fbd4:589c:9ed3]) by MW4SPRMB0025.namprd12.prod.outlook.com
 ([fe80::8743:fbd4:589c:9ed3%6]) with mapi id 15.21.0755.013; Mon, 28 Dec 2026
 01:57:18 +0000
From: "Liang, Prike" <Prike.Liang@amd.com>
To: "Zhang, Jesse(Jie)" <Jesse.Zhang@amd.com>, "amd-gfx@lists.freedesktop.org"
 <amd-gfx@lists.freedesktop.org>
CC: "Deucher, Alexander" <Alexander.Deucher@amd.com>, "Koenig, Christian"
 <Christian.Koenig@amd.com>, "Zhang, Jesse(Jie)" <Jesse.Zhang@amd.com>
Subject: RE: [PATCH v2] drm/amdgpu/userq: use trylock for queue map and unmap
Thread-Topic: [PATCH v2] drm/amdgpu/userq: use trylock for queue map and unmap
Thread-Index: AQHdksPFlRM4srx1/EmeqJxL69zI0rdxteTA
Date: Mon, 28 Dec 2026 01:57:18 +0000
Message-ID: <MW4SPRMB00253BE14C6E4CAA31CA0E61FB22A@MW4SPRMB0025.namprd12.prod.outlook.com>
References: <20261223095518.1068677-1-Jesse.Zhang@amd.com>
In-Reply-To: <20261223095518.1068677-1-Jesse.Zhang@amd.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Enabled=True;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_SiteId=3dd8961f-e488-4e60-8e11-a82d994e183d;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_SetDate=2026-12-28T01:49:44.0000000Z;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Name=AMD General
 v26; MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_ContentBits=3;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Method=Standard
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MW4SPRMB0025:EE_|CY3PR12MB9677:EE_
x-ms-office365-filtering-correlation-id: 8db4bccb-f4fc-477e-c38a-08df6485e760
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|1800799024|261223233116899003|23010399003|366016|376014|18002099003|22082099003|38070700021|10067099003|261021121427099003|261021123027099003|261022075727099003|261022105027099003|261009223027099003|261028144727099003|261026121527099003|261026140227099003|261102123227099003|6133799003|11063799006|56012099006;
x-microsoft-antispam-message-info: dHN34VwNFtGbfz1fS2WZOliommtlZazjTc+j3Yz+leOlaSp8qBroxnQjf/WDlSVw0ejLUZ48lNJrn6hOgozHOL+MXnp7jph3frRYrUAL7OOQI2lK8zffeM/Qn5UTd0HAgxe4iMbWNIS1DyQ/3jh5OBDbamkaI/r58iraweqKeZFPG3PWoz9fd/vT6sAPb3C0lWGyHLftNjl20Ia5vb7N88IX/rUo0zEnZQxhWmvfjJEWtLJRoTLPC68wDmKn0ea1GA0ZV4KBxwuofUtcToEc0ZKUcJtXmYJc3V2J4meAVxyL8MVT4YhuNWCY4So58QIAU6xLbmKvjNMRjpf3We1hlGqiycnh/IOwTqeItKwftnxIk3bP6VDlrM1sH18FNtWT5jml/K4163qtjJHU7qR5lF5i2sRSdtAdQGfQcYuPLM/um9QNsYzhNDjd/54rBfzBd/0EhkEhMo5oCoHFyPArPnKhcXTIU84wdSILFftLht2l+jBlwvdXubVcULHR2cYKLhOgKmRzakqfh7sPbgIZ8GPZpD6q+s5201q4jXctR4UomslwUOx/XxdnyECxDEE+iYMTzQ+ut4pLuQp5/KMWcJI72p0Uo+95knF+DHbibvqYFQUnWItwV6ONp1re1DvP8QZchEGzIQR9yDnqA5+tXSeRk9APktV1tiSwuT0PK1kWXUTBhVfQAC4cwEPA/fpkrr93tGn1VqBlKBLoIukcGbezzsZLDSOoG16xsTfavp8=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MW4SPRMB0025.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(261223233116899003)(23010399003)(366016)(376014)(18002099003)(22082099003)(38070700021)(10067099003)(261021121427099003)(261021123027099003)(261022075727099003)(261022105027099003)(261009223027099003)(261028144727099003)(261026121527099003)(261026140227099003)(261102123227099003)(6133799003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?Wnd1MDNnUENSV2JVRlJoNWdsRXQ1UW9Ob0dTeVBOazVObjFsNUVkeG91OS9p?=
 =?utf-8?B?eU56NjRQajNyNXFXQy9VdnhhS0tsVEJUd3Zsd2xVS2FmSGlMa0dHN2xqTHkx?=
 =?utf-8?B?Q1VHR2lneGx3blQvd3B3Y01DWjVRNXk2VEtydnIxUk9UODR3Mlc0SG1HeGtD?=
 =?utf-8?B?ZlJySW9WcEY2b1ZLOStnQ3Zuei80cTZMVW5pSmUyRUVXL25kLzdkNUt3UWpD?=
 =?utf-8?B?SEV5ekJxc01HZU1IMzdpcjd2cmVMM3FKdi9PMmF3VWs5Tm9RdHcrMVI4YUFO?=
 =?utf-8?B?bjRITkQzUEs2MDY3VURmbG5sSnNKWWlHVnpjMlFHUXI5WUVsL2xMdVd5Yi85?=
 =?utf-8?B?MVFOYUJ3aExCQVhSdGVCWVhaM1NISHRMVTlDOTBFMUNnWlc5VlBJVGFpYys5?=
 =?utf-8?B?Vm9ldm1qQ1RNaUFHckVsVVFNRUNvUGRHWW1aZi8yQm9zRUEySTFZVlc5TjYx?=
 =?utf-8?B?RDJvU2lDL1dQZmc3bDdsc1ByakFYbjZnQk5VWVNKb1dVYUxqcnRtaUozUHps?=
 =?utf-8?B?dG1RRXVFMk52L3QrbG5WMzd3a0tidHZwSy9FeVFrUmJXdEZKMy9DaWVnUEZ3?=
 =?utf-8?B?UnNBRWlTd29kRTliUytUNi9kWXJOSXpCWjJSaWVCdEt5R3cxdFBtS2hDdDJW?=
 =?utf-8?B?SHdEem5hWHRTd1BPV2V0cFRVYkJDSTVKN3pHd1Q2YW9IMDhlYmIvUVVGM1pV?=
 =?utf-8?B?LzdZMDNqYTVyL1IzcTdMQ2VKbUFyQVA1elNHN0lXOHFZdWg1S0lDUHNTV1hH?=
 =?utf-8?B?T0I3TG00Wkh0bytPVVljZ1M0MDBrRXQra1Fua3k2bE10aFdvY2puLzJhazB5?=
 =?utf-8?B?dUtIakJlNE9uRkNiMlNjczY3T0FnSGsrR01icnlJOWIyYjVSLzhwc1RMRmNE?=
 =?utf-8?B?TUtjSk1vQzRUQlhSR3RqK2s3bzFUQVZEK1c0Y1dwOU1kdlVnTjFZNkdxYlpl?=
 =?utf-8?B?ZkZpanlML3Q5SUJDbnZvdkpEWHMyL2RiZXpZdGtaeHd6TDhLVk1YRndubk5P?=
 =?utf-8?B?Zm5ia1p1K0Z6MXBzVklkZzFZOHJMY1Q1cmhwT0Z4U2pTbExXeUN2KzZBS241?=
 =?utf-8?B?Mnh4bzNoaG5veHFuVExZUWc3T0hDL2plYTdVTXB0NUJ1SW92NXhqZW1zZENY?=
 =?utf-8?B?SkVWbk43Q1RpNzFURTNWTjJPZC9lcFRZdkVWVzdEUlZ6ZTdHUlhCMnd3NlpR?=
 =?utf-8?B?VTRWUkFoM2tDRE15em5hUHcrTHZQTUpwRExmREdKeS9IVWpDL1VnZzRKVThr?=
 =?utf-8?B?RUJpemQ3LyszZ1J5WDdBcTQ2eWRrU283NXZydjVvY3diclJZM3F0YjVNcHN5?=
 =?utf-8?B?NmhCZlJoaEU4R0FEZHlwRlRrb0N4VWRXTVFxa0YrbWZwbFFUUk9Lc3ZwM2V4?=
 =?utf-8?B?elVhK1ZUeFR3d05ERzY2TlNyeml2STJ6dC9ENDNQVEpJK3NyNkhvY25Mcncw?=
 =?utf-8?B?TmNueWtKTVRMNzN4MUMyeWF4dzYxTVIxUGtJMFJWNWd2bHZLRmkvS0YrVXRT?=
 =?utf-8?B?UjJDbFdoUWtDck9uWnNJSGxXU0ZsVGU1aGFDNEhOMGpmcW9tVVpLK2p3elJt?=
 =?utf-8?B?dVZlRVc3Zk5KTTRPS0d5TEFOQ2xmbFZzNFNHbEFKMDlQYkEwNGVwRjNTWXNB?=
 =?utf-8?B?MTI5QW05N3ovaFhpT0pCT1BlVWFvd0lpTkh3VGpZcHFnaUtYWHZVa2JscUJI?=
 =?utf-8?B?c09Ccit2M3JheHVpTEc0aFZycEVEWjNMNEwzYUZUSTFkQ3FXYXF6eCtxTWhH?=
 =?utf-8?B?Z3dpaXNESmFrbUVBMUFqMTVVVTdlVWRMdGN5TmxIMkoxMk5lMHcvYTZEVEcz?=
 =?utf-8?B?SzRaVzk4OHp2WTA2Nit2USsrUEZXWnRBZzNTdTk1Y1o1V29jUEthT01uZUs4?=
 =?utf-8?B?dHhLYkFHdmZneWszMDBPSFhhUkVldElmcHlFTXBrR1g0bGZJaUN3MkYrZjJR?=
 =?utf-8?B?RnpCak5DTlQvTTEzd3ZQajJJdnFROTRRQ2pEVWJJZ20xZXdPeFFtcVc0bDB0?=
 =?utf-8?B?MVhmK3l4QlhTQXRZQ05XTDNEN1VTL0pnS1N5SUgySXJCY3BJTjBNSnNiMzdu?=
 =?utf-8?B?WFhNcnJYbFJlUFF4bGhWL0YrcEVBZjNXL2FTZzc0Y2pTalVCaEFxTlBOamVJ?=
 =?utf-8?B?aTZLTXNYNjBoNmtSamY4a2tDQWlZMzMwMFo2SHNET01LR1F5cmZIUWFXMkt5?=
 =?utf-8?B?L1c5Z0NTNDFFM3VHeUVRRDVIalUwdEpadnc2TmdGaElCODVXUnhaYUVRWXlj?=
 =?utf-8?B?MS9BaDNqcWFWSmd3T1ZjR2RjdW8va00rUEdIMzlaU1pRbDljUUNqMkFpWnNy?=
 =?utf-8?Q?+VDSEbzcRFjuVki8w/?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MW4SPRMB0025.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8db4bccb-f4fc-477e-c38a-08df6485e760
X-MS-Exchange-CrossTenant-originalarrivaltime: 28 Dec 2026 01:57:18.5112 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: QFPoTp+HcGkrHXTIyC/+wT+TvCnMJfEAZ430Kj7f5f6EO2ZGdRmV/M9porCKyrYR
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY3PR12MB9677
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
X-Spam-Status: No, score=-16.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

QU1EIEdlbmVyYWwNCg0KPiAtLS0tLU9yaWdpbmFsIE1lc3NhZ2UtLS0tLQ0KPiBGcm9tOiBhbWQt
Z2Z4IDxhbWQtZ2Z4LWJvdW5jZXNAbGlzdHMuZnJlZWRlc2t0b3Aub3JnPiBPbiBCZWhhbGYgT2Yg
SmVzc2UNCj4gWmhhbmcNCj4gU2VudDogV2VkbmVzZGF5LCBEZWNlbWJlciAyMywgMjAyNiA1OjU1
IFBNDQo+IFRvOiBhbWQtZ2Z4QGxpc3RzLmZyZWVkZXNrdG9wLm9yZw0KPiBDYzogRGV1Y2hlciwg
QWxleGFuZGVyIDxBbGV4YW5kZXIuRGV1Y2hlckBhbWQuY29tPjsgS29lbmlnLCBDaHJpc3RpYW4N
Cj4gPENocmlzdGlhbi5Lb2VuaWdAYW1kLmNvbT47IFpoYW5nLCBKZXNzZShKaWUpIDxKZXNzZS5a
aGFuZ0BhbWQuY29tPg0KPiBTdWJqZWN0OiBbUEFUQ0ggdjJdIGRybS9hbWRncHUvdXNlcnE6IHVz
ZSB0cnlsb2NrIGZvciBxdWV1ZSBtYXAgYW5kIHVubWFwDQo+DQo+IFF1ZXVlIG1hcC91bm1hcCBj
YW4gd2FpdCBmb3IgdGhlIHJlc2V0LWRvbWFpbiByZWFkIGxvY2sgd2hpbGUgaG9sZGluZw0KPiB1
c2VycV9tdXRleC4gR1BVIHJlY292ZXJ5IG1heSBob2xkIHRoZSB3cml0ZSBsb2NrIGFuZCB3YWl0
IGZvciB0aGF0IG11dGV4IHRocm91Z2gNCj4gcmluZyBpc29sYXRpb24sIGNyZWF0aW5nIGFuIEFC
QkEgZGVhZGxvY2suDQo+DQo+IFVzZSBkb3duX3JlYWRfdHJ5bG9jaygpIGluIGJvdGggaGVscGVy
cyBhbmQgcmV0dXJuIGFuIGVycm9yIG9uIGNvbnRlbnRpb24uIFJlbGVhc2UNCj4gdGhlIHJlYWQg
bG9jayBvbiBhbGwgcGF0aHMgYWZ0ZXIgYWNxdWlzaXRpb24uDQo+DQo+IENhbGxlcnMgbXVzdCBo
YW5kbGUgY29udGVudGlvbiB3aXRob3V0IHdhaXRpbmcgZm9yIHJlc2V0IHdoaWxlIGhvbGRpbmcg
dXNlcnFfbXV0ZXguDQo+DQo+IEZpeGVzOiBlNmE4Yjg1ODhmNDMgKCJkcm0vYW1kZ3B1L3VzZXJx
OiB3YWl0IGZvciBHUFUgcmVzZXQgYmVmb3JlIG1hcHBpbmcgb3INCj4gdW5tYXBwaW5nIHF1ZXVl
cyIpDQo+DQo+IHYyOiBEcm9wIHRoZSBjYWxsZXIgcmV0cnkgY2hhbmdlcyBhbmQgdXNlIGRvd25f
cmVhZF90cnlsb2NrKCkgZGlyZWN0bHkNCj4gICAgIGluIHRoZSBtYXAvdW5tYXAgaGVscGVycywg
cmV0dXJuaW5nIGFuIGVycm9yIG9uIGxvY2sgY29udGVudGlvbi4NCj4NCj4gQ2M6UHJpa2UgTGlh
bmcgPFByaWtlLkxpYW5nQGFtZC5jb20+DQo+IENjOlZpdGFseSBQcm9zeWFrIDx2aXRhbHkucHJv
c3lha0BhbWQuY29tPiBDYzpBbGV4IERldWNoZXINCj4gPGFsZXhhbmRlci5kZXVjaGVyQGFtZC5j
b20+IENjOkNocmlzdGlhbiBLw7ZuaWcgPGNocmlzdGlhbi5rb2VuaWdAYW1kLmNvbT4NCg0KDQpU
aGUgY29sb24gc2hvdWxkIGZvbGxvdyB1cCBhIHNwYWNlIGFoZWFkIG9mIHRoZSBDYyBtYWlsIGFk
ZHJlc3MuDQoNCg0KPiBTaWduZWQtb2ZmLWJ5OiBKZXNzZSBaaGFuZyA8SmVzc2UuWmhhbmdAYW1k
LmNvbT4NCj4gLS0tDQo+ICBkcml2ZXJzL2dwdS9kcm0vYW1kL2FtZGdwdS9hbWRncHVfdXNlcnEu
YyB8IDExICsrKysrKysrKy0tDQo+ICAxIGZpbGUgY2hhbmdlZCwgOSBpbnNlcnRpb25zKCspLCAy
IGRlbGV0aW9ucygtKQ0KPg0KPiBkaWZmIC0tZ2l0IGEvZHJpdmVycy9ncHUvZHJtL2FtZC9hbWRn
cHUvYW1kZ3B1X3VzZXJxLmMNCj4gYi9kcml2ZXJzL2dwdS9kcm0vYW1kL2FtZGdwdS9hbWRncHVf
dXNlcnEuYw0KPiBpbmRleCA3ODM0NTlmMWM4NDEuLjA5YzYyODllNDFjNyAxMDA2NDQNCj4gLS0t
IGEvZHJpdmVycy9ncHUvZHJtL2FtZC9hbWRncHUvYW1kZ3B1X3VzZXJxLmMNCj4gKysrIGIvZHJp
dmVycy9ncHUvZHJtL2FtZC9hbWRncHUvYW1kZ3B1X3VzZXJxLmMNCj4gQEAgLTM4NCw3ICszODQs
OSBAQCBzdGF0aWMgaW50IGFtZGdwdV91c2VycV91bm1hcF9oZWxwZXIoc3RydWN0DQo+IGFtZGdw
dV91c2VybW9kZV9xdWV1ZSAqcXVldWUpDQo+ICAgICAgIGludCByOw0KPg0KPiAgICAgICAvKiBU
aGUgcmVzZXQgY2hhbmdlcyB0aGUgcXVldWUgc3RhdGUgYW5kIHRoZSBNRVMgaXMgdW51c2FibGUg
bWVhbndoaWxlICovDQo+IC0gICAgIGd1YXJkKHJ3c2VtX3JlYWQpKCZhZGV2LT5yZXNldF9kb21h
aW4tPnNlbSk7DQo+ICsgICAgIGlmICghZG93bl9yZWFkX3RyeWxvY2soJmFkZXYtPnJlc2V0X2Rv
bWFpbi0+c2VtKSkNCj4gKyAgICAgICAgICAgICByZXR1cm4gLUVQRVJNOw0KPiArDQoNCldlIHNo
b3VsZCB3YWl0IGZvciB0aGUgb25nb2luZyBHUFUgcmVzZXQgdG8gY29tcGxldGUgYW5kIHRoZW4g
cHJvY2VlZCB3aXRoDQp0aGUgdXNlciBxdWV1ZSBtYXAvdW5tYXAgb3BlcmF0aW9uIGJhc2VkIG9u
IHRoZSB1cGRhdGVkIHF1ZXVlIHN0YXRlLg0KDQpSZXR1cm5pbmcgLUVQRVJNIG9uIGxvY2sgY29u
dGVudGlvbiB3b3VsZCBpbnRyb2R1Y2Ugc3B1cmlvdXMgZmFpbHVyZXMuIEluIHBhcnRpY3VsYXIs
IHRoZSBjYWxsZXJzIG1heSBpbnRlcnByZXQgYW4gdW5tYXANCmZhaWx1cmUgYXMgYSBNRVMgZmFp
bHVyZSBhbmQgdHJpZ2dlciBhbm90aGVyIEdQVSByZXNldC4NCg0KDQo+ICAgICAgIGlmICgocXVl
dWUtPnN0YXRlID09IEFNREdQVV9VU0VSUV9TVEFURV9NQVBQRUQpIHx8DQo+ICAgICAgICAgICAo
cXVldWUtPnN0YXRlID09IEFNREdQVV9VU0VSUV9TVEFURV9QUkVFTVBURUQpKSB7DQo+ICAgICAg
ICAgICAgICAgdHJhY2VfYW1kZ3B1X3VzZXJxX3N0YXRlX3N0YXJ0KHF1ZXVlKTsNCj4gQEAgLTM5
Myw2ICszOTUsNyBAQCBzdGF0aWMgaW50IGFtZGdwdV91c2VycV91bm1hcF9oZWxwZXIoc3RydWN0
DQo+IGFtZGdwdV91c2VybW9kZV9xdWV1ZSAqcXVldWUpDQo+ICAgICAgICAgICAgICAgaWYgKHIp
IHsNCj4gICAgICAgICAgICAgICAgICAgICAgIHRyYWNlX2FtZGdwdV91c2VycV9zdGF0ZV9jaGFu
Z2VkKHF1ZXVlLA0KPiBBTURHUFVfVVNFUlFfU1RBVEVfSFVORyk7DQo+ICAgICAgICAgICAgICAg
ICAgICAgICBxdWV1ZS0+c3RhdGUgPSBBTURHUFVfVVNFUlFfU1RBVEVfSFVORzsNCj4gKyAgICAg
ICAgICAgICAgICAgICAgIHVwX3JlYWQoJmFkZXYtPnJlc2V0X2RvbWFpbi0+c2VtKTsNCj4gICAg
ICAgICAgICAgICAgICAgICAgIHJldHVybiByOw0KPiAgICAgICAgICAgICAgIH0gZWxzZSB7DQo+
ICAgICAgICAgICAgICAgICAgICAgICB0cmFjZV9hbWRncHVfdXNlcnFfc3RhdGVfY2hhbmdlZChx
dWV1ZSwNCj4gQU1ER1BVX1VTRVJRX1NUQVRFX1VOTUFQUEVEKTsgQEAgLTQwMCw2ICs0MDMsNyBA
QCBzdGF0aWMgaW50DQo+IGFtZGdwdV91c2VycV91bm1hcF9oZWxwZXIoc3RydWN0IGFtZGdwdV91
c2VybW9kZV9xdWV1ZSAqcXVldWUpDQo+ICAgICAgICAgICAgICAgfQ0KPiAgICAgICB9DQo+DQo+
ICsgICAgIHVwX3JlYWQoJmFkZXYtPnJlc2V0X2RvbWFpbi0+c2VtKTsNCj4gICAgICAgcmV0dXJu
IDA7DQo+ICB9DQo+DQo+IEBAIC00MTIsNyArNDE2LDggQEAgc3RhdGljIGludCBhbWRncHVfdXNl
cnFfbWFwX2hlbHBlcihzdHJ1Y3QNCj4gYW1kZ3B1X3VzZXJtb2RlX3F1ZXVlICpxdWV1ZSkNCj4g
ICAgICAgaW50IHI7DQo+DQo+ICAgICAgIC8qIFRoZSByZXNldCBjaGFuZ2VzIHRoZSBxdWV1ZSBz
dGF0ZSBhbmQgdGhlIE1FUyBpcyB1bnVzYWJsZSBtZWFud2hpbGUgKi8NCj4gLSAgICAgZ3VhcmQo
cndzZW1fcmVhZCkoJmFkZXYtPnJlc2V0X2RvbWFpbi0+c2VtKTsNCj4gKyAgICAgaWYgKCFkb3du
X3JlYWRfdHJ5bG9jaygmYWRldi0+cmVzZXRfZG9tYWluLT5zZW0pKQ0KPiArICAgICAgICAgICAg
IHJldHVybiAtRVBFUk07DQo+ICAgICAgIGlmIChxdWV1ZS0+c3RhdGUgPT0gQU1ER1BVX1VTRVJR
X1NUQVRFX1VOTUFQUEVEKSB7DQo+ICAgICAgICAgICAgICAgdHJhY2VfYW1kZ3B1X3VzZXJxX3N0
YXRlX3N0YXJ0KHF1ZXVlKTsNCj4NCj4gQEAgLTQyMCw2ICs0MjUsNyBAQCBzdGF0aWMgaW50IGFt
ZGdwdV91c2VycV9tYXBfaGVscGVyKHN0cnVjdA0KPiBhbWRncHVfdXNlcm1vZGVfcXVldWUgKnF1
ZXVlKQ0KPiAgICAgICAgICAgICAgIGlmIChyKSB7DQo+ICAgICAgICAgICAgICAgICAgICAgICB0
cmFjZV9hbWRncHVfdXNlcnFfc3RhdGVfY2hhbmdlZChxdWV1ZSwNCj4gQU1ER1BVX1VTRVJRX1NU
QVRFX0hVTkcpOw0KPiAgICAgICAgICAgICAgICAgICAgICAgcXVldWUtPnN0YXRlID0gQU1ER1BV
X1VTRVJRX1NUQVRFX0hVTkc7DQo+ICsgICAgICAgICAgICAgICAgICAgICB1cF9yZWFkKCZhZGV2
LT5yZXNldF9kb21haW4tPnNlbSk7DQo+ICAgICAgICAgICAgICAgICAgICAgICByZXR1cm4gcjsN
Cj4gICAgICAgICAgICAgICB9IGVsc2Ugew0KPiAgICAgICAgICAgICAgICAgICAgICAgdHJhY2Vf
YW1kZ3B1X3VzZXJxX3N0YXRlX2NoYW5nZWQocXVldWUsDQo+IEFNREdQVV9VU0VSUV9TVEFURV9N
QVBQRUQpOyBAQCAtNDI3LDYgKzQzMyw3IEBAIHN0YXRpYyBpbnQNCj4gYW1kZ3B1X3VzZXJxX21h
cF9oZWxwZXIoc3RydWN0IGFtZGdwdV91c2VybW9kZV9xdWV1ZSAqcXVldWUpDQo+ICAgICAgICAg
ICAgICAgfQ0KPiAgICAgICB9DQo+DQo+ICsgICAgIHVwX3JlYWQoJmFkZXYtPnJlc2V0X2RvbWFp
bi0+c2VtKTsNCj4gICAgICAgcmV0dXJuIDA7DQo+ICB9DQo+DQo+IC0tDQo+IDIuNTAuMQ0KDQo=
