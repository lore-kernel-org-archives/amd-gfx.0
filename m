Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E478B606A322
	for <amd-gfx@archiver.kernel.org>; Wed,  2 Dec 2026 01:58:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=IQymxrFS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 80B1210E47F;
	Wed,  2 Dec 2026 01:58:30 +0000 (UTC)
Received: from BN1PR04CU002.outbound.protection.outlook.com
 (mail-eastus2azon11010007.outbound.protection.outlook.com [52.101.56.7])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A44F710E47F
 for <amd-gfx@lists.freedesktop.org>; Wed,  2 Dec 2026 01:58:24 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=veQzIy94QcM49tw/YqDw4K0aSJzfyDICAoXOXAOQ6c6ByRV9NbN7RqKPqaSbPh3WsIlloriwTyAhtsVZQGcO7CdyFFei9HDtR6WtZ4ictira7/3HKN7GAmb/XufLm9XOgF45jQWWwDC7txwk+jNBYQZ/cTx4/tvpVKaM82d9bSJCNrQE1zBXxEpf4vO5SVDJdGMWuLp6XY62fYzUfoWrNfFm2VXxw5TkQaRlpCevX2W6mjLbpJI68wSeoTXWGywxp++7FdoBSx0MOAQRbhuI6PmhO0VTcZkYe3FBXjjxrK1BrfPgfPq99LZTKDjann4KeOmpZOnyz90hKcYZIG6k9Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6yrf3gF0T4d3utTf/OobVs9NKWatBYxflqQ1VNQ2aBQ=;
 b=pDsqkG+VtwzarGhvYYefcBb+jnjH5s8pY7S6c9XI7v1xRbmOdYJs/IrBUkywjEGdOlHbPX+C7YhZBitCLXzyl3+E5TXvavcD3RaA3IlGAGlbRH+1pJ7FZzmkPEIfHNN0Fe133YjXeffH6jfkIANSL9sSrBsufvyYlzRtJfimA9PqM1y0DcDo+j0htY8/B64f37wsMiseB7d/FWYvX9A+qslOzBWs8jGk3gx7Fw1zHM12N5CyORZz46xL4plwtXXGcNfp95zMtLsQ98lnjK18pD0Efo/HnT4td97UrzuZxuzZ1wCYx3Wr//HBywBO1XZGITfEUa2KGBR6eUEbh6jhhQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6yrf3gF0T4d3utTf/OobVs9NKWatBYxflqQ1VNQ2aBQ=;
 b=IQymxrFSH0oZNyP0dQTv3ps741MN+iJtXDsLapy4SL2DBWSVKCfmNvMhd/tFE57qZmaiEZ7Eb1ZH+2dnzILxCk9ZYASSXngQG4zJ8vlYYZZk5M2IlJzvfQjF+Qu2BK0KvYdmfZhvShhJQd7o6ys3eFK6wpL7ZSsiCdzW3B5v6/U=
