Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E43DF606A32E
	for <amd-gfx@archiver.kernel.org>; Fri, 11 Dec 2026 02:00:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=mnhDrlqv
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 83220113163;
	Fri, 11 Dec 2026 02:00:16 +0000 (UTC)
Received: from CH5PR02CU005.outbound.protection.outlook.com
 (mail-northcentralusazon11012066.outbound.protection.outlook.com
 [40.107.200.66])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B8DF6113164
 for <amd-gfx@lists.freedesktop.org>; Fri, 11 Dec 2026 02:00:10 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=EfT4B/FWajYF5vLsuFCFYjIhoRs4s2G+TzjiymCJVVz1YSdArIv5fQL45q+2/F0x/Z+8BIC+bGSs2yNF/CDKmFFl8COM+oK/2F0nZnq2XrfG/A0Owbu5AnVSW1Fna3mRzLH6zCOtENkUi4sjB1kC932ESFXL9pykk5JcMF0i7mqoGiPt4UBvDwP1XqgNCdBjf13Wh0bPTApzv5s9RaQj2cYgCNXlpAvoaDMjq1KFskfS4ZqMR8oPuvHSYehFmd6/uQvHpGa2uG7R4Qs/NlDBm7d47Gt/u8uDai4hSJZArAI0DjwVWd3MzKeC76ecWAyUHG8PmtdvRzduYBBfMDHlYA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=J0QXbJvK6vK0HSDntXS/pyMzry9RlPWqVIiPzth1gLA=;
 b=MEweU//5zljs4qoykxhrZnhRMKn/k9oioE5BM0qnVWACNXVuwOrhJUz/xX5SVyOjFE/wTsXqVl/9HY2Qq1c3rrtjjEDkgs5XsQbw4bfzc3MScQ/YInQaFkgL5cLizuTpYMzxUmbQQPz5I8pOzYQzretKM6HMM59koX4eoGnNavM8Hjr1A46CbLDYvRXe58qFV5unaKB2FTbJkpTzmJsR9syDFUMF1Y7lAoiDT9yPC4FK43LGYVjrKQroAYce/Kg3f61UIDCa7Bvfud+1ykMY/3+l0B65ATqG/ia6S3ADuKKTiGHIz/oYOb0h2PEjYesLWb78hKQrs3ndnoVLAT50PQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=J0QXbJvK6vK0HSDntXS/pyMzry9RlPWqVIiPzth1gLA=;
 b=mnhDrlqvpC5huvM3cmOqZseaVZRkrPH1hlChaMYB3xiJ0VknlZk/Jx/p6cSVhvkNSWjXHOIBDI9i7yNiAynDhgaIitLYVovoJ3fvFvM1AraJe/kY5QEFsjUsvKK2YOIGpDBpQt/JD4mVRffxoxlkEnZyTMY8FjU0lML3auGk7GU=
Received: from MW4SPRMB0025.namprd12.prod.outlook.com (2603:10b6:303:18f::13)
 by DM3PR12MB9389.namprd12.prod.outlook.com (2603:10b6:0:46::9) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.15; Fri, 11 Dec 2026 02:00:05 +0000
