Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA929606A339
	for <amd-gfx@archiver.kernel.org>; Fri, 11 Dec 2026 01:02:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=IvfO0X5y
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 70FC510E20D;
	Fri, 11 Dec 2026 01:02:08 +0000 (UTC)
Received: from CH5PR02CU005.outbound.protection.outlook.com
 (mail-northcentralusazon11012028.outbound.protection.outlook.com
 [40.107.200.28])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C775410E20D
 for <amd-gfx@lists.freedesktop.org>; Fri, 11 Dec 2026 01:02:01 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Z9uKzOsHfwb1O7qRuA+jCbs4+ooKLnpv1FzRV6Z2i8e2Q+6x3ESQdC1ucKSiGVP+xwYwrrr+9o5Pz00Df0Noqf4gq0i+ydip7wXrvnIw3z2/g8jpO/OqyEaT97S/KotOHvAt7Nr4hTHO31pmv9nztQ2l18UW4LPuZkcYu99EBy4HKJAEtKpbQVFok/U10XXdrBzO/22XbJ1V4UJhkC5ODjpJzLhtCyJs/0dnUlCd/3/lR1HbLNEYA0mNe9rw+MkmSXQ7rDgDXwaGKL8FgbiZcPpTfXE3rX/84zZWXDBh5gAD64+oFGe7vL1fe/8DkOExIcoMI9tlA8JJJI/psszRYA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=TLkrMZ/2K5iidSblDMPzCPPP2RrH6Ejt92yGtkQ53p8=;
 b=JF4dEq6Q/v2OOof8gNjazOgENnGSkuYDTTrsfXZrpAk/hSabXxKtaP20hPYqs+soqcTxB37UDMMDUxSCZEmYxlZxp8Nwm/Unh16dK0iVRek3QJrQgKKhik7JWJEj0gw3UP8mltQ406KZ+Jy6bFINVm7qqhfTmuIFompdAaj3c6Wb/djHKuKsSJ9kCxADDrNf/4Xqpb97XCPSwDWo5mPfxWpZ652uF/T67nlrjqxYa7IbVd9toygVuaz2aryf07dIRb62i1LVyHuvHt6e3km4yB0q6pazvq0DL/UXDtU5b1j8h9locqZH4kyO7D1YUDWoLgDHL37sfYM06hksxs6prw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=TLkrMZ/2K5iidSblDMPzCPPP2RrH6Ejt92yGtkQ53p8=;
 b=IvfO0X5ygjsmU7VidPTgk1MTDp50R6NuLX24kEKcYJSrWbJC+lPT+j7rJfl0zo0QT62m9nx13JIAW5PeMqFlMfBKL01HJdyvIS2rpR4xGw9GTxrLUKHoF++GrDkpYvt+u+YmVNV5L37a2u8JqdyCwyuuCCfrul4YbTSFNMGejZ0=