Received: from SA6PR12MB999202.namprd12.prod.outlook.com
 (2603:10b6:806:450::12) by DM6PR12MB4418.namprd12.prod.outlook.com
 (2603:10b6:5:28e::9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Wed, 2 Dec
 2026 01:58:19 +0000
Received: from SA6PR12MB999202.namprd12.prod.outlook.com
 ([fe80::547:be9f:5668:4a5c]) by SA6PR12MB999202.namprd12.prod.outlook.com
 ([fe80::547:be9f:5668:4a5c%6]) with mapi id 15.21.0662.007; Wed, 2 Dec 2026
 01:58:19 +0000
From: "Luo, Zhigang" <Zhigang.Luo@amd.com>
To: Val Packett <val@packett.cool>, "amd-gfx@lists.freedesktop.org"
 <amd-gfx@lists.freedesktop.org>
CC: "Deucher, Alexander" <Alexander.Deucher@amd.com>, "Koenig, Christian"
 <Christian.Koenig@amd.com>, "Zhang, Hawking" <Hawking.Zhang@amd.com>, "Lazar, 
 Lijo" <Lijo.Lazar@amd.com>
Subject: RE: [PATCH 3/7] Revert "drm/amdgpu: take the A+A VF GMC aperture from
 SRAT"
Thread-Topic: [PATCH 3/7] Revert "drm/amdgpu: take the A+A VF GMC aperture
 from SRAT"
Thread-Index: AQHdc39M6cFxVikd60KqjY7fNF9orbdHsMGAgAFpLsA=
Date: Wed, 2 Dec 2026 01:58:19 +0000
Message-ID: <SA6PR12MB9992025B16421B6A170ECBE935F14C2@SA6PR12MB999202.namprd12.prod.outlook.com>
References: <20261113145702.323968-1-Zhigang.Luo@amd.com>
 <20261113145702.323968-3-Zhigang.Luo@amd.com>
 <38780ac6-37cc-4387-913c-8b66bb1b550d@packett.cool>
In-Reply-To: <38780ac6-37cc-4387-913c-8b66bb1b550d@packett.cool>
Accept-Language: en-US, en-CA
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Enabled=True;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_SiteId=3dd8961f-e488-4e60-8e11-a82d994e183d;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_SetDate=2026-12-02T01:57:19.0000000Z;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Name=AMD General
 v26; MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_ContentBits=3;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Method=Standard
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SA6PR12MB999202:EE_|DM6PR12MB4418:EE_
x-ms-office365-filtering-correlation-id: cf31be83-09b1-49ef-276b-08df5017bcea
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|366016|376014|1800799024|23010399003|4143699003|22082099003|18002099003|3023799007|261021121427099003|11063799006|10067099003|56012099006|261026140227099003|261026121527099003|261028144727099003|261022075727099003|261009223027099003|261021123027099003|261102123227099003|261022105027099003|38070700021;
x-microsoft-antispam-message-info: +jsy8uFdqJg05UrF5gYBpl3LxHCO9Y7jYzi242Eaql9oP8E+WLMuPL6jtgzAazHlHtEsvMxAG5MCzDLxMO1vF/MhskRjMXGUBDSz2OwBa4OYSv9c5ZvHcJrpN82MHfBgNK0JJG8Cp2kgzPQV5aGFZsbRPPBav9gCu4fwlcCZ6etPVNQfnGLYhcVgb7z5dasox0yoKZ8nM2mVPCjFLsRwfChPzsb5ExjQuy1tO2y3dVAnhDG9HaAI0xQfYMF2bIA2AWK+eQ2KbA4WsiGsWgkI8Badt/Zd0kRJN4+729AfBJTNFu9JhGt+9b7yO8fpajzj2yxSWY0ibfUoKe61g+jD8ha2ou+86WaGvpEnMxMyZNXVY0Vf6ePKHUnDxdnW2Zf8n1XPVDrBH31nK4vDPOwWaLXAWADlVZ2LwSBcYHWm6HEUjxW7KjqvKewpnGM7AWdS7LIBPqZg1prAegVAdiOA1GsvFu99BWejdhwpeU11IhRG7R2C1vShHJo1cuH+bzBHXyv7OkxV153zga7qY8Gp/OFwPx9sgmRwBFXOV4yqkiOdnGZJYeHQuidyIqLzPve8dNihP/sR4MJ9G9eg5Y46pWxaNqXHOx3v2AWa06ljlta9j4lrjY5lj5zNpHyjnlPZ/tZAu1VPBVa6SqYjaDyL6Y9Bw7FLY8hHNbh8C2wpv3Nq+4rQ+DZMHZ02a1mzy0kChEl+ntNK2btJyX8y9IhGCYnDfuxd5oVznk4KkZPt3wo=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SA6PR12MB999202.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(376014)(1800799024)(23010399003)(4143699003)(22082099003)(18002099003)(3023799007)(261021121427099003)(11063799006)(10067099003)(56012099006)(261026140227099003)(261026121527099003)(261028144727099003)(261022075727099003)(261009223027099003)(261021123027099003)(261102123227099003)(261022105027099003)(38070700021);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?RnB2KzMvaHVLYTBidGl3WjF2Q2dzR2ZLbUIyRWN1czBGZUxNZ016Q1JDeCtF?=
 =?utf-8?B?TFJ2cHhSTDZwbHlBSk5ONmYvUDhtRGxsQWlSZjBsMitMQUtxNEhVTTJjNEhS?=
 =?utf-8?B?Qmd3R0F4V1FRU3QzdEhidFp2bkJTR1A2YnZLUXZkaGRZWm40WFhrQW1YRTlk?=
 =?utf-8?B?NktVbWJreDc0Q1RiVk56eFN5OFFDaFFCUVFjTWQ1YkZEbTVqbVVvRmpxR0tM?=
 =?utf-8?B?MmxqUUt5NE5ySkNVVmhTV05PdkIzVUtmRHZFUENZYWh3eEhES012MUdRVnA0?=
 =?utf-8?B?RnRQZmhPUUloSzFpcVlhYi8zL2h3Z3lZS2wyQnVRR2s5SEdOSEJGZmE5OTU4?=
 =?utf-8?B?UFRxT0FIZEJQZnhGd2hWK0ZuVFNHQVFUQlV5QTE2NlhnbHgrRy9TSzZYZm5H?=
 =?utf-8?B?dEU2d29KQWp4UVVVODA0RVNobXBvQjdSVW9PQjJsMzkwRk1OY1JrUExYZXFG?=
 =?utf-8?B?dWhrOGloZWdwSjFOQjEydys5QTZsOFRvSWkrdUo2N09HNjgyTHdDbC9MblBC?=
 =?utf-8?B?MWRCQU15bFZEdUVxNVhULy8rak8xbTdwSHlhNDRHOEVXQVFlRDRMQmJGcHNP?=
 =?utf-8?B?V2Y0RHpMckkxVXM3Z3ZMQy84QitiSHhDRzd3YXJMVnRISG52SlUyWDJQcW8x?=
 =?utf-8?B?ekNqU0FLK1hhMU4wY2liYlYrMmNrVGdlcWxiSzM2cXRMY09hcWY3UkNjMVp4?=
 =?utf-8?B?ajhub29qT3YyNXFFcWZWMm1ueWZLaTM1a2NoY2ZFS0FYcXU3amdjVW5mSTMr?=
 =?utf-8?B?MlVud2xnR1ZBMld6bnNTSjJZODM3Skc1ZVhRVnlVeVkvdWV3OE9WVWtqcU1z?=
 =?utf-8?B?d1Q0RGpwUnhwNWUxS0FhdHE2Y2NnTTd0K2h2UXdkeXo5OURHY2JaYWZhYzB5?=
 =?utf-8?B?ZDVpeklFSXZtTGlrY0I1Sm96MHVDaGJiUXI3bStTUWFOTWxSV3l2NnRmTXZp?=
 =?utf-8?B?Y0FCNTdpZlY2V1FTOXdDSnlzbExTZE1WWVAvZTlSZVh5QzlnQi91OXhSV0du?=
 =?utf-8?B?VnhST2hNcU9SNDNQVjJNUWhQVFdiUU5tOUcwN2pLMWYyb3JQeUlwM0FtVjc4?=
 =?utf-8?B?cFZWeXdCMGRhVlp2N25MQnc3akgyeUJCUjgrQmhHZEs1Z0NPUWNkdnpQcitQ?=
 =?utf-8?B?SkZCaEZBME9ka2RMLzFtVk1zRXVyZkNKMCtvVUVDeHhVVWczL1hnZmJnV3FU?=
 =?utf-8?B?b2xtTWpVbnpJd0JkVFlzRTk4dlBvZ2JTdWlwemNNNisrc2ZDd1dSMG9Kb0Fo?=
 =?utf-8?B?UmR5cy96MkxVZTE3dmx0NHJDS1phSDFSd1lwYVpmOGVwT0xTb1A2M0F6ZEtn?=
 =?utf-8?B?akc1WlY3MGcwVjJUeHVmMWpBZVJqSmRScEYzN3BYQUxacDFHSVNIZ0J5algy?=
 =?utf-8?B?VmVRVFRMbk5MUGVzUzg4RWdwL1RIdEJCa3FiS3VsZWJPVWRFMlVndE9GV1dl?=
 =?utf-8?B?THVTMytDS1FTZ3BMV1BGazd1OVhuZlVGeFdHSHdyOXhvdndicUlDdTkvS1d5?=
 =?utf-8?B?c1l1WWNKb3RxYzRqSHJia1BYSWczTXp1aS9WeE12UnNBV2dGNlJjRjh2UTJ4?=
 =?utf-8?B?elRWanhEblhzZktmWkJSMUtoaGVYd2VQMlVDWlBlb3pIR2thQjYvMFV0RFRD?=
 =?utf-8?B?MHZDOFgybGdwU1RBN3hvdjAxQVFCeEswcjZQbUdOS0Z1Z1Q5SWN6OVNWdVE3?=
 =?utf-8?B?b3JFT0RCcEdxOEErQVJabURFM0JISEdjRDdkUmpGNXZGOS82cVZ2STlXdUJ3?=
 =?utf-8?B?emdyd2VDNG5Pb0U2K3l2ZWhVZ1VTSzlOQ21LMFBlSnlrMnl6ck9BczVqRVlH?=
 =?utf-8?B?SGh2aVBqd0FlQktpR1g3RzdlaENIV1lHQ01LNXJ5cEg0cG81N3Z6OEIvalJx?=
 =?utf-8?B?ZEc2dy9jNWx4OU5xUDBHSlZyV3JSOVcxbjFKKzJXL0FIcTl1Nm1TeXEyd2M1?=
 =?utf-8?B?V1Q1RmlVWVVVaUZNcVZPTThwT0tuMGNrTTlHU01XZzBsOGJjeXY1VWNrdHE4?=
 =?utf-8?B?dTQrYVZFOGtlUjNqSnlpVXhudUlBMjJBbnJQc2dOcWZqSXZ4U0VjQ2tVRXNL?=
 =?utf-8?B?QVN4TjJBSmM4ZXlmMTRMVGJWSVhQSXpvYm92bEFoVEhzK2lqck0zbXNvaEw5?=
 =?utf-8?B?cTlVM3RaeXA4YUQ0N2prOGFENWVqaDNVVVJEQ1g2eVNBYjcyZko4NC84c3hr?=
 =?utf-8?B?djNqeldMYnppRGdETG1yUWRMTFdxcERNTWhCWjlyRXlSVCtRWU9FYmZwanlz?=
 =?utf-8?B?ZjJWc3Ntam1teU8zRUdRTmNFUFF1UDBzaUN5K1ZXNjdqUCttcEw2Tis0anox?=
 =?utf-8?Q?AqS0s1x08HzMMwbBd3?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SA6PR12MB999202.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: cf31be83-09b1-49ef-276b-08df5017bcea
X-MS-Exchange-CrossTenant-originalarrivaltime: 02 Dec 2026 01:58:19.2940 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: ePLlVn/YUcgX8CUnwd7+w6zyrEoGHdv5mHGNdEaFjZAavfB6vxXs/+dTjWWyvQZN
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM6PR12MB4418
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

QU1EIEdlbmVyYWwNCg0KSGkgVmFsLA0KDQpUaGFua3MgZm9yIHRoZSByZXBvcnQgYW5kIHRoZSBh
Y2suIEkndmUgYWRkZWQgeW91ciBBY2tlZC1ieSB0byB0aGUgcmV2ZXJ0IGNvbW1pdC4NCg0KSSBj
aGVja2VkIHRoZSByZXZlcnQgYWdhaW5zdCB0aGUgY29kZSB5b3UgZGVzY3JpYmVkLiBUaGUgUENJ
IEJBUiBhcGVydHVyZSBhc3NpZ25tZW50IGlzIGJhY2sgYWJvdmUgdGhlIENPTkZJR19YODZfNjQg
YmxvY2sgaW4gZ21jX3YxMl8wX21jX2luaXQoKSwgc28gbm9uLXg4Nl82NCBidWlsZHMgbm8gbG9u
Z2VyIGVuZCB1cCB3aXRoIGFwZXJfYmFzZSBhbmQgYXBlcl9zaXplIGF0IHplcm8uDQoNClRoYW5r
cywNClpoaWdhbmcNCg0KPiAtLS0tLU9yaWdpbmFsIE1lc3NhZ2UtLS0tLQ0KPiBGcm9tOiBWYWwg
UGFja2V0dCA8dmFsQHBhY2tldHQuY29vbD4NCj4gU2VudDogTW9uZGF5LCBOb3ZlbWJlciAzMCwg
MjAyNiAxMToyNSBQTQ0KPiBUbzogTHVvLCBaaGlnYW5nIDxaaGlnYW5nLkx1b0BhbWQuY29tPjsg
YW1kLWdmeEBsaXN0cy5mcmVlZGVza3RvcC5vcmcNCj4gQ2M6IERldWNoZXIsIEFsZXhhbmRlciA8
QWxleGFuZGVyLkRldWNoZXJAYW1kLmNvbT47IEtvZW5pZywgQ2hyaXN0aWFuDQo+IDxDaHJpc3Rp
YW4uS29lbmlnQGFtZC5jb20+OyBaaGFuZywgSGF3a2luZw0KPiA8SGF3a2luZy5aaGFuZ0BhbWQu
Y29tPjsgTGF6YXIsIExpam8gPExpam8uTGF6YXJAYW1kLmNvbT4NCj4gU3ViamVjdDogUmU6IFtQ
QVRDSCAzLzddIFJldmVydCAiZHJtL2FtZGdwdTogdGFrZSB0aGUgQStBIFZGIEdNQw0KPiBhcGVy
dHVyZSBmcm9tIFNSQVQiDQo+DQo+IFtZb3UgZG9uJ3Qgb2Z0ZW4gZ2V0IGVtYWlsIGZyb20gdmFs
QHBhY2tldHQuY29vbC4gTGVhcm4gd2h5IHRoaXMgaXMNCj4gaW1wb3J0YW50IGF0IGh0dHBzOi8v
YWthLm1zL0xlYXJuQWJvdXRTZW5kZXJJZGVudGlmaWNhdGlvbiBdDQo+DQo+IEhpLA0KPg0KPiBP
biAxMS8xMy8yNiAxMTo1NiBBTSwgWmhpZ2FuZyBMdW8gd3JvdGU6DQo+ID4gVGhpcyByZXZlcnRz
IGNvbW1pdCBlYTcxNDdkNjEzYTAuDQo+ID4NCj4gPiBUaGUgYXBlcnR1cmUgd2FzIGNvcGllZCBp
bnRvIHZyYW1fYmFzZV9vZmZzZXQgYW5kIG5vZGVfc2VnbWVudF9zaXplLg0KPiA+IFRob3NlIHZh
bHVlcyBhcmUgdGhlIHNvdXJjZXMsIGFuZCB0aGUgYXBlcnR1cmUgaXMgZmlsbGVkIGZyb20gdGhl
bS4NCj4gPiBUaGUgbGFzdCBwYXRjaCByZWFkcyB0aGUgU1JBVCBhZGRyZXNzIGFzIHRoZSBGQiBv
ZmZzZXQgYW5kIHRoZSBTUkFUDQo+ID4gbGVuZ3RoIGFzIHRoZSBzZWdtZW50IHNpemUuIG1jX2lu
aXQgYWxyZWFkeSBjb3BpZXMgdGhhdCBvZmZzZXQgaW50bw0KPiA+IGFwZXJfYmFzZSBmb3IgYSBk
ZXZpY2UgY29ubmVjdGVkIHRvIHRoZSBDUFUuDQo+ID4NCj4gPiBTaWduZWQtb2ZmLWJ5OiBaaGln
YW5nIEx1byA8emhpZ2FuZy5sdW9AYW1kLmNvbT4NCj4gPiAtLS0NCj4gPiAgIGRyaXZlcnMvZ3B1
L2RybS9hbWQvYW1kZ3B1L2dtY192MTJfMC5jICAgIHwgNTcgKysrKystLS0tLS0tLS0tLS0tLS0t
LS0NCj4gPiAgIGRyaXZlcnMvZ3B1L2RybS9hbWQvYW1kZ3B1L21taHViX3Y0XzJfMC5jIHwgIDUg
Ky0NCj4gPiAgIDIgZmlsZXMgY2hhbmdlZCwgMTMgaW5zZXJ0aW9ucygrKSwgNDkgZGVsZXRpb25z
KC0pDQo+ID4NCj4gPiBkaWZmIC0tZ2l0IGEvZHJpdmVycy9ncHUvZHJtL2FtZC9hbWRncHUvZ21j
X3YxMl8wLmMNCj4gPiBiL2RyaXZlcnMvZ3B1L2RybS9hbWQvYW1kZ3B1L2dtY192MTJfMC5jDQo+
ID4gaW5kZXggY2QyNzZhMTM4ZTEwLi43ZTBiODNiMTAxNWYgMTAwNjQ0DQo+ID4gLS0tIGEvZHJp
dmVycy9ncHUvZHJtL2FtZC9hbWRncHUvZ21jX3YxMl8wLmMNCj4gPiArKysgYi9kcml2ZXJzL2dw
dS9kcm0vYW1kL2FtZGdwdS9nbWNfdjEyXzAuYw0KPiA+IFsuLl0NCj4gPiBAQCAtNzY5LDI4ICs3
NDcsMTcgQEAgc3RhdGljIGludCBnbWNfdjEyXzBfbWNfaW5pdChzdHJ1Y3QNCj4gYW1kZ3B1X2Rl
dmljZSAqYWRldikNCj4gPiAgICAgICAgICAgICAgICAgICAgICAgcmV0dXJuIHI7DQo+ID4gICAg
ICAgfQ0KPiA+DQo+ID4gKyAgICAgYWRldi0+Z21jLmFwZXJfYmFzZSA9IHBjaV9yZXNvdXJjZV9z
dGFydChhZGV2LT5wZGV2LCAwKTsNCj4gPiArICAgICBhZGV2LT5nbWMuYXBlcl9zaXplID0gcGNp
X3Jlc291cmNlX2xlbihhZGV2LT5wZGV2LCAwKTsNCj4gPiArDQo+ID4gICAjaWZkZWYgQ09ORklH
X1g4Nl82NA0KPiA+IC0gICAgIC8qDQo+ID4gLSAgICAgICogU1BNLWJhY2tlZCBkZXZpY2VzIHJl
c29sdmUgdGhlIGFwZXJ0dXJlIGZyb20gU1JBVCBkdXJpbmcNCj4gZWFybHlfaW5pdC4NCj4gPiAt
ICAgICAgKiBGb3IgbmF0aXZlIEErQSAobm9uLVZGKSBvciBBUFUsIG92ZXJyaWRlIGFwZXJfYmFz
ZSB1c2luZyBtbWh1Yg0KPiA+IC0gICAgICAqIG9mZnNldC4gT3RoZXJ3aXNlIGRlcml2ZSB0aGUg
YXBlcnR1cmUgZnJvbSBCQVIgMC4NCj4gPiAtICAgICAgKi8NCj4gPiBbLi5dDQo+DQo+IFRoZSBv
cmlnaW5hbCBjb21taXQgYnJva2UgdGhpcyBodyBvbiBub24teDg2XzY0LCBCVFcuIE90aGVyIGFy
Y2hpdGVjdHVyZXMNCj4gd2VyZSBsZWZ0IHdpdGggMC8wIGJhc2Uvc2l6ZSBiZWNhdXNlIHRob3Nl
IGZhbGxiYWNrcyB3ZXJlIG1vdmVkIGludG8gdGhlDQo+IGlmZGVmLCBhbmQgYm9vbS4NCj4NCj4g
SSd2ZSBoaXQgdGhpcyB5ZXN0ZXJkYXkgd2hpbGUgYnJpbmdpbmcgdXAgZUdQVSBvbiBteSBBcm0g
bGFwdG9wIChhbmQgb2YNCj4gY291cnNlIEkgaGF2ZSBleGFjdGx5IGEgdjEyXzAgZ3B1KeKApg0K
Pg0KPiBUaGlzIHJldmVydCB3b3VsZCBmaXggaXQsIGJlY2F1c2UgaG9pc3RpbmcgdGhlDQo+IC4u
Lj1wY2lfcmVzb3VyY2VfKHN0YXJ0fGxlbikgbGluZXMgb3V0IG9mIHRoZSBpZmRlZiBmaXhlcyBp
dC4NCj4NCj4NCj4gQWNrZWQtYnk6IFZhbCBQYWNrZXR0IDx2YWxAcGFja2V0dC5jb29sPg0KPg0K
Pg0KPiBUaGFua3MsDQo+IH52YWwNCg0K