Received: from MW4SPRMB0025.namprd12.prod.outlook.com
 ([fe80::8743:fbd4:589c:9ed3]) by MW4SPRMB0025.namprd12.prod.outlook.com
 ([fe80::8743:fbd4:589c:9ed3%6]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 02:00:05 +0000
From: "Liang, Prike" <Prike.Liang@amd.com>
To: Alex Deucher <alexdeucher@gmail.com>, "Pelloux-Prayer, Pierre-Eric"
 <Pierre-eric.Pelloux-prayer@amd.com>
CC: "amd-gfx@lists.freedesktop.org" <amd-gfx@lists.freedesktop.org>, "Deucher, 
 Alexander" <Alexander.Deucher@amd.com>, "Koenig, Christian"
 <Christian.Koenig@amd.com>, "Khatri, Sunil" <Sunil.Khatri@amd.com>
Subject: RE: [PATCH RESEND 1/4] drm/amdgpu: add UAPI for user queue query
 status
Thread-Topic: [PATCH RESEND 1/4] drm/amdgpu: add UAPI for user queue query
 status
Thread-Index: AQHddmSla16tFi7jI0C0DruxzIC3V7dVaKKAgAHN/eA=
Date: Fri, 11 Dec 2026 02:00:04 +0000
Message-ID: <MW4SPRMB00255410C755EC890372AD92FB532@MW4SPRMB0025.namprd12.prod.outlook.com>
References: <20261117072353.537506-1-Prike.Liang@amd.com>
 <CADnq5_Mj-RrJhXD6WNHG2oTwZw-wFCRtAKhHmJ8m1b5S+qXkxQ@mail.gmail.com>
In-Reply-To: <CADnq5_Mj-RrJhXD6WNHG2oTwZw-wFCRtAKhHmJ8m1b5S+qXkxQ@mail.gmail.com>
Accept-Language: en-US
Content-Language: en-US
X-Mentions: Pierre-eric.Pelloux-prayer@amd.com
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Enabled=True;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_SiteId=3dd8961f-e488-4e60-8e11-a82d994e183d;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_SetDate=2026-12-11T01:48:22.0000000Z;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Name=AMD General
 v26; MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_ContentBits=3;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Method=Standard
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MW4SPRMB0025:EE_|DM3PR12MB9389:EE_
x-ms-office365-filtering-correlation-id: 5fd5f2a4-35d0-42f2-0764-08df572a7997
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|366016|376014|23010399003|1800799024|11063799006|4143699003|6133799003|261009223027099003|3023799007|38070700021|22082099003|261028144727099003|10067099003|18002099003|56012099006|261026140227099003|261022105027099003|261102123227099003|261021121427099003|261022075727099003;
x-microsoft-antispam-message-info: /TZvbMG0sjfjJupcNc+cVrR+h9XHRU0x86g7Tu2EjZkykeuQA01qVObTgrAR5J9KrG8Y4aneuLSJV6DoHSx8/DEpBT9HDwnQI5em1LeNVgCvhXzNnnYSTVm2mcKZVOmCT04oLwQHsTR3KzKxJMtoushMuGkXyC7nsYiFQWQDotAFH2T4dw8taRb1dtA2b7MKYr6uAGGE0sovmcAEDMeAMP9+j5sV1dMXOfyM9/EuPmo0ElO6QcuoiTlSOE3X6O2/G7WrNJg2weST0fLGL4Jh6sWHXH3l+vyJa7CReVuCiBmRWNlOgghGRLr3RfD5NxO76kLnsnhtobRrUuveTmlL/9mtNww2nyukHOY7QM9AoV+UnQ2b9uc4DWfhSJHxGijkf+bw7BwhcoTc8Tjy99UJTVTv5UnlFnr3R7Gga8yI39z+LbC72sHW5IbcL2uXgMNpohPxYqHoSprA+zaIfKIvQRi3miIpySFRLGVQbWlRT2SvkHe6RXirtRPOxl125/XD2peEz6zGD8SD80RZUAKyUF3ExqqWm+oDteBJoVeHJKRRirZjuiFTr1t32Xz3Tik6owoJW+tabs/Ia1QChgvF2F1/z7M6/UPiKMuFNjnCwlhnKGSPbJdtPdv3QZ21/VTGwyu2KEqTaTxXw8BCviLT4ZvHHghlkrk1XCieG3/IOMx9W8C7tdSMfkoULrevfj1A8LK8homETe9fVzz7LurQMLFoSqziO/bUJsLhwpXUfEU=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MW4SPRMB0025.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(376014)(23010399003)(1800799024)(11063799006)(4143699003)(6133799003)(261009223027099003)(3023799007)(38070700021)(22082099003)(261028144727099003)(10067099003)(18002099003)(56012099006)(261026140227099003)(261022105027099003)(261102123227099003)(261021121427099003)(261022075727099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?R29aMWZGNWJFcFJmKzdnOURxbWlyZmVNbStYeUFHWFVXUU1VNjAyOTRmMjdo?=
 =?utf-8?B?V2tsdDFRcUphTWxCZzRxUVdkRW01ZjdVcDk2MWxxR0RHS2NPSHMwT09EUVNO?=
 =?utf-8?B?L25CdGZWQ01WdDBGNGlNN1oyU2p2RnBOcmwrM2gwK08weHZucC93WVIydTla?=
 =?utf-8?B?cTlxL2lHMllOTjQxRllkYmVoWjhpSG9oR0xmeGxnaTFQSkszOUtYMzY4end6?=
 =?utf-8?B?NkFRa3BmRkE1eVdjRGdMcGFERFR1ZENhVkNlU1lQMGpKY2N1L1M0RkZXR0NR?=
 =?utf-8?B?ZTd6aU9aRzRiUWpNTy94dFVubDYwRFY3UVluVTlqaTV3M0RQRmhLTGNmenFG?=
 =?utf-8?B?dzNVWDc2TXVnWFFaa1R3cjg1SWlhdlNETWdpcE9ZMm10aGdHa2lvUEJjOFVt?=
 =?utf-8?B?cWpFZ2lWamM0bnRLbjE0ckkvRHYrNEFLL3RaS1l4YWVwVWkzVVN1djVneFBk?=
 =?utf-8?B?ZGRIYzkvMEk1U3dEakJ2cWpkdWhuU1Q1NTVLU3JtQXlMWEhucEtJQnNTUy8v?=
 =?utf-8?B?NDlOb0RiUE5LOWl5UEFrRGlkUDR6TzZoRmVZRmtwc3MyRkJ0aUd0dFpoc3or?=
 =?utf-8?B?VXhyODNOV3dwclVIYWFJVDdLUHoxd1hQSEV5NWZseVhNQWQwU2lKVGE1SjZs?=
 =?utf-8?B?Uk9mVXExUXRmK0VUYjZtNk5ZU29YMUprS1l6S2h2TmJMSlZzZ0RQRERQYUow?=
 =?utf-8?B?cGo1UXBHYVFudlJqbXZZOFZwbUs5KzR3M2RKV3oxM3N1b2hRclpKeDdaM2RR?=
 =?utf-8?B?YjNsUVByN1ZKQm54Y2QrUm5oVElTc0V2UWtyYzkyZFJXV0pHUU1iWEFBY2tq?=
 =?utf-8?B?dGN0RHJlYmJCOFZVV0wrbVR5TTFBRFBTZS9tVlY0VVBDaUVRdS9DS1hteDNO?=
 =?utf-8?B?WGdXZWtNWWRKYjdDQUk4SXB5WE5sUTBCc0FjTnYrWnNUMUtyWWREa0tzVmIv?=
 =?utf-8?B?eTdObndVcEcvelU3SEFCRzRLamZkUzgzL2NGQ2g1Q3lPTXdlMTBuUmt0YVZ4?=
 =?utf-8?B?TDlaV2xKeTZBQTJIY04rVnBKZkcrNUNHSGZLS1BzVVRxTHVRQm1XcmVMRVl5?=
 =?utf-8?B?S2gzWHplalV5ZmpBdmE0QWM2VUdzK210N3owQytkZEpkVGFweWxQL0xOMjBB?=
 =?utf-8?B?Z0NlNDhFR1l4c3lqanhrcU91M1lHRERDdVJydDlNQ01SaCtVdmZiQ00rVHdx?=
 =?utf-8?B?aDBJbVlnUStHMzg1bVJqOUcwcmc5N2cvSVR6YjRER0ZXc1l6VnhaQXl1MHYv?=
 =?utf-8?B?QlBJTm5idS9HRlV2L2hCeEx3UG95RGwrNkozVmJsYjZEMEhDa1pReWd5UnZM?=
 =?utf-8?B?YldqNmRHckNtT21NcnRFVzd3d3g3eWZTZjBmSEhHZURJeFBuSHE1WG1jMnR1?=
 =?utf-8?B?N21SclRoWE1iQlNXOWRobnF6N3A1c2lGcG5uWU1xck5mbEo5c2JKNkhibENQ?=
 =?utf-8?B?UXIwUEJGNzk1Ym5TVFZ4OXVzaHJ6Z1NOd0pvVzJBaG5nSDNTMjUxZ0hpanhu?=
 =?utf-8?B?ejVkUmxpNE5XM2NvMXVWTDhpMWw4REVIc1FYYzRBUkh1S2JnUXpXVWxzNW5J?=
 =?utf-8?B?SGIyU0hHMkVNSklFS0EvWmVYRE0xN1p4TXRqanR5SkdOVzRBV05MTExOQmkr?=
 =?utf-8?B?cStvRVpVTEJydTlMWEkwRWFkb00yZXZYSEM3cXRKcW02ZVIxQktnc2FjWTlj?=
 =?utf-8?B?Zm9tSWVHKy9mb0xKQXJFcHA5cjBoTkNKL2lmd0ZpdnFENms2OUkwclM2UCty?=
 =?utf-8?B?bDd5WWhpb3NNcHpZZnJJWDZmV0JhdzZuMlpnNENWdDg3eG1aQ2swbU1TUjEv?=
 =?utf-8?B?NHlLZFRaa1dKUzJ1Z2ZhK0oxWC9zaEtUMXZvMDZoNVVLc3BpWVBPQWsveC9w?=
 =?utf-8?B?U3lmbWdCNUlHOFFrQ3lZNmpmTW5LS0V1SlpkS08zaEJpZnB1MVNDMjRKSWJj?=
 =?utf-8?B?U3NLMmdrZ1dpZE16RHl4VFNrbWdVcStDKzJqQzhMbUNqUStIQTZpRmVOK1FN?=
 =?utf-8?B?V2pkVGh5L3h0UDVPREw4STM1SGJxdWJnak1KNHhlaFNGRnM3WUZjTnFnb0FC?=
 =?utf-8?B?czNoRmxNbmVSYlFQUGtpY0MyV3h2WG9FeXdvR2NCOFNNZ2Q5b29UcU9Xc3Ew?=
 =?utf-8?B?Ykw0TjQwWFNVeENuZm1BOHYxbEo3MkhVd0ZkRC9qS2tBSUVicldDUUQ0RjNL?=
 =?utf-8?B?dllrTityMEFMTzRHcnhiNVpkSllVNkJOS1piRUdZL0Y2dnlDc0xVVG1ueGNF?=
 =?utf-8?B?UEpyd3BZcVIycDhwcEMrVHBPa1kyR3QxWml2Wm94VGNvYWNMQWFqRnZPN0VK?=
 =?utf-8?Q?iF4kj4vqoTLXO7acK2?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MW4SPRMB0025.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5fd5f2a4-35d0-42f2-0764-08df572a7997
X-MS-Exchange-CrossTenant-originalarrivaltime: 11 Dec 2026 02:00:04.9945 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: V8joPFU1Z2JJB6/noaR2gN/LiGHE/1nN79eZGriW83hRwyRh7ltq9K2SogbKTOw9
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM3PR12MB9389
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

QU1EIEdlbmVyYWwNCg0KPiAtLS0tLU9yaWdpbmFsIE1lc3NhZ2UtLS0tLQ0KPiBGcm9tOiBBbGV4
IERldWNoZXIgPGFsZXhkZXVjaGVyQGdtYWlsLmNvbT4NCj4gU2VudDogVGh1cnNkYXksIERlY2Vt
YmVyIDEwLCAyMDI2IDY6MTUgQU0NCj4gVG86IExpYW5nLCBQcmlrZSA8UHJpa2UuTGlhbmdAYW1k
LmNvbT4NCj4gQ2M6IGFtZC1nZnhAbGlzdHMuZnJlZWRlc2t0b3Aub3JnOyBEZXVjaGVyLCBBbGV4
YW5kZXINCj4gPEFsZXhhbmRlci5EZXVjaGVyQGFtZC5jb20+OyBLb2VuaWcsIENocmlzdGlhbiA8
Q2hyaXN0aWFuLktvZW5pZ0BhbWQuY29tPjsNCj4gUGVsbG91eC1QcmF5ZXIsIFBpZXJyZS1Fcmlj
IDxQaWVycmUtZXJpYy5QZWxsb3V4LXByYXllckBhbWQuY29tPjsgS2hhdHJpLCBTdW5pbA0KPiA8
U3VuaWwuS2hhdHJpQGFtZC5jb20+DQo+IFN1YmplY3Q6IFJlOiBbUEFUQ0ggUkVTRU5EIDEvNF0g
ZHJtL2FtZGdwdTogYWRkIFVBUEkgZm9yIHVzZXIgcXVldWUgcXVlcnkNCj4gc3RhdHVzDQo+DQo+
IE9uIFR1ZSwgTm92IDE3LCAyMDI2IGF0IDI6MjTigK9BTSBQcmlrZSBMaWFuZyA8UHJpa2UuTGlh
bmdAYW1kLmNvbT4gd3JvdGU6DQo+ID4NCj4gPiBGcm9tOiBBbGV4IERldWNoZXIgPGFsZXhhbmRl
ci5kZXVjaGVyQGFtZC5jb20+DQo+ID4NCj4gPiBBZGQgYW4gQVBJIHRvIHF1ZXJ5IHdoZXRoZXIg
YSBxdWV1ZSBpcyBicm9rZW4gYmVjYXVzZSBpdCBpcyBodW5nIG9yDQo+ID4gVlJBTSBoYXMgYmVl
biBsb3N0LiBSZXBvcnQgZWl0aGVyIGNvbmRpdGlvbiB0aHJvdWdoIGEgc2luZ2xlIEJST0tFTiBm
bGFnLg0KPiA+DQo+ID4gUmV2aWV3ZWQtYnk6IENocmlzdGlhbiBLw7ZuaWcgPGNocmlzdGlhbi5r
b2VuaWdAYW1kLmNvbT4NCj4gPiBSZXZpZXdlZC1ieTogU3VuaWwgS2hhdHJpIDxzdW5pbC5raGF0
cmlAYW1kLmNvbT4NCj4gPiBTaWduZWQtb2ZmLWJ5OiBBbGV4IERldWNoZXIgPGFsZXhhbmRlci5k
ZXVjaGVyQGFtZC5jb20+DQo+ID4gUmV2aWV3ZWQtYnk6IFByaWtlIExpYW5nIDxQcmlrZS5MaWFu
Z0BhbWQuY29tPg0KPg0KPiBJIHRoaW5rIGp1c3Qgc3F1YXNoIGFsbCB0aGVzZSBwYXRjaGVzIGlu
dG8gdHdvLiAgT25lIHRvIGFkZCB0aGUgVUFQSSBhbmQgb25lIGZvciB0aGUNCj4gaW1wbGVtZW50
YXRpb24uICBZb3UgZGlkIG1vc3Qgb2YgdGhlIHdvcmsgc28gZmVlbCBmcmVlIHRvIHRha2Ugb3du
ZXJzaGlwIG9mIHRoZQ0KPiBwYXRjaGVzLiAgSW5jbHVkZSBhIGxpbmsgdGhlIHRoZSBwcm9wb3Nl
ZCBtZXNhIGFuZCBsaWJkcm0gY2hhbmdlcyBhbmQgeW91IGNhbg0KPiBhZGQ6DQo+IFJldmlld2Vk
LWJ5OiBBbGV4IERldWNoZXIgPGFsZXhhbmRlci5kZXVjaGVyQGFtZC5jb20+DQoNClRoYW5rcywg
QWxleCwgZm9yIHRoZSByZXZpZXchIEkgd2lsbCBpbmNsdWRlIHRoZSBsaWJkcm0gYW5kIE1lc2Eg
TVIgbGlua3MgaW4gdGhlIGNvbW1pdCBsb2cgYmVmb3JlIHB1c2hpbmcgdGhlIHBhdGNoZXMuDQoN
CkBQZWxsb3V4LVByYXllciwgUGllcnJlLUVyaWMgY291bGQgeW91IHBsZWFzZSBzaGFyZSB0aGUg
TWVzYSBNUiBsaW5rIGhlcmU/DQoNClRoYW5rcywNCiAgIFByaWtlDQoNCj4gPiAtLS0NCj4gPiAg
aW5jbHVkZS91YXBpL2RybS9hbWRncHVfZHJtLmggfCAxMSArKysrKysrKysrKw0KPiA+ICAxIGZp
bGUgY2hhbmdlZCwgMTEgaW5zZXJ0aW9ucygrKQ0KPiA+DQo+ID4gZGlmZiAtLWdpdCBhL2luY2x1
ZGUvdWFwaS9kcm0vYW1kZ3B1X2RybS5oDQo+ID4gYi9pbmNsdWRlL3VhcGkvZHJtL2FtZGdwdV9k
cm0uaCBpbmRleCAyOTAwOWY2YWFiZGUuLmExZGEyODMzNjEwZg0KPiA+IDEwMDY0NA0KPiA+IC0t
LSBhL2luY2x1ZGUvdWFwaS9kcm0vYW1kZ3B1X2RybS5oDQo+ID4gKysrIGIvaW5jbHVkZS91YXBp
L2RybS9hbWRncHVfZHJtLmgNCj4gPiBAQCAtMzQwLDYgKzM0MCw3IEBAIHVuaW9uIGRybV9hbWRn
cHVfY3R4IHsNCj4gPiAgLyogdXNlciBxdWV1ZSBJT0NUTCBvcGVyYXRpb25zICovDQo+ID4gICNk
ZWZpbmUgQU1ER1BVX1VTRVJRX09QX0NSRUFURSAxDQo+ID4gICNkZWZpbmUgQU1ER1BVX1VTRVJR
X09QX0ZSRUUgICAyDQo+ID4gKyNkZWZpbmUgQU1ER1BVX1VTRVJRX09QX1FVRVJZX1NUQVRVUyAg
IDMNCj4gPg0KPiA+ICAvKiBxdWV1ZSBwcmlvcml0eSBsZXZlbHMgKi8NCj4gPiAgLyogbG93IDwg
bm9ybWFsIGxvdyA8IG5vcm1hbCBoaWdoIDwgaGlnaCAqLyBAQCAtMzUyLDYgKzM1Myw5IEBAIHVu
aW9uDQo+ID4gZHJtX2FtZGdwdV9jdHggew0KPiA+ICAvKiBmb3IgcXVldWVzIHRoYXQgbmVlZCBh
Y2Nlc3MgdG8gcHJvdGVjdGVkIGNvbnRlbnQgKi8gICNkZWZpbmUNCj4gPiBBTURHUFVfVVNFUlFf
Q1JFQVRFX0ZMQUdTX1FVRVVFX1NFQ1VSRSAgKDEgPDwgMikNCj4gPg0KPiA+ICsvKiB0aGUgcXVl
dWUgaXMgYnJva2VuIGJlY2F1c2UgaXQgaXMgaHVuZyBvciBWUkFNIHdhcyBsb3N0ICovICNkZWZp
bmUNCj4gPiArQU1ER1BVX1VTRVJRX1FVRVJZX1NUQVRVU19GTEFHU19CUk9LRU4gICgxIDw8IDAp
DQo+ID4gKw0KPiA+ICAvKg0KPiA+ICAgKiBUaGlzIHN0cnVjdHVyZSBpcyBhIGNvbnRhaW5lciB0
byBwYXNzIGlucHV0IGNvbmZpZ3VyYXRpb24NCj4gPiAgICogaW5mbyBmb3IgYWxsIHN1cHBvcnRl
ZCB1c2VycXVldWUgcmVsYXRlZCBvcGVyYXRpb25zLg0KPiA+IEBAIC00MzMsOSArNDM3LDE2IEBA
IHN0cnVjdCBkcm1fYW1kZ3B1X3VzZXJxX291dCB7DQo+ID4gICAgICAgICBfX3UzMiBfcGFkOw0K
PiA+ICB9Ow0KPiA+DQo+ID4gKy8qIFRoZSBzdHJ1Y3R1cmUgdG8gY2Fycnkgb3V0cHV0IG9mIHVz
ZXJxdWV1ZSBvcHMgKi8gc3RydWN0DQo+ID4gK2RybV9hbWRncHVfdXNlcnFfb3V0X3F1ZXJ5X3N0
YXRlIHsNCj4gPiArICAgICAgIF9fdTMyIGZsYWdzOw0KPiA+ICsgICAgICAgX191MzIgX3BhZDsN
Cj4gPiArfTsNCj4gPiArDQo+ID4gIHVuaW9uIGRybV9hbWRncHVfdXNlcnEgew0KPiA+ICAgICAg
ICAgc3RydWN0IGRybV9hbWRncHVfdXNlcnFfaW4gaW47DQo+ID4gICAgICAgICBzdHJ1Y3QgZHJt
X2FtZGdwdV91c2VycV9vdXQgb3V0Ow0KPiA+ICsgICAgICAgc3RydWN0IGRybV9hbWRncHVfdXNl
cnFfb3V0X3F1ZXJ5X3N0YXRlIG91dF9xczsNCj4gPiAgfTsNCj4gPg0KPiA+ICAvKiBHRlggVjEx
IElQIHNwZWNpZmljIE1RRCBwYXJhbWV0ZXJzICovDQo+ID4gLS0NCj4gPiAyLjM0LjENCj4gPg0K