Received: from DM4PR12MB5152.namprd12.prod.outlook.com (2603:10b6:5:393::16)
 by BL1PR12MB5852.namprd12.prod.outlook.com (2603:10b6:208:397::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 01:01:57 +0000
Received: from DM4PR12MB5152.namprd12.prod.outlook.com
 ([fe80::8874:ea43:ba4a:e73d]) by DM4PR12MB5152.namprd12.prod.outlook.com
 ([fe80::8874:ea43:ba4a:e73d%3]) with mapi id 15.21.0688.013; Fri, 11 Dec 2026
 01:01:55 +0000
From: "Zhang, Jesse(Jie)" <Jesse.Zhang@amd.com>
To: Alex Deucher <alexdeucher@gmail.com>, "Deucher, Alexander"
 <Alexander.Deucher@amd.com>
CC: "amd-gfx@lists.freedesktop.org" <amd-gfx@lists.freedesktop.org>
Subject: RE: [PATCH] drm/amdgpu/gfx11: disable gfx pipe1 support
Thread-Topic: [PATCH] drm/amdgpu/gfx11: disable gfx pipe1 support
Thread-Index: AQHdhz985Do/pJC0x06+lhY/ESnRkbdWVwmAgACvupA=
Date: Fri, 11 Dec 2026 01:01:55 +0000
Message-ID: <DM4PR12MB5152864EB8CC221E58EFD6DCE3532@DM4PR12MB5152.namprd12.prod.outlook.com>
References: <20261208181010.1883998-1-alexander.deucher@amd.com>
 <CADnq5_OhjrEWufuho5eXguwNz7q7TEWsL-QKb=BM1t1ZPLtQ2A@mail.gmail.com>
In-Reply-To: <CADnq5_OhjrEWufuho5eXguwNz7q7TEWsL-QKb=BM1t1ZPLtQ2A@mail.gmail.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Enabled=True;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_SiteId=3dd8961f-e488-4e60-8e11-a82d994e183d;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_SetDate=2026-12-11T00:57:43.0000000Z;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Name=AMD General
 v26; MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_ContentBits=3;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Method=Standard
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DM4PR12MB5152:EE_|BL1PR12MB5852:EE_
x-ms-office365-filtering-correlation-id: 7f2086f6-0abb-4052-db18-08df572259a2
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|366016|23010399003|376014|1800799024|4143699003|11063799006|22082099003|18002099003|10067099003|38070700021|261026121527099003|56012099006|261102123227099003|261021121427099003|261021123027099003|261009223027099003;
x-microsoft-antispam-message-info: 9RXfplAWVVXzBHOJVJLqagicPam3sT3Q4P4PFIzYqIah7yXdeNGUZwjdufDNTyzMTj32+lb8b+XFbOiyO674sEw1A/o/2cBONW0RdvxScAl7nDE0dWdBO8DFE6qrUaZvg9w+e9qCIee8DiybLALJLZn9kommzK1VGnmaiIq2kA5ELgtgihY3YEETMyCdwiBmKEJNtbxJzrXZA6eVZyT4xPCk4b7fzar+s4Iorj/7PvtpdQRTr5dfBLJe2pO2/iM01CI+oS0ucpQ0BWaqb/8X1okkv2UpoE8xkP66YDH8mzasSYC3QCFATXBaHIgATx04Px5d7BC2A8kPGXn/4S2BiXAFZVYdxr4Fjo50xKotajyru1wt4anPreHoOR5lsicNCKmqSsp7gVXQ03Ds+kT5UUZGilqp60pAE00HbediMaLJCOYce+7eA6PFv52/b6IDUi0ZktGcsMxAia9JbFKZIpt0TjtEEjI2xNafOy/K6hm4FdmqKMXkcQ8TfBaDGlU2P0afSC6N57e/ejkkJdr/iCxmub0neZZ80wEkf136C+HBfiW4Eud0wMbRl+DbWFeOJqo4lCRqfbcSpGL5MSYCVX/b5JyVCqb9404SXJOF4ix5BHEBDFxffyNCcgkgSNqGeyy2YPrj73ecMujLvL0k8XCDjrIhBI0zn/+jv4KZx24=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM4PR12MB5152.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(4143699003)(11063799006)(22082099003)(18002099003)(10067099003)(38070700021)(261026121527099003)(56012099006)(261102123227099003)(261021121427099003)(261021123027099003)(261009223027099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?ZWswNnJmUnNidTQyRXRpMHJhN0dCUlN0dUVVTDUxZEZ5amZWb3ZzQkhZTmVn?=
 =?utf-8?B?SXlveGNOUWNxY1pLSUp0UXlQN2dZMHF1VnA2SGFHelgydER5OVhKNDhiL2lU?=
 =?utf-8?B?K3dJNEpId0YvMEdFK1hUVWhIb3ZNcUVPcXBaaFk0UzV0NHF2S0tNVGRjSVNH?=
 =?utf-8?B?N2h6MW5ya0FZTWF0Smttd3o4NjRwUmNMVkwvcW95RVpWMmhySFhNM3ZVY1lE?=
 =?utf-8?B?VGFhK2dWZGFGS2lac0F1UkxwK3lJbENIbW5rZ0VBbGYvNzVQYkVkN3hpSVNW?=
 =?utf-8?B?c0NmYlIyL1pWSlcvUTE4WjJuTlorV3pWaDJTK0QrUnpPM0w5RUdtSlBDcWVT?=
 =?utf-8?B?TFJiUzZhY05TbEFXSVJIdng5RWQ2ZG5ueUJwUGJYbm9vZlAzazluRi9MZFkv?=
 =?utf-8?B?R1Z5VWtZUlNWTUN2OFRmaDkwUnJTUnhRNXViTHhRTTY0akR4MWV5MGpmZk9v?=
 =?utf-8?B?a2tRU2xTcndGemF1TVZMOGVnVzlRRmFFNG56akIxZWl6bHhDNUpmMHVKNUln?=
 =?utf-8?B?ajBhdlpoSDBWMmdQb0tSck5tdFptRm5EMFRqWWZ5WUVJc3c3MU1taVRQU04x?=
 =?utf-8?B?YjFTU3JadDJXcnIvUW83OTRLY05rKytYM2pkRGRNOEt4MnNUQ0lqYU1mdXBi?=
 =?utf-8?B?M3dXeXhmL1RYSDVON05NQ05EL0ZVWjBtSFJMZEJzWExyQWx3clltTWh0MmhJ?=
 =?utf-8?B?dHN3UTZ1SVlOV1RrUWRxY0MrZktIRkRiL3R5OEl1Q0FvNGR4c1dVMnFJSmpM?=
 =?utf-8?B?c2hoSVJzRDRkc2hEWVZhRS9mc2ZoaE5ZaVpKRW9GMUlJK0NvQ0Z1NThMUjQx?=
 =?utf-8?B?ZW5mS3c3eU14bWlrRzlGbUdJMVhrdWhZTm1SNDB4bHJQREVuSlhqQzdCTnor?=
 =?utf-8?B?KzdIclpKMU55T1NERDczWlBueFp5K2Q1RDJPLzFhekVxUlBSV3BFTlNTSGdm?=
 =?utf-8?B?QWRtS21GbEFLaUJabUo3RVRid0t1WnpKc0krdzJEaHVWdmswa0VML2VUeVU0?=
 =?utf-8?B?MENzVWxRMnZzQlZnZTdZaGc4M2xNQnMwMy9ORkx3aGRRSXF2WnlTQzN4eWZr?=
 =?utf-8?B?SzdtK3JFVU9sNVYxS2orV2MrQ1hvakZCZWgxc2RLZzdRWFF0N3NSdDU0dUxo?=
 =?utf-8?B?dFNJSTlPZWEzeWJmTTBLRDhWcVZobXdPNDhkbEZrci82UFdsYzQzMjRpNThp?=
 =?utf-8?B?UXRLTW1mMEtkdTRkNUdFNUFPcXd4N1ByWWJ6SENsRkc4cm5LbzJPK0NJZUY4?=
 =?utf-8?B?WjFEZ1NPOHBlV0lzWERHbE9qUm5KSitQMDRDODZ5NWVsakRueDdyWWxhcGlC?=
 =?utf-8?B?NmxuYjg0VnVuOHNtK2R0N0dVRndrMzMvN1FQQzdrNkpUdUxLTFNObXcyeDYx?=
 =?utf-8?B?UnUvYkVLcmV0Kytud3VYQy95SkkybVVtTnYyc2F3M1c5bk1leExjSThORGFY?=
 =?utf-8?B?QjVuaU4vTkxsa2dnY0tBaFJLU2NqUXJ6bTBLSVIrbHJrNUJiNmkvdURjV3ht?=
 =?utf-8?B?QlRjMk9jVGwzWCtmd1N3TDR2SGlILytOWFBvNlZCSG01UHJ6a1BaRUZ6WW02?=
 =?utf-8?B?Qjg4ZUowNHJmVjRXNmlmbElWYTEySmVGQUNQSG5TZkg4eTlsMS83Q2lsS29W?=
 =?utf-8?B?ekl2cU1iNVlYOXFHMmY1cEJueXV5dzZ4d045VUlzR1kwNGt1bGVLZGQ5L3po?=
 =?utf-8?B?cG1FeTNxeW9BR05tL21wb0VXU0dkWjBvYUZ0dWpwSW9sbEtwNEJHQlFDaTQ2?=
 =?utf-8?B?MHFiM0N5RGt0WG5zWm5CejNkN1grd1BraEJSWFlSZ2FIYlZPVGl3RXdySlBX?=
 =?utf-8?B?dmZGeVFVbDJJejVIQ2UxNVE2L1hUaE84VWV5MkhMZU9zWWtwQk1qY0ZsNXNI?=
 =?utf-8?B?U3RFR2NOeTB3TDhKenA5UTF3VUQzQXdRcXBZbkMyV3cxT3JrK3d5Uy9XaXZR?=
 =?utf-8?B?K2ZBKzByVDg3cTUrSDZSQzJiM3M0dUVqdnJrWGFBOG4wd0pteVBOeWFKNnRl?=
 =?utf-8?B?Y2I3U3A5bmdRNWJhVWVNTFNtV0xaUjRUaFdyMDFYRTUwZHFMdHYydGRscTdi?=
 =?utf-8?B?VngrM0duZk1VdjljVE8zWURjdXIxOHZaNTJmMzdaTG1mYnJROUl1ZEd5NXho?=
 =?utf-8?B?K25BODZPUVRTNjFQc3o5R1Q1VGxzdWVyUyt5UUFJeG5oNE9CQktvbzJSRTJm?=
 =?utf-8?B?Qm43aDgvaitpL0pFZTIwazJkM1BZb0RyNnBKTHRtckNRdHNSdjF6NHRtcjN0?=
 =?utf-8?B?bFZhL0pScEFRK0NBbDkvclpGMHpCNVA2aFF0VTcrMytCT0lKYzdYSWsvV3NV?=
 =?utf-8?Q?mFNDYejODTHj7zlp+q?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DM4PR12MB5152.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7f2086f6-0abb-4052-db18-08df572259a2
X-MS-Exchange-CrossTenant-originalarrivaltime: 11 Dec 2026 01:01:55.3775 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: Q5WXeqzy6ib/+vz8XmqyilnFcYQefGa72xF5ocNqo6q/u6Nzz0uUnJLoKPhFyDOWRBGOOUgiLbq+7sLn8z03Mw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL1PR12MB5852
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

QU1EIEdlbmVyYWwNCg0KUmV2aWV3ZWQtYnk6IEplc3NlIFpoYW5nIDxKZXNzZS5aaGFuZ0BhbWQu
Y29tPg0KDQo+IC0tLS0tT3JpZ2luYWwgTWVzc2FnZS0tLS0tDQo+IEZyb206IGFtZC1nZnggPGFt
ZC1nZngtYm91bmNlc0BsaXN0cy5mcmVlZGVza3RvcC5vcmc+IE9uIEJlaGFsZiBPZiBBbGV4DQo+
IERldWNoZXINCj4gU2VudDogVGh1cnNkYXksIERlY2VtYmVyIDEwLCAyMDI2IDEwOjI5IFBNDQo+
IFRvOiBEZXVjaGVyLCBBbGV4YW5kZXIgPEFsZXhhbmRlci5EZXVjaGVyQGFtZC5jb20+DQo+IENj
OiBhbWQtZ2Z4QGxpc3RzLmZyZWVkZXNrdG9wLm9yZw0KPiBTdWJqZWN0OiBSZTogW1BBVENIXSBk
cm0vYW1kZ3B1L2dmeDExOiBkaXNhYmxlIGdmeCBwaXBlMSBzdXBwb3J0DQo+DQo+IFBpbmc/DQo+
DQo+IE9uIFR1ZSwgRGVjIDgsIDIwMjYgYXQgMToxNuKAr1BNIEFsZXggRGV1Y2hlciA8YWxleGFu
ZGVyLmRldWNoZXJAYW1kLmNvbT4NCj4gd3JvdGU6DQo+ID4NCj4gPiBTZXZlcmFsIHVzZXJzIGhh
dmUgcmVwb3J0ZWQgcHJvYmxlbXMgd2l0aCBwaXBlMS4gU2luY2Ugb3RoZXIgT1Nlcw0KPiA+IGRv
bid0IHVzZSBwaXBlMSwgYmVzdCB0byBhbGlnbiB3aXRoIHRoZW0gYXMgd2VsbC4NCj4gPg0KPiA+
IENsb3NlczogaHR0cHM6Ly9naXRsYWIuZnJlZWRlc2t0b3Aub3JnL2RybS9hbWQvLS93b3JrX2l0
ZW1zLzYxMDcNCj4gPiBDbG9zZXM6IGh0dHBzOi8vZ2l0bGFiLmZyZWVkZXNrdG9wLm9yZy9kcm0v
YW1kLy0vd29ya19pdGVtcy82MjQxDQo+ID4gQ2xvc2VzOiBodHRwczovL2dpdGxhYi5mcmVlZGVz
a3RvcC5vcmcvZHJtL2FtZC8tL3dvcmtfaXRlbXMvNjIyMA0KPiA+IEZpeGVzOiBmZWM2MmI1ZTE0
MjUgKCJkcm0vYW1kZ3B1L2dmeDExOiBlbmFibGUgZ2Z4IHBpcGUxIGhhcmR3YXJlDQo+ID4gc3Vw
cG9ydCIpDQo+ID4gU2lnbmVkLW9mZi1ieTogQWxleCBEZXVjaGVyIDxhbGV4YW5kZXIuZGV1Y2hl
ckBhbWQuY29tPg0KPiA+IC0tLQ0KPiA+ICBkcml2ZXJzL2dwdS9kcm0vYW1kL2FtZGdwdS9nZnhf
djExXzAuYyB8IDE5ICsrKy0tLS0tLS0tLS0tLS0tLS0NCj4gPiAgMSBmaWxlIGNoYW5nZWQsIDMg
aW5zZXJ0aW9ucygrKSwgMTYgZGVsZXRpb25zKC0pDQo+ID4NCj4gPiBkaWZmIC0tZ2l0IGEvZHJp
dmVycy9ncHUvZHJtL2FtZC9hbWRncHUvZ2Z4X3YxMV8wLmMNCj4gPiBiL2RyaXZlcnMvZ3B1L2Ry
bS9hbWQvYW1kZ3B1L2dmeF92MTFfMC5jDQo+ID4gaW5kZXggODliYTExYTE0NGVhNC4uODAyNTA2
ZjZlMGYzNSAxMDA2NDQNCj4gPiAtLS0gYS9kcml2ZXJzL2dwdS9kcm0vYW1kL2FtZGdwdS9nZnhf
djExXzAuYw0KPiA+ICsrKyBiL2RyaXZlcnMvZ3B1L2RybS9hbWQvYW1kZ3B1L2dmeF92MTFfMC5j
DQo+ID4gQEAgLTUxLDcgKzUxLDcgQEANCj4gPiAgI2luY2x1ZGUgIm1lc191c2VycXVldWUuaCIN
Cj4gPiAgI2luY2x1ZGUgImFtZGdwdV91c2VycV9mZW5jZS5oIg0KPiA+DQo+ID4gLSNkZWZpbmUg
R0ZYMTFfTlVNX0dGWF9SSU5HUyAgICAgICAgICAgIDINCj4gPiArI2RlZmluZSBHRlgxMV9OVU1f
R0ZYX1JJTkdTICAgICAgICAgICAgMQ0KPiA+ICAjZGVmaW5lIEdGWDExX01FQ19IUERfU0laRSAg
ICAgMjA0OA0KPiA+DQo+ID4gICNkZWZpbmUgUkxDR19VQ09ERV9MT0FESU5HX1NUQVJUX0FERFJF
U1MgICAgICAgMHgwMDAwMjAwMEwNCj4gPiBAQCAtMTY5MiwxMSArMTY5Miw3IEBAIHN0YXRpYyBp
bnQgZ2Z4X3YxMV8wX3N3X2luaXQoc3RydWN0DQo+IGFtZGdwdV9pcF9ibG9jayAqaXBfYmxvY2sp
DQo+ID4gICAgICAgICBjYXNlIElQX1ZFUlNJT04oMTEsIDcsIDApOg0KPiA+ICAgICAgICAgY2Fz
ZSBJUF9WRVJTSU9OKDExLCA3LCAxKToNCj4gPiAgICAgICAgICAgICAgICAgYWRldi0+Z2Z4Lm1l
Lm51bV9tZSA9IDE7DQo+ID4gLSAgICAgICAgICAgICAgIGlmIChhZGV2LT5nZngucnM2NF9lbmFi
bGUgfHwNCj4gPiAtICAgICAgICAgICAgICAgICAgIGFkZXYtPmdtYy50bXpfZW5hYmxlZCkNCj4g
PiAtICAgICAgICAgICAgICAgICAgICAgICBhZGV2LT5nZngubWUubnVtX3BpcGVfcGVyX21lID0g
MTsNCj4gPiAtICAgICAgICAgICAgICAgZWxzZQ0KPiA+IC0gICAgICAgICAgICAgICAgICAgICAg
IGFkZXYtPmdmeC5tZS5udW1fcGlwZV9wZXJfbWUgPSAyOw0KPiA+ICsgICAgICAgICAgICAgICBh
ZGV2LT5nZngubWUubnVtX3BpcGVfcGVyX21lID0gMTsNCj4gPiAgICAgICAgICAgICAgICAgYWRl
di0+Z2Z4Lm1lLm51bV9xdWV1ZV9wZXJfcGlwZSA9IDI7DQo+ID4gICAgICAgICAgICAgICAgIGFk
ZXYtPmdmeC5tZWMubnVtX21lYyA9IDE7DQo+ID4gICAgICAgICAgICAgICAgIGFkZXYtPmdmeC5t
ZWMubnVtX3BpcGVfcGVyX21lYyA9IDQ7IEBAIC01MzM4LDE2DQo+ID4gKzUzMzQsNyBAQCBzdGF0
aWMgaW50IGdmeF92MTFfMF9lYXJseV9pbml0KHN0cnVjdCBhbWRncHVfaXBfYmxvY2sNCj4gKmlw
X2Jsb2NrKQ0KPiA+ICAgICAgICAgICAgICAgICBhZGV2LT5nZngubnVtX2dmeF9yaW5ncyA9IDE7
DQo+ID4gICAgICAgICAgICAgICAgIGFkZXYtPmdmeC5udW1fY29tcHV0ZV9yaW5ncyA9IDA7DQo+
ID4gICAgICAgICB9IGVsc2Ugew0KPiA+IC0gICAgICAgICAgICAgICAvKiByczY0IG9ubHkgc3Vw
cG9ydHMgb25lIGdmeCBwaXBlICovDQo+ID4gLSAgICAgICAgICAgICAgIGlmIChhZGV2LT5nZngu
cnM2NF9lbmFibGUpIHsNCj4gPiAtICAgICAgICAgICAgICAgICAgICAgICBhZGV2LT5nZngubnVt
X2dmeF9yaW5ncyA9IDE7DQo+ID4gLSAgICAgICAgICAgICAgIH0gZWxzZSB7DQo+ID4gLSAgICAg
ICAgICAgICAgICAgICAgICAgLyogRlcgZG9lc24ndCBzdXBwb3J0IFRNWiBvbiBnZnggcGlwZTEg
Ki8NCj4gPiAtICAgICAgICAgICAgICAgICAgICAgICBpZiAoYWRldi0+Z21jLnRtel9lbmFibGVk
KQ0KPiA+IC0gICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgYWRldi0+Z2Z4Lm51bV9nZnhf
cmluZ3MgPSAxOw0KPiA+IC0gICAgICAgICAgICAgICAgICAgICAgIGVsc2UNCj4gPiAtICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgIGFkZXYtPmdmeC5udW1fZ2Z4X3JpbmdzID0gR0ZYMTFf
TlVNX0dGWF9SSU5HUzsNCj4gPiAtICAgICAgICAgICAgICAgfQ0KPiA+ICsgICAgICAgICAgICAg
ICBhZGV2LT5nZngubnVtX2dmeF9yaW5ncyA9IEdGWDExX05VTV9HRlhfUklOR1M7DQo+ID4gICAg
ICAgICAgICAgICAgIGFkZXYtPmdmeC5udW1fY29tcHV0ZV9yaW5ncyA9DQo+IG1pbihhbWRncHVf
Z2Z4X2dldF9udW1fa2NxKGFkZXYpLA0KPiA+ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgQU1ER1BVX01BWF9DT01QVVRFX1JJTkdTKTsNCj4gPiAgICAg
ICAgIH0NCj4gPiAtLQ0KPiA+IDIuNTYuMQ0KPiA+DQo=
