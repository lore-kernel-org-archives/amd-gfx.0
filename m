Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0732F606A31D
	for <amd-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 06:22:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=goNNyq8N
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9421710E1B1;
	Mon,  7 Dec 2026 06:22:06 +0000 (UTC)
Received: from CH5PR02CU005.outbound.protection.outlook.com
 (mail-northcentralusazon11012053.outbound.protection.outlook.com
 [40.107.200.53])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D37B710E1B1;
 Mon,  7 Dec 2026 06:21:59 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=uXlP+VGAoYrnkGbf/L9TsQIBVdv09rpGxJj13YAdhzfqlG6wZVJ2gH4DkIeBDdUAKsciswXJ/G0Ky4cjJPMrutS3Km/31T65GETwAIoYj7vmvxaMO2rbGUDY5890hHobH0WoZuJsKx8J8C9uULj8IwOug8zF8hSacwrFnfK+bNJxpYKDq7enjNtuvpjO1KvD/uyNO6dmNuLy7yJ/eV33eslft8Vu9znt8RpZ2nGXq3DJkdnjnwa6RYgnv0YuDmUJ0Yt5oQZRtFNJAbjA/PPu1i93tM0PzxXfFZGfUfIEmI+2e6KLZHlbnlUq3Y168ZVxadGgeSWaS/tU2uT/zMth2Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=IWqf34+dkjZrT30oeid+qVyCTQ2atuQ4C2MlHs5pAfY=;
 b=ZeuFzHoGhD2E5p/qKub3JYIxVdc2ReJ63SDp3InaYKzd0EWQaFRB/Ct2TM54erHkBjtj3s8jeUPnU9N/aiZjkHsp24cKpcH7b673QCBFRkksfJwkdPrA806SF6iIUoEyzl2bdHrCLSp+tNM0rwj4daTNbmkx3c0icGuuHBG2QZ7o6h0bjKfa8mbujKAi5wkGt0xCaSlD6dYwLqjwLKynF5U7ARCQBi+Xdsa7E5DPimztgURSADB8xp82oCkkJoshW4f31osVcwIuCkfho4R6QjxGU268sNZEdRqmMVek2OGheN81KAQae/+5eQ1b67E7+a/+8l6KVS6tCDQWSmokgQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=IWqf34+dkjZrT30oeid+qVyCTQ2atuQ4C2MlHs5pAfY=;
 b=goNNyq8NOT+mROXQIWd1sgsUIpCQHsWY+j3DfaA7g+eMCKkRMsheEdTfJ6S4uW1Clox7AmIe1V9bZ63VxWMy2Tr7rm9UNlfqp37K9O9SlrZUP6v8gS3B5q2+S91TLXEcFjwK7hKj+CSsDz+reCECtIr6yCz/Z1e+nDnYO6Pp23I=
