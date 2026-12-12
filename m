Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBCBE606A31A
	for <amd-gfx@archiver.kernel.org>; Sat, 12 Dec 2026 19:01:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=cgUhQNrB
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 556A310F059;
	Sat, 12 Dec 2026 19:01:34 +0000 (UTC)
Received: from SA9PR02CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11013022.outbound.protection.outlook.com
 [40.93.196.22])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5908110F048
 for <amd-gfx@lists.freedesktop.org>; Sat, 12 Dec 2026 19:01:26 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=s4tZS8Z+MkOhV+gWfXksAK9Dx5DG8XxkBdWqmyh49Z1LQzh/rkSnwUQH3MdmnA+pwUAlntkLcF6ZAT+qpdp3yBe5yVr7c1qWq0W+GPwEYGYiwyPzXs9GPhSaVPJieni5QDapErI6Ocp8t5f45nYFnxlnzInjXoc+r9a9B0nla5PVPnVs3zeXcUlsQcxfn8WkKh03zBN96SgevoLEQP/fbgotoiLLMzjX6aW1ltCuL9QmW8h2ra7Aypdn24r6CYNRDM4CRDYwIR53qZuQCNVGo856Y1mgdUnIiz9v4o6/Fh/hIfLdrbFspofx7HupwKQA79/9MKp+8bTHxx3ixyI4RQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=tG6XtrHMgvM3YAzDAxdnQHISXRdiZQHL+V+SBdKoay4=;
 b=iV7FtNJzv/oItxt6tAkxVfZQMKmze4ZUVHe5BCUeGoluSmLtBL8eaVL3zcT6Fd/px7DyNq4dK+HEWfjjaMgWiH59wJelbTKHqZVjyyMh3APhuov+rE7rXtpjdnLnSM9o5NfO2wxHExZfAxohSUx0GUtNC7G2v22a/qHWXZi5mPKZhcjHw0hR+RaoaMZPFeXsXuXXTMQJK8vg+aws147LMuCFw6qYcoQ0ig6cn1ttwvvGv2L7KCq1xqO2dC2/+VW+6xALpcH8R+EfuzKliVPBlfvSgMB6D8uaz6gl86R8i33lSkOdGcISM11rh329L6frLUNMH6N1MU5nwTDvLasZaA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=tG6XtrHMgvM3YAzDAxdnQHISXRdiZQHL+V+SBdKoay4=;
 b=cgUhQNrBuwh4QOCTufe3tT849pP/TswOMpcRLAGWeSU7/aYTfWjPzZURNBu8HZxDPeCuYh5G3q8SO5+VK/JjE0F7r+VM4qagetxR/+nWfh2X/TIBunQagXkdI11xOtmUWuYUjZDqZ1q6Ul4FW2TzsWNmvCtMyCyMnbycG+2NLes=
Received: from LV2PR12MB903269.namprd12.prod.outlook.com
 (2603:10b6:408:40f::22) by CH3PR12MB8726.namprd12.prod.outlook.com
 (2603:10b6:610:17b::15) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Sat, 12 Dec
 2026 19:01:09 +0000
Received: from LV2PR12MB903269.namprd12.prod.outlook.com
 ([fe80::29c8:652e:e2b0:4dd1]) by LV2PR12MB903269.namprd12.prod.outlook.com
 ([fe80::29c8:652e:e2b0:4dd1%4]) with mapi id 15.21.0688.013; Sat, 12 Dec 2026
 19:01:09 +0000
From: "Vallem, Praneeth" <Praneeth.Vallem@amd.com>
To: "amd-gfx@lists.freedesktop.org" <amd-gfx@lists.freedesktop.org>
CC: "Kuehling, Felix" <Felix.Kuehling@amd.com>, "Deucher, Alexander"
 <Alexander.Deucher@amd.com>, "Koenig, Christian" <Christian.Koenig@amd.com>,
 "Yang, Philip" <Philip.Yang@amd.com>, "Averineni, Sai Ankith"
 <SaiAnkith.Averineni@amd.com>
Subject: [PATCH 5/6] drm/amdkfd: reject the render fd of another GPU in
 ACQUIRE_VM
Thread-Topic: [PATCH 5/6] drm/amdkfd: reject the render fd of another GPU in
 ACQUIRE_VM
