Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64BFC606A320
	for <amd-gfx@archiver.kernel.org>; Thu, 17 Dec 2026 06:02:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=f3drxZ1F
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F128A10E7ED;
	Thu, 17 Dec 2026 06:02:47 +0000 (UTC)
Received: from MW6PR02CU001.outbound.protection.outlook.com
 (mail-westus2azon11012017.outbound.protection.outlook.com [52.101.48.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 897E210E7ED
 for <amd-gfx@lists.freedesktop.org>; Thu, 17 Dec 2026 06:02:41 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=WQqZJJyVnlpnDqnXCflGNYPfysVdi7kOEXYEeTPvWiiE1tVvtvfFVOiCkj8F4bArFPsQ8wzi+5VPxAK6CEBATkBFk3qnFOyvRT3wrQ8wsAAqJqeOy5ISBbFTnnw5vUaSzRU5TSfT6TofZ93IXqoRN7Vh02m5YmH0XZbJAivjgRBjMW4oalxgwJTkCF3kbuaFbxA5tHYTO12WQ8leU2+idR2+iMf5MK05SKuamZYqLCeAMzbAxmntsxe9Hl0Mjl6iDrwcwWBvWS/Zxw/Qb5Ea4AhX8fZUKURi5d0kz3pClB2R75lOMZ7r2dKDLDOYUAUFFgGFOwX36Q27qig5y+fuUQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=CDdonR15i1XPl4X00ZpbpNVGYdXLEshm9lyGeGCIdYo=;
 b=r3rDTbtNJROjHctl3AQH8MlMfGc5IL8JjU/IKUFGEJw4QBCQFNwewhyL5IxAYQDun83+oeWQcze0E1M+5FRT5nyZV3q3K+GQDXTN6h7nP/CpX5o7qsDqVyzspz85V3AK8aF2ebraHBTeOQQc0HbEdTUUoKXNpJ04R8OrpK+/74UPVplfFciAf6dWEd9ArxqIi2yYACzghQy6RzJQ+szqLpxa0+Y1TPINUe45uAoxum/w20FhnLPTNFqap51lsl1rcnka4bb+jO/t7LoIjcTrfI28ph9eVkfRTGIESzU20gpu2mSZP3we935fVimArJKDilU0z2pYeVsLn3e3A7K/dQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=CDdonR15i1XPl4X00ZpbpNVGYdXLEshm9lyGeGCIdYo=;
 b=f3drxZ1FVF/YeRt5yFTbhszNIofAtnXA0VlxxNjCFavBD2g7CPr3DAjeH6lvDpEdJm1kEfymsGmGRlHV1vpN1vHBk2BO0CwZI4gSObb1/5Av93+vB0Tw/fLVJG/nRNKF1/SgFnr38GDxXBgTy/tARLSYUnVUhBNzY1tKd73eKN4=
Received: from DM4PR12MB5152.namprd12.prod.outlook.com (2603:10b6:5:393::16)
 by BL1PR12MB5730.namprd12.prod.outlook.com (2603:10b6:208:385::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Thu, 17 Dec
 2026 06:02:39 +0000
Received: from DM4PR12MB5152.namprd12.prod.outlook.com
 ([fe80::8874:ea43:ba4a:e73d]) by DM4PR12MB5152.namprd12.prod.outlook.com
 ([fe80::8874:ea43:ba4a:e73d%3]) with mapi id 15.21.0688.018; Thu, 17 Dec 2026
 06:02:38 +0000
From: "Zhang, Jesse(Jie)" <Jesse.Zhang@amd.com>
To: "Koenig, Christian" <Christian.Koenig@amd.com>,
 =?utf-8?B?VGltdXIgS3Jpc3TDs2Y=?= <timur.kristof@gmail.com>,
 "amd-gfx@lists.freedesktop.org" <amd-gfx@lists.freedesktop.org>
CC: "Deucher, Alexander" <Alexander.Deucher@amd.com>, "Lazar, Lijo"
 <Lijo.Lazar@amd.com>, Mario Sopena-Novales <Mario.Novales@amd.com>
Subject: RE: [PATCH v6 07/14] drm/amdgpu/userq: add a helper to signal the
 fences of a queue up to a point
Thread-Topic: [PATCH v6 07/14] drm/amdgpu/userq: add a helper to signal the
 fences of a queue up to a point
Thread-Index: AQHdjTWEjViYlY/1rUiHRQ3w6fHxQLdfldCAgAAa3gCAAA/wgIAA/R8Q
Date: Thu, 17 Dec 2026 06:02:37 +0000
Message-ID: <DM4PR12MB51528424A453B8E2C9918744E35D2@DM4PR12MB5152.namprd12.prod.outlook.com>
References: <20261216081405.1981029-1-Jesse.Zhang@amd.com>
 <20261216081405.1981029-7-Jesse.Zhang@amd.com>
 <b3b322fc-e753-412a-b576-99894e3412fb@amd.com>
 <9b10d9b42c14218f340c15f83b3989473ff69313.camel@gmail.com>
 <c79199a1-f1a8-4dab-872a-42cd160c1b1f@amd.com>
In-Reply-To: <c79199a1-f1a8-4dab-872a-42cd160c1b1f@amd.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Enabled=True;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_SiteId=3dd8961f-e488-4e60-8e11-a82d994e183d;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_SetDate=2026-12-17T06:01:37.0000000Z;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Name=AMD General
 v26; MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_ContentBits=3;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Method=Standard
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DM4PR12MB5152:EE_|BL1PR12MB5730:EE_
x-ms-office365-filtering-correlation-id: d098a480-7f73-472d-e83e-08df5c035a6d
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|376014|366016|18002099003|22082099003|38070700021|10067099003|261102123227099003|261028144727099003|261022105027099003|261026121527099003|261021121427099003|261026140227099003|4143699003|11063799006|56012099006|261009223027099003;
x-microsoft-antispam-message-info: ErVPYQci3j12Yja4SV7lzVG916C2oS4GIMAz0jyZW6XsPXmTH2voynH7AdYOaZpw0Mb7GgTEBdPqqPACXXRiz/l5V+S67ZNn/aCXvMM4PCZr3LjHESUL7SxStv53OAiq1bpyB47h8s9y44zCmeLGxjW/E5Svu+S0PgIyGXQfrJdjV2ag1H8F+bAIL6/sFF6Sf3CKhenCwBdhELGzut2w066KSM+Hp6Ulq/CO1cHrp+d6RI8yVO6OrnPS8k6q287Fr1YIjqUjphSld4GKFWXEinr8AD186R/LLzxhq3AQ2HeMqlRJesySX/bqG+ygj2BEpbr/7a2ljxtq4kUQYUZqzqfPButHQj2tMFQZXa4j1Dk8HIO4cj/GEdfqs+lweW4fUiDJdpXWXlrg/YjiNqjr8HUxyCdgTPOT3cYh/wvZdyJVDDz66boZP7guA5t9+YVky+J22l1L0nRh6NByVgWMfTChw3r74G8TymOVNXMS5xSFnrjFIQqi4APf62NEGidxiCNeq8b2UPIkJrwAEcHSZCB5DIsOV5hqxHRovzPBZGzc+A0HTnJvjk9YU7L5FEhfOQbcY9c5yyOw5JmIWrmAm1loNcPjG7JKTmw3PM2peq9ylXJWggNg3c4XfTSUPQTpQim0eGOndDCn5CO99DMf2m01tvKtDmevRwUGwY/Z9ac=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM4PR12MB5152.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(376014)(366016)(18002099003)(22082099003)(38070700021)(10067099003)(261102123227099003)(261028144727099003)(261022105027099003)(261026121527099003)(261021121427099003)(261026140227099003)(4143699003)(11063799006)(56012099006)(261009223027099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?QjJ3b3VxMk53ZVVQTWZUdmRpUk9xS2tsckVaNWlKRGJSaWM3OTdxaDdmWkFL?=
 =?utf-8?B?MHRSdVljMGdiNXpnWVRnQ1VxeDdaNnFLZFkxM1c2YWZNdEUrN2VRd1VDamc0?=
 =?utf-8?B?ZDJXdjdmUVhMTGJ3RnFXMEZXS04xcTE0Rk9uMjZtREh2YS9OL01VVC9FOUVn?=
 =?utf-8?B?bHpHcHpDaDlJSUkzQ3BJVU5TZlYwZUhLOUhTUGxvZGEwU3JsQzUyS1lXYTk1?=
 =?utf-8?B?NlowVG1KZmxDSnkvdEpQeHRVWERDT1EyNDVmRzd0cXMvSHNiTUI2dXlvMzZm?=
 =?utf-8?B?SFhIcm5KYjZrbHd2Ymx6aTJ5YTFjaWYzWmZKclV1NTZlVDhLOHNXdFhmeTVZ?=
 =?utf-8?B?TFlXaFFxSk9KNmtTWDIzWExKZ0F6UXdnUENSeUVaZGorcFpVZGdhV2FnZ3Bi?=
 =?utf-8?B?YlRhVFJRWmlIdDdIOXdYeUJxU2x1MGtnc3NVMWcya0ErRDQzMUJNenZlVnJn?=
 =?utf-8?B?bldYeFZoMVAyRVR4OXp6emJSRmxobW1OR2wvZXNzWlRkNG1rZ0pVZzhHNVVx?=
 =?utf-8?B?ODNtYW9LZFlaWnN0VFVjdjI5Rk0vbE4rSy9ROU1pelZFQ1NiUHZjcjd5MXlS?=
 =?utf-8?B?V3VBS3RidDlrZEloQ1pWa095U1lUTlZ4aUdVelZzeDhMRDcrbzNPZFRPazZZ?=
 =?utf-8?B?YncyUXRhSjEyVlAzcnZwUk5VYnlSSkk4bXZ2cFAxcDUvY0hsek50eStvZ0RM?=
 =?utf-8?B?L1A0SkZGM2w1ZmNTZ0VINnVvU2g5aVR2Y01ESGE4V2VnR2h5UnFhUVBlK3hR?=
 =?utf-8?B?VkJqdmM3WFJKKzViRmlZb2VYN0FOd1ozekhRU3htdFQ4aGZrU1J4b0NrT21V?=
 =?utf-8?B?VURhL3VxZmw0blBkTVlHVVBhQmJ0RlZmUFZkYnNRa3Ewbk1qMnRWWHoxMnR6?=
 =?utf-8?B?YlptbTZyTUtNdWYxZDdERWk5V1REZTIrQkJ5RE9uSWZuZVhDRGVZVTlvWWRZ?=
 =?utf-8?B?U2NjZC9oMDhEcC9GREhUUFMyVktrV2x0M3lMV2NZK3FXeE5SUnVmQVVuQS9w?=
 =?utf-8?B?YU5kZzNFNEtrVXV6RVlWaWpkY1pEZFRiQm94bVBIeitIWUdpNlRpZDRIN2Iv?=
 =?utf-8?B?eEJHQjBJcXZDNkFIemN2UWpaM0JoQVQ1U29aKzgzaWU5YWtnTFRSZUkrdnFC?=
 =?utf-8?B?N2h6RVcrVkh3ODNZaXBNTXEwOU5rN2E5RmxSMUdHRGJVZWtBbDlxRWRpYW91?=
 =?utf-8?B?N3dUcUtReUN1RUtWS1B5Q1QwNVAvVEk1dGN5VEFhTnNUS2d1azFhNW95Zy9H?=
 =?utf-8?B?RC9mYXlYM05UZGIvbGhJOG1kL2Rxb2RZT2pnb1NudUFzcVJ6UnNpZWcvUEhw?=
 =?utf-8?B?c1Q4dHRFeDNiRUFGYkVJb2pFRnRzYU40clcwM3lKQWFoeFdZb2dsRmc4Y1hB?=
 =?utf-8?B?Vk9FSzN0SmRrZXlVWmw1OWV3WTNudjRqWXNFb1JnS3hyT3RNaVN2NDRSOERX?=
 =?utf-8?B?cE83S0FEVGVzNE5GaTlDaCtFeWdwZllVNXpsbmVJVGMvai9YeU5WWkhGeW4z?=
 =?utf-8?B?TUV5MitwcEZ3V0Z5V0RMMjlDNU5LV1c3TWZTR3I0VHRPODRGWis4YWIzdTl0?=
 =?utf-8?B?bHlJVFZtK3JXeThGTFpmamU5aVhKYnh4aS9KWUx0VWpTckY5YkRMZ2tmNHZI?=
 =?utf-8?B?ZXJFa3lOMStDWEpzcS9yVzJGRDEvNFdJbnNzNG9OcnpBdmJRNzZwOExyZnJm?=
 =?utf-8?B?cjFJVWRIdnZSNTJyYXdFcnRFaC83RlZoeC9RZlladCtWZ0E5aDZKdjdvcWhz?=
 =?utf-8?B?UDM5cExzV1d5RmZXRTcyQWVRWExXcURzS1R0OUZCdTgyWXhIdWx5U2oxeGp6?=
 =?utf-8?B?L1ErM3BTUHlYSjhzV1lvUFljRmZLUmkrS2dyL2IvaGlpYlBENEY2aW10NHNX?=
 =?utf-8?B?L1pYbnViQytvOVlNY25Md0JtSktGMHhXSlg3dG5WNzltSnRQc1NEbE5Kc1g1?=
 =?utf-8?B?RlpITEtnTzBxZkw0a2ZMd0hnNFJaaGNnSDFuOWxpeDNrK3RlZ3BMVUJMVWxO?=
 =?utf-8?B?YnNSdTRod09IY0RidFJWS1A2cEc3UjZkaG1NOTF5VHUvSytLOUlVdWZLZUNl?=
 =?utf-8?B?d0hRdlJGM2pML215akJmWDlFdENnOS9GSHpnbzZNRWVRdjNmT09WQkM4dktm?=
 =?utf-8?B?V1BxU1ZqMjlabVV4Q0IrLy9rMDkzaWhoME5NRHRka1ZwVjhSVXZTTTAwNnVC?=
 =?utf-8?B?WHdxeFhmaGQ1Y0srVDhVSWtFTUpXQ1dUWWQycHE3WHJkT2NzWUVQNzdIRDNa?=
 =?utf-8?B?YTVCZ2o0T3psYmtRRW0rOUpVdlFNS0Vwa3Z0WHZTTmdUdm9LVG9JTkU5WlhH?=
 =?utf-8?Q?WZMP5/hvNjL8k5JwWv?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DM4PR12MB5152.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d098a480-7f73-472d-e83e-08df5c035a6d
X-MS-Exchange-CrossTenant-originalarrivaltime: 17 Dec 2026 06:02:38.1158 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: IhMMNuJLISlXOAmzYslnmTi4BptzkbTa8/7QvhUbAsMexD6H358yOd4D4h1s5sUgYf/IFS5s4ERebD0TNsOFnA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL1PR12MB5730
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

QU1EIEdlbmVyYWwNCg0KPiAtLS0tLU9yaWdpbmFsIE1lc3NhZ2UtLS0tLQ0KPiBGcm9tOiBLb2Vu
aWcsIENocmlzdGlhbiA8Q2hyaXN0aWFuLktvZW5pZ0BhbWQuY29tPg0KPiBTZW50OiBXZWRuZXNk
YXksIERlY2VtYmVyIDE2LCAyMDI2IDEwOjU2IFBNDQo+IFRvOiBUaW11ciBLcmlzdMOzZiA8dGlt
dXIua3Jpc3RvZkBnbWFpbC5jb20+OyBaaGFuZywgSmVzc2UoSmllKQ0KPiA8SmVzc2UuWmhhbmdA
YW1kLmNvbT47IGFtZC1nZnhAbGlzdHMuZnJlZWRlc2t0b3Aub3JnDQo+IENjOiBEZXVjaGVyLCBB
bGV4YW5kZXIgPEFsZXhhbmRlci5EZXVjaGVyQGFtZC5jb20+OyBMYXphciwgTGlqbw0KPiA8TGlq
by5MYXphckBhbWQuY29tPjsgTWFyaW8gU29wZW5hLU5vdmFsZXMgPE1hcmlvLk5vdmFsZXNAYW1k
LmNvbT4NCj4gU3ViamVjdDogUmU6IFtQQVRDSCB2NiAwNy8xNF0gZHJtL2FtZGdwdS91c2VycTog
YWRkIGEgaGVscGVyIHRvIHNpZ25hbCB0aGUNCj4gZmVuY2VzIG9mIGEgcXVldWUgdXAgdG8gYSBw
b2ludA0KPg0KPiBPbiAxMi8xNi8yNiAxNDo1OCwgVGltdXIgS3Jpc3TDs2Ygd3JvdGU6DQo+ID4g
T24gV2VkLCAyMDI2LTEyLTE2IGF0IDEzOjIyICswMTAwLCBDaHJpc3RpYW4gS8O2bmlnIHdyb3Rl
Og0KPiA+PiBPbiAxMi8xNi8yNiAwOToxMywgSmVzc2UgWmhhbmcgd3JvdGU6DQo+ID4+PiBUaGUg
ZmVuY2UgdmFsdWUgb2YgYSB1c2VyIHF1ZXVlIGlzIHRoZSB3cml0ZSBwb2ludGVyIG9mIHRoZSBx
dWV1ZQ0KPiA+Pj4gd2hlbiB0aGUgd29yayB3YXMgc3VibWl0dGVkLg0KPiA+Pj4gYW1kZ3B1X3Vz
ZXJxX2ZlbmNlX2RyaXZlcl9mb3JjZV9jb21wbGV0aW9uKCkNCj4gPj4+IHNpZ25hbHMgYWxsIHRo
ZSBmZW5jZXMgb2YgYSBxdWV1ZSwgYXMgYWZ0ZXIgYSByZXNldCB0aGF0IGRyb3BwZWQgYWxsDQo+
ID4+PiBpdHMgd29yay4NCj4gPj4+DQo+ID4+PiBBZGQgYW1kZ3B1X3VzZXJxX2ZlbmNlX2RyaXZl
cl9mb3JjZV9jb21wbGV0aW9uX3dpdGhfc2Vxbm8oKSwgd2hpY2gNCj4gPj4+IG9ubHkgc2lnbmFs
cyB0aGUgZmVuY2VzIG9mIHRoZSB3b3JrIHVwIHRvIGEgd3JpdGUgcG9pbnRlciwgd2l0aCBhbg0K
PiA+Pj4gZXJyb3IsIGZvciBhIHJlc2V0IHRoYXQgZHJvcHMgb25seSBwYXJ0IG9mIHRoZSB3b3Jr
IG9mIGEgcXVldWU6IHRoZQ0KPiA+Pj4gd29yayBzdWJtaXR0ZWQgYWZ0ZXIgdGhhdCB3cml0ZSBw
b2ludGVyIHN0aWxsIHJ1bnMuDQo+ID4+DQo+ID4+IE5vIHdvcmsgb24gYW4gdXNlcnF1ZXVlIHNo
b3VsZCBldmVyIHJ1biBhZnRlciBhIHJlc2V0IGhhcyBjYW5jZWxlZA0KPiA+PiBwcmV2aW91cyB3
b3JrLg0KPiA+Pg0KPiA+PiBJZiB1c2Vyc3BhY2Ugd2FudHMgdG8ga2VlcCB1c2luZyBhbiB1c2Vy
cXVldWUgaXQgbmVlZHMgdG8gY3JlYXRlIGENCj4gPj4gbmV3IG9uZS4NCj4gPg0KPiA+IFRoYXQg
c2hvdWxkIGJlIG1lbnRpb25lZCBpbiB0aGUgZG9jdW1lbnRhdGlvbiBoZXJlOg0KPiA+IGh0dHBz
Oi8vZG9jcy5rZXJuZWwub3JnL2dwdS9hbWRncHUvdXNlcnEuaHRtbA0KPg0KPiBZZWFoIHRoYXQg
aXMgYSByZWFsbHkgZ29vZCBwb2ludCwgd2UgbmVlZCB0byBiZXR0ZXIgZG9jdW1lbnQgdUFQSSBy
ZXNldA0KPiBiZWhhdmlvciBpbiBnZW5lcmFsIEkgdGhpbmsuDQo+DQo+IFdlIGhhdmUgaGFkIHRo
ZSBzYW1lIGFwcHJvYWNoIGZvciBrZXJuZWwgcXVldWUgY29udGV4dHMgYXMgd2VsbCwgc28gSSB3
b3VsZA0KPiBzYXkgd2UganVzdCBrZWVwIHRoZSB1QVBJIGNvbnNpc3RlbnQgdW5sZXNzIHNvbWVi
b2R5IGNvbWVzIHVwIHdpdGggYSB0b3RhbA0KPiBraWxsZXIgYXJndW1lbnQgd2h5IGl0IG5lZWRz
IHRvIGJlIGRpZmZlcmVudC4NClRoYW5rcywgQ2hyaXN0aWFuIGFuZCBUaW11ci4gSW4gdjcsIEni
gJlsbCBkcm9wIHRoaXMgcGF0Y2gsIG1hcmsgYW55IHVzZXIgcXVldWUgd2hvc2Ugd29yayBpcyBj
YW5jZWxlZCBieSB0aGUgR0ZYIGVuZ2luZSByZXNldCBhcyBodW5nLA0KIGFuZCBkb2N1bWVudCB0
aGF0IHVzZXJzcGFjZSBtdXN0IGNyZWF0ZSBhIG5ldyBxdWV1ZSB0byBjb250aW51ZS4NCg0KSmVz
c2UNCj4NCj4gUmVnYXJkcywNCj4gQ2hyaXN0aWFuLg0KPg0KPiA+DQo+ID4+DQo+ID4+IFNvIGNs
ZWFyIE5BSyB0byB0aGF0IHBhdGNoIGhlcmUuDQo+ID4+DQo+ID4+IFJlZ2FyZHMsDQo+ID4+IENo
cmlzdGlhbi4NCj4gPj4NCj4gPj4+DQo+ID4+PiBSZXZpZXdlZC1ieTogVGltdXIgS3Jpc3TDs2Yg
PHRpbXVyLmtyaXN0b2ZAZ21haWwuY29tPg0KPiA+Pj4gU2lnbmVkLW9mZi1ieTogSmVzc2UgWmhh
bmcgPEplc3NlLlpoYW5nQGFtZC5jb20+DQo+ID4+PiAtLS0NCj4gPj4+ICAuLi4vZ3B1L2RybS9h
bWQvYW1kZ3B1L2FtZGdwdV91c2VycV9mZW5jZS5jICAgfCAzMQ0KPiA+Pj4gKysrKysrKysrKysr
KysrKysrKw0KPiA+Pj4gIC4uLi9ncHUvZHJtL2FtZC9hbWRncHUvYW1kZ3B1X3VzZXJxX2ZlbmNl
LmggICB8ICAyICsrDQo+ID4+PiAgMiBmaWxlcyBjaGFuZ2VkLCAzMyBpbnNlcnRpb25zKCspDQo+
ID4+Pg0KPiA+Pj4gZGlmZiAtLWdpdCBhL2RyaXZlcnMvZ3B1L2RybS9hbWQvYW1kZ3B1L2FtZGdw
dV91c2VycV9mZW5jZS5jDQo+ID4+PiBiL2RyaXZlcnMvZ3B1L2RybS9hbWQvYW1kZ3B1L2FtZGdw
dV91c2VycV9mZW5jZS5jDQo+ID4+PiBpbmRleCBkZDk3NmE1MGUwNTMuLmQyMGRjZTMyMTY4YiAx
MDA2NDQNCj4gPj4+IC0tLSBhL2RyaXZlcnMvZ3B1L2RybS9hbWQvYW1kZ3B1L2FtZGdwdV91c2Vy
cV9mZW5jZS5jDQo+ID4+PiArKysgYi9kcml2ZXJzL2dwdS9kcm0vYW1kL2FtZGdwdS9hbWRncHVf
dXNlcnFfZmVuY2UuYw0KPiA+Pj4gQEAgLTQ2MCw2ICs0NjAsMzcgQEANCj4gPj4+IGFtZGdwdV91
c2VycV9mZW5jZV9kcml2ZXJfZm9yY2VfY29tcGxldGlvbihzdHJ1Y3QNCj4gPj4+IGFtZGdwdV91
c2VybW9kZV9xdWV1ZSAqdXNlcnEpDQo+ID4+PiAgIH0NCj4gPj4+ICB9DQo+ID4+Pg0KPiA+Pj4g
Ky8qDQo+ID4+PiArICogU2lnbmFsIHRoZSBmZW5jZXMgb2YgQHVzZXJxIHdpdGggYSBzZXFubyB1
cCB0byBAc2Vxbm8gd2l0aCAtDQo+ID4+PiBFQ0FOQ0VMRUQsIGVnLg0KPiA+Pj4gKyAqIHdoZW4g
YSByZXNldCBkcm9wcGVkIHRoZSB3b3JrIHRoYXQgd291bGQgaGF2ZSBzaWduYWxlZCB0aGVtLg0K
PiA+Pj4gKyAqLw0KPiA+Pj4gK3ZvaWQNCj4gPj4+ICthbWRncHVfdXNlcnFfZmVuY2VfZHJpdmVy
X2ZvcmNlX2NvbXBsZXRpb25fd2l0aF9zZXFubyhzdHJ1Y3QNCj4gPj4+IGFtZGdwdV91c2VybW9k
ZV9xdWV1ZSAqdXNlcnEsDQo+ID4+PiArICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICB1NjQgc2Vxbm8pDQo+ID4+PiArew0KPiA+Pj4gKyBzdHJ1Y3QgYW1kZ3B1
X3VzZXJxX2ZlbmNlX2RyaXZlciAqZmVuY2VfZHJ2ID0gdXNlcnEtDQo+ID4+Pj4gZmVuY2VfZHJ2
Ow0KPiA+Pj4gKyBzdHJ1Y3QgYW1kZ3B1X3VzZXJxX2ZlbmNlICpmZW5jZTsNCj4gPj4+ICsgdW5z
aWduZWQgbG9uZyBmbGFnczsNCj4gPj4+ICsNCj4gPj4+ICsgaWYgKCFmZW5jZV9kcnYpDQo+ID4+
PiArICAgICAgICAgcmV0dXJuOw0KPiA+Pj4gKw0KPiA+Pj4gKyBzcGluX2xvY2tfaXJxc2F2ZSgm
ZmVuY2VfZHJ2LT5mZW5jZV9saXN0X2xvY2ssIGZsYWdzKTsNCj4gPj4+ICsgbGlzdF9mb3JfZWFj
aF9lbnRyeShmZW5jZSwgJmZlbmNlX2Rydi0+ZmVuY2VzLCBsaW5rKSB7DQo+ID4+PiArICAgICAg
ICAgaWYgKGZlbmNlLT5iYXNlLnNlcW5vID4gc2Vxbm8pDQo+ID4+PiArICAgICAgICAgICAgICAg
ICBicmVhazsNCj4gPj4+ICsgICAgICAgICBzcGluX2xvY2soZG1hX2ZlbmNlX3NwaW5sb2NrKCZm
ZW5jZS0+YmFzZSkpOw0KPiA+Pj4gKyAgICAgICAgIGlmICghZG1hX2ZlbmNlX2lzX3NpZ25hbGVk
X2xvY2tlZCgmZmVuY2UtPmJhc2UpKQ0KPiA+Pj4gKyAgICAgICAgICAgICAgICAgZG1hX2ZlbmNl
X3NldF9lcnJvcigmZmVuY2UtPmJhc2UsIC0NCj4gPj4+IEVDQU5DRUxFRCk7DQo+ID4+PiArICAg
ICAgICAgc3Bpbl91bmxvY2soZG1hX2ZlbmNlX3NwaW5sb2NrKCZmZW5jZS0+YmFzZSkpOw0KPiA+
Pj4gKyB9DQo+ID4+PiArIGlmIChhbWRncHVfdXNlcnFfZmVuY2VfcmVhZChmZW5jZV9kcnYpIDwg
c2Vxbm8pDQo+ID4+PiArICAgICAgICAgYW1kZ3B1X3VzZXJxX2ZlbmNlX3dyaXRlKGZlbmNlX2Ry
diwgc2Vxbm8pOw0KPiA+Pj4gKyBzcGluX3VubG9ja19pcnFyZXN0b3JlKCZmZW5jZV9kcnYtPmZl
bmNlX2xpc3RfbG9jaywNCj4gPj4+IGZsYWdzKTsNCj4gPj4+ICsNCj4gPj4+ICsgYW1kZ3B1X3Vz
ZXJxX2ZlbmNlX2RyaXZlcl9wcm9jZXNzKGZlbmNlX2Rydik7DQo+ID4+PiArfQ0KPiA+Pj4gKw0K
PiA+Pj4gIGludCBhbWRncHVfdXNlcnFfc2lnbmFsX2lvY3RsKHN0cnVjdCBkcm1fZGV2aWNlICpk
ZXYsIHZvaWQgKmRhdGEsDQo+ID4+PiAgICAgICAgICAgICAgICAgICAgICAgICBzdHJ1Y3QgZHJt
X2ZpbGUgKmZpbHApDQo+ID4+PiAgew0KPiA+Pj4gZGlmZiAtLWdpdCBhL2RyaXZlcnMvZ3B1L2Ry
bS9hbWQvYW1kZ3B1L2FtZGdwdV91c2VycV9mZW5jZS5oDQo+ID4+PiBiL2RyaXZlcnMvZ3B1L2Ry
bS9hbWQvYW1kZ3B1L2FtZGdwdV91c2VycV9mZW5jZS5oDQo+ID4+PiBpbmRleCAwYmQ1MTYxNmNl
ZjEuLjA0MDdjOGMyNTc1ZiAxMDA2NDQNCj4gPj4+IC0tLSBhL2RyaXZlcnMvZ3B1L2RybS9hbWQv
YW1kZ3B1L2FtZGdwdV91c2VycV9mZW5jZS5oDQo+ID4+PiArKysgYi9kcml2ZXJzL2dwdS9kcm0v
YW1kL2FtZGdwdS9hbWRncHVfdXNlcnFfZmVuY2UuaA0KPiA+Pj4gQEAgLTY1LDYgKzY1LDggQEAg
aW50IGFtZGdwdV91c2VycV9mZW5jZV9kcml2ZXJfYWxsb2Moc3RydWN0DQo+ID4+PiBhbWRncHVf
ZGV2aWNlICphZGV2LA0KPiA+Pj4gIHZvaWQgYW1kZ3B1X3VzZXJxX2ZlbmNlX2RyaXZlcl9mcmVl
KHN0cnVjdCBhbWRncHVfdXNlcm1vZGVfcXVldWUNCj4gPj4+ICp1c2VycSk7DQo+ID4+PiAgaW50
IGFtZGdwdV91c2VycV9mZW5jZV9kcml2ZXJfcHJvY2VzcyhzdHJ1Y3QNCj4gPj4+IGFtZGdwdV91
c2VycV9mZW5jZV9kcml2ZXIgKmZlbmNlX2Rydik7DQo+ID4+PiAgdm9pZCBhbWRncHVfdXNlcnFf
ZmVuY2VfZHJpdmVyX2ZvcmNlX2NvbXBsZXRpb24oc3RydWN0DQo+ID4+PiBhbWRncHVfdXNlcm1v
ZGVfcXVldWUgKnVzZXJxKTsNCj4gPj4+ICt2b2lkIGFtZGdwdV91c2VycV9mZW5jZV9kcml2ZXJf
Zm9yY2VfY29tcGxldGlvbl93aXRoX3NlcW5vKHN0cnVjdA0KPiA+Pj4gYW1kZ3B1X3VzZXJtb2Rl
X3F1ZXVlICp1c2VycSwNCj4gPj4+ICsgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgdTY0DQo+ID4+PiBzZXFubyk7DQo+ID4+PiAgdm9pZCBhbWRncHVf
dXNlcnFfZmVuY2VfZHJpdmVyX2Rlc3Ryb3koc3RydWN0IGtyZWYgKnJlZik7DQo+ID4+PiAgaW50
IGFtZGdwdV91c2VycV9zaWduYWxfaW9jdGwoc3RydWN0IGRybV9kZXZpY2UgKmRldiwgdm9pZCAq
ZGF0YSwNCj4gPj4+ICAgICAgICAgICAgICAgICAgICAgICAgIHN0cnVjdCBkcm1fZmlsZSAqZmls
cCk7DQoNCg==