Received: from CH2PR12MB4168.namprd12.prod.outlook.com (2603:10b6:610:a8::7)
 by SA3PR12MB307772.namprd12.prod.outlook.com (2603:10b6:806:516::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 06:21:56 +0000
Received: from CH2PR12MB4168.namprd12.prod.outlook.com
 ([fe80::762:c8d0:c9ed:ebcd]) by CH2PR12MB4168.namprd12.prod.outlook.com
 ([fe80::762:c8d0:c9ed:ebcd%4]) with mapi id 15.21.0688.009; Mon, 7 Dec 2026
 06:21:56 +0000
From: "Yuan, Perry" <Perry.Yuan@amd.com>
To: "Koenig, Christian" <Christian.Koenig@amd.com>, Natalie Vock
 <natalie.vock@gmx.de>, "Paneer Selvam, Arunpravin"
 <Arunpravin.PaneerSelvam@amd.com>, "Pelloux-Prayer, Pierre-Eric"
 <Pierre-eric.Pelloux-prayer@amd.com>
CC: "Deucher, Alexander" <Alexander.Deucher@amd.com>, "Zhang, Yifan"
 <Yifan1.Zhang@amd.com>, "amd-gfx@lists.freedesktop.org"
 <amd-gfx@lists.freedesktop.org>, "dri-devel@lists.freedesktop.org"
 <dri-devel@lists.freedesktop.org>
Subject: RE: [PATCH 3/3] drm/ttm: Narrow the eviction lock scope when adding
 move fences
Thread-Topic: [PATCH 3/3] drm/ttm: Narrow the eviction lock scope when adding
 move fences
Thread-Index: AQHdgXJ5M08JaPypE0G0HeSh4ZhH3LdIMA4AgAjqP/A=
Date: Mon, 7 Dec 2026 06:21:55 +0000
Message-ID: <CH2PR12MB4168BFE00F400CDD3DA988639C572@CH2PR12MB4168.namprd12.prod.outlook.com>
References: <20261201090028.86494-1-perry.yuan@amd.com>
 <20261201090028.86494-3-perry.yuan@amd.com>
 <929f202c-9120-46a7-ba83-98cf37a4a190@amd.com>
In-Reply-To: <929f202c-9120-46a7-ba83-98cf37a4a190@amd.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Enabled=True;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_SiteId=3dd8961f-e488-4e60-8e11-a82d994e183d;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_SetDate=2026-12-07T05:48:34.0000000Z;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Name=AMD General
 v26; MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_ContentBits=3;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Method=Standard
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CH2PR12MB4168:EE_|SA3PR12MB307772:EE_
x-ms-office365-filtering-correlation-id: 779f52dd-a432-4f78-afeb-08df542a645f
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|376014|23010399003|366016|1800799024|11063799006|4143699003|261009223027099003|261009221227099003|22082099003|18002099003|56012099006|261102130727099003|261102123227099003|261026121527099003|261021123027099003|261021121427099003|261022105027099003|261026140227099003|261028144727099003|10067099003|38070700021;
x-microsoft-antispam-message-info: VEy+6KPHf0zNlydQNG9pr3/pG2O0fUF802dWWQyMkqmFxjDqJADPli1aBf1azCiqORA52plOHwSZyMj+GszNEcfxL1OAUb2w2IeQ1gmYw6FA9zbbx8SUWqNjqCQGzVrCF2V9vTQ8pTCz3zSmJy4U95rj86qRUzamhAlqFiPrVIqMzTzpgIPfI8N3WK1u4YhmaUkIsjjow3BytyJviJdxwOD9OKDtEVxs/m+d5T2W75NInABhaXfII5S83FqNmpPJ0lW4diiLlhLZtp3lnzTHfEwTwEjlXIiTeRcubel/OeMVEQ11YRwqKFtEpOzJqU+hFqnzCHl78ZJJtiHyL0b3ugb5y3G3fiWLhufGMesGjSKupB4sPI0IxauVGw7k4G+lNp9Xsk3YxMEfITP1DiXoDlDL6BSJr6xL1WayV6XyRRotSsRUYasAdajkwYc89A5dQayMfpey0RyFC5ni3WnR/B4OR0VTahd7PSOA15+TWTd7A5NB2g+WCtb+0GJKvXaI1T2VccEDxol2urIJb9kpga9Tn5fsYhklK1zFw7GCdvPEyzEzugl61wPUYqeqIBI+rhJP8yI8jJrtOPNDPLYjECdDF5mU00bChz7FPbdazSNrMfjzHsHfrATKJm8ZOjS4ofLgOZ2sz+7sb+FebuMmBn4zQmZkt/qoSUF+jdHenbs9sJNA9zs3viW/5fvcebrpiai12MBlSY4NXurizaeevGkKBQmousJpV8jNrbrGmHM=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CH2PR12MB4168.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(11063799006)(4143699003)(261009223027099003)(261009221227099003)(22082099003)(18002099003)(56012099006)(261102130727099003)(261102123227099003)(261026121527099003)(261021123027099003)(261021121427099003)(261022105027099003)(261026140227099003)(261028144727099003)(10067099003)(38070700021);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?L3pvdTBLOTB4OW04V245R21pMHpSb3Jhb3FjakN2SUhJQjhXUUYrbHBzWFhw?=
 =?utf-8?B?U29tUC9sZTFFY2pwMHFRczFFemxqa3M5Mmsrb1ZsTm85aXp2c202TzNqOE5L?=
 =?utf-8?B?eGpQYUxmR1lCMzVhaTd0dzVweDZrTXlWNHZrdUlqWWNGVnNSamY5ZXVReDY1?=
 =?utf-8?B?SEhmRW15QVdiaWlVc0hTYmpCZXlKMndSQlRjK0FKOU4xV2JmOG5XcGxERFJm?=
 =?utf-8?B?VldiMGwrYk1pTjlaakNNSDNIM3NNQWczM3AvSFl1VWtLWU5mRFlEMXZvekV5?=
 =?utf-8?B?ZCtTR0lyV2I0bjBwdnQyalhSQUd5WWJhWkZnSXRwZkdGTXhVUVEvRkNBd2lD?=
 =?utf-8?B?WDVzSHVpaXMvWENMSmR3aWFzN0YrbmNUVlh4dlo2cmk3SmZOWnRiSFZHY2d2?=
 =?utf-8?B?d21FeDdvRXRmVHlXK0R0SEtsb1ZIKzJPaUxWSk94MU9sWmFYRG1ETmplaXpF?=
 =?utf-8?B?NldwcUVJMVB3TXA0a2I0Z0kxbGxmR0tCNUhhMHRzNWJUN3dIRTJySDByNFlX?=
 =?utf-8?B?bWMwUFNPbDZ1dkV4dkIxbmpDOUp0WWpzT2pFck5JZzl0cUZkNUZYcFZvUEsr?=
 =?utf-8?B?REhxaWpOc1VzOFZZUkx2citWVGlUV3RTcUJEdVBNYkdRdDZZUFlndUNjUXVC?=
 =?utf-8?B?MjdWbWxjZ1RESWZ4c1V0aDg0YU9kdWQ0KzFUSFllMm5DYi8zTUN5WFNqZWxw?=
 =?utf-8?B?TjRmdjdoMkEwT25TRmZsUGdkem9UWW4waWcwdG9QbGVRSkRaeDRDZ1RzbVNn?=
 =?utf-8?B?UkZralZkZTFjL3Rwd1JOeDlYeXh3QUsyYi8rU0hlU2hPeHZzVXFKY1dsSnRR?=
 =?utf-8?B?bjZIbncxVU1pVlRNc1lhVlRkek8yRVNnZkZJQXF6cWtMa2JzVzFDOWtDcVFQ?=
 =?utf-8?B?TTREMjRLem40ZjRMcnZBTHZ5V0FjMUZucHd3Tm1qaVM2OXJqMjloVmNCdFFn?=
 =?utf-8?B?ZWZCU2FjbkV3NXMydytFeHFGMWo0TlkwMnAzRit0OUdpRktKaTh5UlRURURK?=
 =?utf-8?B?eWtkbkpNWjhlZXVPMThXS3kzeTdpSVZ1K2hMUEJZaEVBOVA4cHRvLzB0WFVJ?=
 =?utf-8?B?Snp6UFFtWk4wSzdPS3Z0MXRYaVJHT1llT0c0NVpWY3dob2lqRmQ3R0V6NllW?=
 =?utf-8?B?bFBrYkVHSW1WeWxZaGhKVUxPcDZxMnhTZlIzVlYxOVdteEhyWU90UmVtdHhX?=
 =?utf-8?B?QTZ2V3F4TXo5eTZNQU0vZEpoNVp5ZGpnejZyTC9tcDNValZNRmhab0J0M2Fy?=
 =?utf-8?B?R2o0QXFGZys3QVY1MWVIRmZ5ODhxekhYVTA4bmtFZjdGS1ZQMUV4OUpGajFP?=
 =?utf-8?B?ZjNLWDZWbzc0TFhYdm90VG5RU28zYnFiR3NZN3JOTE96eXpWdExzb29peWtv?=
 =?utf-8?B?Mzh4SUFIM1QzNkcrVHQrWG14bEdlTWptTVRaVmFtQVRId0E3YmVwMnE4aHhO?=
 =?utf-8?B?K05ZS3lJSWQwR3FlOVJ2ejVJS3UyTVBvWWVzY0lvR2ZSWUp5YXRwTWZYY2RE?=
 =?utf-8?B?cFc3NDJGY3QyNFcwS29VMWVZdnhSMVlLcnczaFNvWEtHUmNCR0hzK05tTThL?=
 =?utf-8?B?SFcyM1RkM25NbFk1bE9UT1ZZQ2VIUS9yZGNJUitwUFplOXlJVWRieGxBd1ZB?=
 =?utf-8?B?eGFpeDBFOW1pdDdtUFB6MWh4Q1lEaUZIVExUaGtNVElGQkEzS0tOditxMmho?=
 =?utf-8?B?cWhPamJUcUhia1pZZzlrN0dxYm5NQU1FUHhpZk1vRlV0L1RadnF5VXhFd1B1?=
 =?utf-8?B?Z1ptY3VPZEp5M3lMdUJWSnhoR2ZVWlBuMHQ1ZTlncEliaVdUSjYxNU5udytG?=
 =?utf-8?B?UGxPSTVFbS9nMENreFF6cXNYTGNVNjhWWkZxYlZGUjNxT2pTNzcyRUJGdTk0?=
 =?utf-8?B?YnFQOFVXYUt4dTJCZFg4YUVyQ1Z3dE1lYzBvQm55Rjl0QTU0RExtUzFWQW1R?=
 =?utf-8?B?cmpBN240U2xpcERBZWozaTVJazdtd211QUdNS09HdUF5eUcyMkJBRmtwa29a?=
 =?utf-8?B?ZHM3blpLZGNEcVYzVmF1KzZpOERnYTNidHA4M3prQ3pWQmdUazhOQ1R4QW10?=
 =?utf-8?B?Qm5UWDVoamUwT21CcWIyQ2dkNFo1QkZ3NTNxdW5NaklYRlFKS1Z5OURxSTY5?=
 =?utf-8?B?OHByNk9MQWZSem5sQTJ4Y3lkSkNhVDQzYmtjYjdTcTRFR3cwSy96TTJDQ0RF?=
 =?utf-8?B?b29taU9pc3VELzdidHh2b0Nxa0pRVzJReVpOdkVSOHlJSENURVNMMnpTZ0Fz?=
 =?utf-8?B?L0hPSUlDU1dnRFdWbVpYb05JYXRlbVpYYk8wSitrU3NaVG80MmV6bmZ3dkkw?=
 =?utf-8?Q?uEzjHTgHK1dasLoHzm?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CH2PR12MB4168.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 779f52dd-a432-4f78-afeb-08df542a645f
X-MS-Exchange-CrossTenant-originalarrivaltime: 07 Dec 2026 06:21:55.8352 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 00CizKyt16+hDPmqlNfhxWuvB5nyK3/CIFA+LirYCcN40Fr3LxqdVEy0u3LKKryiR9ugtOve26TPPwurtNRctg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR12MB307772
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

QU1EIEdlbmVyYWwNCg0KSGkgQ2hyaXN0aWFuLA0KDQo+IC0tLS0tT3JpZ2luYWwgTWVzc2FnZS0t
LS0tDQo+IEZyb206IEtvZW5pZywgQ2hyaXN0aWFuIDxDaHJpc3RpYW4uS29lbmlnQGFtZC5jb20+
DQo+IFNlbnQ6IFR1ZXNkYXksIERlY2VtYmVyIDEsIDIwMjYgOTo0MCBQTQ0KPiBUbzogWXVhbiwg
UGVycnkgPFBlcnJ5Lll1YW5AYW1kLmNvbT47IE5hdGFsaWUgVm9jayA8bmF0YWxpZS52b2NrQGdt
eC5kZT47DQo+IFBhbmVlciBTZWx2YW0sIEFydW5wcmF2aW4gPEFydW5wcmF2aW4uUGFuZWVyU2Vs
dmFtQGFtZC5jb20+OyBQZWxsb3V4LQ0KPiBQcmF5ZXIsIFBpZXJyZS1FcmljIDxQaWVycmUtZXJp
Yy5QZWxsb3V4LXByYXllckBhbWQuY29tPg0KPiBDYzogRGV1Y2hlciwgQWxleGFuZGVyIDxBbGV4
YW5kZXIuRGV1Y2hlckBhbWQuY29tPjsgWmhhbmcsIFlpZmFuDQo+IDxZaWZhbjEuWmhhbmdAYW1k
LmNvbT47IGFtZC1nZnhAbGlzdHMuZnJlZWRlc2t0b3Aub3JnOyBkcmktDQo+IGRldmVsQGxpc3Rz
LmZyZWVkZXNrdG9wLm9yZw0KPiBTdWJqZWN0OiBSZTogW1BBVENIIDMvM10gZHJtL3R0bTogTmFy
cm93IHRoZSBldmljdGlvbiBsb2NrIHNjb3BlIHdoZW4gYWRkaW5nDQo+IG1vdmUgZmVuY2VzDQo+
DQo+IEhpIFBlcnJ5LA0KPg0KPiBmaXJzdCBvZiBhbGwgVFRNIHBhdGNoZXMgbmVlZHMgdG8gYmUg
c2VuZCB0byBOYXRhbGllLCBBcnVuIGFuZCB0aGUgZHJpLWRldmVsIG1haWxpbmcNCj4gbGlzdC4N
Cg0KR290IGl0LCBUaGFua3MgZm9yIHBvaW50aW5nIHRoYXQgb3V0Lg0KDQo+DQo+IEknbSBhbHNv
IGFkZGluZyBQaWVycmUtRXJpYyBzaW5jZSB3ZSBjYW1lIHVwIHdpdGggdGhlIFRUTV9OVU1fTU9W
RV9GRU5DRVMNCj4gdG9nZXRoZXIuDQo+DQo+IE9uIDEyLzEvMjYgMTA6MDAsIFBlcnJ5IFl1YW4g
d3JvdGU6DQo+ID4gVGhlIHJlc291cmNlIG1hbmFnZXIncyBldmljdGlvbl9sb2NrIHByb3RlY3Rz
IGl0cyBldmljdGlvbl9mZW5jZXMgYXJyYXkuDQo+ID4gV2hlbiBhdHRhY2hpbmcgdGhvc2UgZmVu
Y2VzIHRvIGEgQk8sIFRUTSBhbHNvIGhvbGRzIGV2aWN0aW9uX2xvY2sNCj4gPiB3aGlsZQ0KPiA+
IGRtYV9yZXN2X2FkZF9mZW5jZSgpIHNjYW5zIHRoZSBCTydzIHJlc2VydmF0aW9uIGxpc3QgZm9y
IGFuIGVudHJ5IHRvDQo+ID4gcmVwbGFjZS4gVGhhdCBsaXN0IGlzIHByb3RlY3RlZCBieSB0aGUg
cmVzZXJ2YXRpb24gbG9jaywgbm90IGJ5IHRoZQ0KPiA+IG1hbmFnZXIgbG9jay4NCj4gPg0KPiA+
IFRha2UgcmVmZXJlbmNlcyB0byBwZW5kaW5nIGZlbmNlcyB1bmRlciBldmljdGlvbl9sb2NrIGFu
ZCBhZGQgdGhlbSB0bw0KPiA+IHRoZSByZXNlcnZhdGlvbiBvYmplY3QgYWZ0ZXIgZHJvcHBpbmcg
aXQuIFRoaXMga2VlcHMgdGhlIGxpc3Qgc2NhbiBvdXQNCj4gPiBvZiB0aGUgY3JpdGljYWwgc2Vj
dGlvbiBzaGFyZWQgd2l0aCBvdGhlciBhbGxvY2F0b3JzIHVzaW5nIHRoZSBzYW1lDQo+ID4gbWFu
YWdlci4gU2tpcCBjb21wbGV0ZWQgZmVuY2VzLCB3aGljaCBhcmUgbm8gbG9uZ2VyIGRlcGVuZGVu
Y2llcywgYW5kDQo+ID4ga2VlcCByZXR1cm5pbmcgLUVCVVNZIGZvciBhIHBlbmRpbmcgZmVuY2Ug
aW4gdGhlIG5vLXdhaXQgcGF0aC4NCj4gPg0KPiA+IFNpZ25lZC1vZmYtYnk6IFBlcnJ5IFl1YW4g
PHBlcnJ5Lnl1YW5AYW1kLmNvbT4NCj4gPiAtLS0NCj4gPiAgZHJpdmVycy9ncHUvZHJtL3R0bS90
dG1fYm8uYyB8IDI1ICsrKysrKysrKysrKysrKy0tLS0tLS0tLS0NCj4gPiAgMSBmaWxlIGNoYW5n
ZWQsIDE1IGluc2VydGlvbnMoKyksIDEwIGRlbGV0aW9ucygtKQ0KPiA+DQo+ID4gZGlmZiAtLWdp
dCBhL2RyaXZlcnMvZ3B1L2RybS90dG0vdHRtX2JvLmMNCj4gPiBiL2RyaXZlcnMvZ3B1L2RybS90
dG0vdHRtX2JvLmMgaW5kZXggZWY1NmMxOGRlZDFiLi40NWFkY2QyNjc4YTMgMTAwNjQ0DQo+ID4g
LS0tIGEvZHJpdmVycy9ncHUvZHJtL3R0bS90dG1fYm8uYw0KPiA+ICsrKyBiL2RyaXZlcnMvZ3B1
L2RybS90dG0vdHRtX2JvLmMNCj4gPiBAQCAtOTA5LDMzICs5MDksMzggQEAgdm9pZCB0dG1fYm9f
dW5waW4oc3RydWN0IHR0bV9idWZmZXJfb2JqZWN0ICpibykNCj4gPiBFWFBPUlRfU1lNQk9MKHR0
bV9ib191bnBpbik7DQo+ID4NCj4gPiAgLyoNCj4gPiAtICogQWRkIHRoZSBwaXBlbGluZWQgZXZp
Y3Rpb24gZmVuY2VzdG8gdGhlIEJPIGFzIGtlcm5lbCBkZXBlbmRlbmN5DQo+ID4gYW5kIHJlc2Vy
dmUgbmV3DQo+ID4gLSAqIGZlbmNlIHNsb3RzLg0KPiA+ICsgKiBBZGQgcGVuZGluZyBldmljdGlv
biBmZW5jZXMgdG8gdGhlIEJPIGFzIGtlcm5lbCBkZXBlbmRlbmNpZXMgYW5kDQo+ID4gKyByZXNl
cnZlDQo+ID4gKyAqIG5ldyBmZW5jZSBzbG90cy4NCj4gPiAgICovDQo+ID4gIHN0YXRpYyBpbnQg
dHRtX2JvX2FkZF9waXBlbGluZWRfZXZpY3Rpb25fZmVuY2VzKHN0cnVjdCB0dG1fYnVmZmVyX29i
amVjdCAqYm8sDQo+ID4gICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICBzdHJ1Y3QgdHRtX3Jlc291cmNlX21hbmFnZXIgKm1hbiwNCj4gPiAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgIGJvb2wgbm9fd2FpdF9ncHUpDQo+ID4gIHsNCj4g
PiArICAgc3RydWN0IGRtYV9mZW5jZSAqZmVuY2VzW1RUTV9OVU1fTU9WRV9GRU5DRVNdOw0KPiA+
ICAgICBzdHJ1Y3QgZG1hX2ZlbmNlICpmZW5jZTsNCj4gPiAtICAgaW50IGk7DQo+ID4gKyAgIGlu
dCBpLCBjb3VudCA9IDA7DQo+ID4NCj4gPiAgICAgc3Bpbl9sb2NrKCZtYW4tPmV2aWN0aW9uX2xv
Y2spOw0KPiA+ICAgICBmb3IgKGkgPSAwOyBpIDwgVFRNX05VTV9NT1ZFX0ZFTkNFUzsgaSsrKSB7
DQo+ID4gICAgICAgICAgICAgZmVuY2UgPSBtYW4tPmV2aWN0aW9uX2ZlbmNlc1tpXTsNCj4gPiAt
ICAgICAgICAgICBpZiAoIWZlbmNlKQ0KPiA+ICsgICAgICAgICAgIGlmICghZmVuY2UgfHwgZG1h
X2ZlbmNlX2lzX3NpZ25hbGVkKGZlbmNlKSkNCj4NCj4gSSB0aGluayB0aGF0IHNob3VsZCBiZSBk
cm9wcGVkLCBza2lwcGluZyBhZGRpbmcgc2lnbmFsZWQgZmVuY2VzIGRvZXNuJ3QgbWFrZSB0aGlu
Z3MNCj4gbXVjaCBmYXN0ZXIgYnV0IGNhbiBoaWRlIGJ1Z3MuDQoNCk1ha2Ugc2Vuc2UsIGl0IHdh
cyBkcm9wcGVkIGluIHRoZSB2MiBwYXRjaC4NCg0KPg0KPiBBcGFydCBmcm9tIHRoYXQgbG9va3Mg
bGlrZSBhIHZhbGlkIGltcHJvdmVtZW50IHRvIG1lLCBidXQgZGlkIHRoYXQgcmVhbGx5IHNob3cg
dXAgaW4NCj4gc29tZSBiZW5jaG1hcms/IFRoYXQgc291bmRzIHF1aXRlIHVubGlrZWx5IGZvciBy
ZWFsIHdvcmxkIHVzZSBjYXNlcy4NCg0KIE5vLCBpdCBkaWQgbm90IHNob3cgdXAgaW4gYSBiZW5j
aG1hcmsuDQoNClRoYW5rcywNClBlcnJ5DQoNCj4NCj4gUmVnYXJkcywNCj4gQ2hyaXN0aWFuLg0K
Pg0KPiA+ICAgICAgICAgICAgICAgICAgICAgY29udGludWU7DQo+ID4NCj4gPiAgICAgICAgICAg
ICBpZiAobm9fd2FpdF9ncHUpIHsNCj4gPiAtICAgICAgICAgICAgICAgICAgIGlmICghZG1hX2Zl
bmNlX2lzX3NpZ25hbGVkKGZlbmNlKSkgew0KPiA+IC0gICAgICAgICAgICAgICAgICAgICAgICAg
ICBzcGluX3VubG9jaygmbWFuLT5ldmljdGlvbl9sb2NrKTsNCj4gPiAtICAgICAgICAgICAgICAg
ICAgICAgICAgICAgcmV0dXJuIC1FQlVTWTsNCj4gPiAtICAgICAgICAgICAgICAgICAgIH0NCj4g
PiAtICAgICAgICAgICB9IGVsc2Ugew0KPiA+IC0gICAgICAgICAgICAgICAgICAgZG1hX3Jlc3Zf
YWRkX2ZlbmNlKGJvLT5iYXNlLnJlc3YsIGZlbmNlLA0KPiBETUFfUkVTVl9VU0FHRV9LRVJORUwp
Ow0KPiA+ICsgICAgICAgICAgICAgICAgICAgc3Bpbl91bmxvY2soJm1hbi0+ZXZpY3Rpb25fbG9j
ayk7DQo+ID4gKyAgICAgICAgICAgICAgICAgICByZXR1cm4gLUVCVVNZOw0KPiA+ICAgICAgICAg
ICAgIH0NCj4gPiArDQo+ID4gKyAgICAgICAgICAgLyogVGhlIG1hbmFnZXIgbWF5IHJlcGxhY2Ug
dGhpcyBmZW5jZSBvbmNlIHdlIGRyb3AgdGhlIGxvY2suICovDQo+ID4gKyAgICAgICAgICAgZmVu
Y2VzW2NvdW50KytdID0gZG1hX2ZlbmNlX2dldChmZW5jZSk7DQo+ID4gICAgIH0NCj4gPiAgICAg
c3Bpbl91bmxvY2soJm1hbi0+ZXZpY3Rpb25fbG9jayk7DQo+ID4NCj4gPiArICAgZm9yIChpID0g
MDsgaSA8IGNvdW50OyBpKyspIHsNCj4gPiArICAgICAgICAgICBkbWFfcmVzdl9hZGRfZmVuY2Uo
Ym8tPmJhc2UucmVzdiwgZmVuY2VzW2ldLA0KPiBETUFfUkVTVl9VU0FHRV9LRVJORUwpOw0KPiA+
ICsgICAgICAgICAgIGRtYV9mZW5jZV9wdXQoZmVuY2VzW2ldKTsNCj4gPiArICAgfQ0KPiA+ICsN
Cj4gPiAgICAgLyogVE9ETzogdGhpcyBjYWxsIHNob3VsZCBiZSByZW1vdmVkLiAqLw0KPiA+ICAg
ICByZXR1cm4gZG1hX3Jlc3ZfcmVzZXJ2ZV9mZW5jZXMoYm8tPmJhc2UucmVzdiwgMSk7ICB9DQoN
Cg==