Thread-Index: AQHdimskHzVR8g6XYEOo/6tHFKhMFw==
Date: Sat, 12 Dec 2026 19:01:06 +0000
Message-ID: <357d4b146901e23b99f7f108a846c5b705c3fef9.1797102002.git.praneeth.vallem@amd.com>
References: <cover.1797102002.git.praneeth.vallem@amd.com>
In-Reply-To: <cover.1797102002.git.praneeth.vallem@amd.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: LV2PR12MB903269:EE_|CH3PR12MB8726:EE_
x-ms-office365-filtering-correlation-id: c4b4fb6b-7594-44fa-a538-08df58824896
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|56012099006|11063799006|261009223027099003|38070700021|22082099003|18002099003|261102123227099003|261028144727099003|261026121527099003|261026140227099003|261021123027099003|261021121427099003|261022105027099003|10067099003;
x-microsoft-antispam-message-info: h3c4kGzR43dkmH1oz6mXIBdVYdslF3BVMsbFE983FJxeqd6QqwXVdGpIrTm3X65ld+Tu6rzwq2w5PR5CqKc/9So5pO2jucvXHguTxPEG3ItF8j4bQm/NhgUEZhqzm1Cra/NmX1I0n2oS4bzC413xhYngp14vt/UwWHwMjbBg/FdeMoliUG7BtvDCJPHGJGZOpvnM4V7Ht2W51tkurHpayO3ROcHB7tRh+c0wkjskAQPDttjKYmsU1e4OWy8Tznh8jYIaUt8P7dRO0VUxJM3NEstt3z+v5dwnaM62v9I7G7ukBxZZOu4bSzXFuVs+66y1P/N6sUOyIu0mE5EIxOr3pxbTPs0TJMtivNSGiJhGobCzMYevDm+DEg9fxBVN2XeMDfHmQHrSEqsQK3fwBy4hKmnLlw4BB+ATx1Mn+nqIMzAs68jwMRtmJ0v3Oso7j5DY9fGlUXoQTRl53FYLXJWNdO7TvYXIyL2cEwe/UGaNiBlGKqC+927h48hgehyKXKvRweB8ZbGA9QFlm2LaMSZxL/l4m+s0ThDN/oz5ivL21Jsx6N5DxlwnPcdEcyt+QTOHtTmnq02Jo08BWJwnI+La5P4q4GYJe2pNPl0EtoeU7q9q6PpVRdOSDURY57oZzaFVvXMYkMhN0ri+4zAgHyU1C3aJTDMMBohRGA6GfOC3qkaTGiVk/wRyW1p/mAM4n0AmQYZJtHmua/umxKunnaKokidvnNZZFdPX35/XSzufFNQ=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV2PR12MB903269.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(56012099006)(11063799006)(261009223027099003)(38070700021)(22082099003)(18002099003)(261102123227099003)(261028144727099003)(261026121527099003)(261026140227099003)(261021123027099003)(261021121427099003)(261022105027099003)(10067099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?cjVHZ3Y1OEhDZFdPN1FSdHV0VklMVU5jUlR4K3I3bFpWZWQ5ZmlLUi9xZ2ZT?=
 =?utf-8?B?bGNIVTZkYTgxcWNTMHB6MEovZm1WV3hmWUZUeDdDWnVPdVV2MDgxNVR4SUlw?=
 =?utf-8?B?QkJBOUxKSXpQODI1cW5pK3luZDRSaVlaZTYrL2VMVVdZMVN3QzRZRHpzWm12?=
 =?utf-8?B?YUM2UzZUUmVuM2tjRWNabmVnblFjaUFMekVON0hMdU5kSmREUzhkVzMyK3ox?=
 =?utf-8?B?c2FnZ3V4aTl2MHcwbERlbGc5OUMwbEM1b3dyRWY5bDJQbDkxNU9wU1Bsd3gv?=
 =?utf-8?B?bXJ3emh0Nm5XTzVrcTBvQ2NFVEgxSVpYNGYvMVhYZ1o4d0JSYldESGxDTnlo?=
 =?utf-8?B?NDFiSzIrb3FJN0NQb013ckhBR3ZTbVZEUDZMdExVbk1USElmNVJUS25nbm1H?=
 =?utf-8?B?ZHJZWjEvcmwrNUVDS2hQbkExRy9yamxQaTVZeXZYd3VQZjhTNDV6T1NDVHpz?=
 =?utf-8?B?VXBGckZXbytUQXVoYUJQZFlRVE9zRHRneFRic1ZXZUt6eXhqZHBGcTQrZXNY?=
 =?utf-8?B?aXVRK0lCa2I5ZDRPZ3BETXN1RVpJNTRDUGwwOFNxRHg5YkdzUldIRExmRzhT?=
 =?utf-8?B?TXZBNnJGSzJCeEdTRjNjOXBXY2dnTzJld1hkMFFKa01rVFR1eDRwSjNuMjFh?=
 =?utf-8?B?Z3dUUjV1UHlnNnhmYUU2ZkhpTUp5VjBEYW55cjQ5dUxsNTQwaktqdjhnWlU1?=
 =?utf-8?B?NVlBc1dvOFRoNmw3M3NuVEJRSi9ZaFF4UmUrTE1WVmtuYitKTndUZ3dFVnZO?=
 =?utf-8?B?TVNkc2xPWjN2SlYyb3Fnc28wamlhUnRXUWRrTzZuT1Z6U1NtZHlDNnZkMktj?=
 =?utf-8?B?SVVNV1Jrc0pIQUpJdTlYQy9UTDdrcTFrNFFpaFdEY3gxQTZteDVObVhYa3JY?=
 =?utf-8?B?ZHRzOW1DQmFPTGhOdUhGZnd6NGxMc09XNnJvcVRuUThMZFB4VUpLSVp2Z1BH?=
 =?utf-8?B?czRhWVhXYit4V25seFdXazJ3TDI1VHlCSTZPRk1tK3N4a2JnOWpBdFE2K3lk?=
 =?utf-8?B?RW9tWElRQjAvaGdocjU5RG0rU09tUGkzL2U3elJsaDgwVnVyTDcwN0c5VzJV?=
 =?utf-8?B?K0VXN0RJeHRRZ0EvMDJNVXdOeWkyUmlFYXM4U2FJTllMaVdjOUEzQmFBRGNj?=
 =?utf-8?B?V2E3aGx3bjZxT2crVGlncnE0YTcyWWNVaHp4TWlKM2F4aU9QQ1p6dDNUQnp5?=
 =?utf-8?B?UmI1bjhrcHl6S1hJZllUbTRJcitvdGZ5WUdWbWpDUjlLVzZnR2tISk5kaUdw?=
 =?utf-8?B?czM1U0RYb0l5Qm9sZUJCOHlhNGIwK2dGc3pCWVRuSnBVV2prZGh6N2hNSFBS?=
 =?utf-8?B?M2hsbUcvV0ZxMzdNRG9RL2I1WTUyYWpqRTR1N3BvYlBSdVBrMU9oMTJtcmpO?=
 =?utf-8?B?cmMrVk8vNzlFdjVYOHdkOW1HNTFJaUZCL004NTMyRWFoYUd6YmozZFcrd01x?=
 =?utf-8?B?TGpCWHQ4c29KZXE2WDFIMTRUbkpjYUh4MzVPOVo2aktYazl2Zjg5aFMwci9H?=
 =?utf-8?B?MTFESkhIL2VTM2QzZm4zVDJ4ZEMwMzJQZnpXdmgvMjdyWTlFdEtKOWdUcnFo?=
 =?utf-8?B?eXZTaXdLaXQ5S0RCbjhkTjhIZDFsTmRacDhJSjMvTlFXL3U5bXFvaWNQWVBF?=
 =?utf-8?B?V0tQUHNHWmRHcXlWU2lFSTVEVmltY2ZSTHAwYWxkL2xkOXZNaVFxUjVuZStw?=
 =?utf-8?B?ZXJjajlzY1dCSTJ2UnIyOGI3QjZiMFozMnk2TGJxZ0w0UXpCNDdZdWVabitB?=
 =?utf-8?B?Wk4rb09WTVJodW9ONzMxSDNpSkRPNTIrazM2OVFzMUdLZ0xuUjM1SmM1bEx5?=
 =?utf-8?B?Szdmd3VSZ1gwZWltUkRBcTNkY2lxbDI1YkVHeW5MVTN5Z2tqT2Y0blFLTnUz?=
 =?utf-8?B?Zk95OTNodWY1YWFiOWdSTUYxQnBrNEpEN25FUWd5N0xjSHpvc0g3WkpORHpy?=
 =?utf-8?B?ZlprRHhpVyt2cEhwcUZ2YlQrVERFd2RWdUFTOEZ1MmFwQTU4QW1GVy93VHBF?=
 =?utf-8?B?eUtJQ1dmVEZpR2xMUXdWWHRsKzFoY0tEcGwxMXphbGJCMmxhbS9LckhTNThI?=
 =?utf-8?B?TmFKSWgwOVlmcWpOWmlIYjFtVk1xUXdsanlmUHUrTzhRUHhYNmczVFJzSHg2?=
 =?utf-8?B?a0RoZjQzOFlHNW5kSEcwVVJ5WVpVdVc1TGZ1QzJMMkwyazY5SVIrNXM0OWIy?=
 =?utf-8?B?dWF4WUsrNkhYbFZBa1hFTVRGc2M4VndCY1hjUVlyNGsrNFRQdm80QzJaTzRh?=
 =?utf-8?B?bXlOczFEaFBsNnFVWXdoKzR4SkFRNEQ4SW45N3JyMXdaTVhIYWtTeFAraHM1?=
 =?utf-8?Q?eAaUr47S1cMIp/wf/B?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LV2PR12MB903269.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c4b4fb6b-7594-44fa-a538-08df58824896
X-MS-Exchange-CrossTenant-originalarrivaltime: 12 Dec 2026 19:01:06.9301 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: mrdlUNFRX34MEDomJd6oftaq+SOXW9UIhCUsjB5xm3tr80OoquJ1MhUHGVAhYKq5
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
