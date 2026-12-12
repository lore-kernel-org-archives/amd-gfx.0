Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDBE5606A32D
	for <amd-gfx@archiver.kernel.org>; Sat, 12 Dec 2026 21:06:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=QX/j8nQ5
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7621110F0C4;
	Sat, 12 Dec 2026 21:06:39 +0000 (UTC)
Received: from SN4PR2101CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11012028.outbound.protection.outlook.com
 [40.93.195.28])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1951F10F0C4
 for <amd-gfx@lists.freedesktop.org>; Sat, 12 Dec 2026 21:06:33 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=RcW/QLI6dXwiulOJG9/HWXs2PmhBFjN6GvI725KKmH5uafK3+cTQG7rFrLhbfzQldm98EO7u0CycoG8QHKqm23w/jU4EF8x/yYJrwqmByshVzh/M0cbaus1nzimo3DWhD1gRN5Jvia8GgUMkvE7ACshJieQn5HP4O1LwQrUUHfnWbHBVsKHkKs8Chg1Ipwxwn1r/6RnwV7N2azsQiyXlLNZxwYaYEqyX91oMP7RQWrUZq56bqaRpi70+n6P21rqNLYj/Up9Y9YA1cIYOb9s7gSk+rmNoVsUxChw5Tj4Ntx8rQwbofbcoOVh6o1AZlipZovJ3viVzQV+feYoY8XIVZg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=MbwtHZTbOMdiuUtVZvYMIg1YzmdTUEXNUKXIbvhVndI=;
 b=it8c+iUSwUYHluWMujfXtf8yk4ysK8iyrj9ChreK2gQlpFMB4pla2nktxUt9PLy34LajijlgIOsJsePW48b2elGcbrQwVlZCx3JXChGfsyZ3rlBmu4sMXwyTlk+HoSLU/+niIGY8hpLAbxLkfQTR5af+5vq3XZrIhvVM6uKcuyRpjfrRy+PGLvl6H9eEXPNZ/3YL9B9GPz1mAT1SlraQX+OPfrCJ6Vde4Ha8aA8vsImwka/irFTHrdjMKWRVK4jH9U/yDYYoEEiFxUc15TERK8eGD+e/BwzD6L+IhrjgQJiSjdxWXoqflo6MpoDSc+hCUOluy1oLiXSmpnCQKdLqVw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=MbwtHZTbOMdiuUtVZvYMIg1YzmdTUEXNUKXIbvhVndI=;
 b=QX/j8nQ5JkgBx6nUeGQT+M0QwhBXVumX9wzsIwsjw8XKqOhziiH+gPdEZVL487m8UHjEkfT6znTTORjL0kNZNJW1OKt50jm5GNyp4aJTYIRo9IAqPz2w+Oy5NzRBXihhIdoDTcetbzZl2IHu1SmhIxd44dy60PlEdpyA0gUhUGQ=
Received: from LV2PR12MB903269.namprd12.prod.outlook.com
 (2603:10b6:408:40f::22) by PH8PR12MB7184.namprd12.prod.outlook.com
 (2603:10b6:510:227::14) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Sat, 12 Dec
 2026 21:06:28 +0000
Received: from LV2PR12MB903269.namprd12.prod.outlook.com
 ([fe80::29c8:652e:e2b0:4dd1]) by LV2PR12MB903269.namprd12.prod.outlook.com
 ([fe80::29c8:652e:e2b0:4dd1%4]) with mapi id 15.21.0688.013; Sat, 12 Dec 2026
 21:06:28 +0000
From: "Vallem, Praneeth" <Praneeth.Vallem@amd.com>
To: "amd-gfx@lists.freedesktop.org" <amd-gfx@lists.freedesktop.org>
CC: "Kuehling, Felix" <Felix.Kuehling@amd.com>, "Deucher, Alexander"
 <Alexander.Deucher@amd.com>, "Koenig, Christian" <Christian.Koenig@amd.com>,
 "Yang, Philip" <Philip.Yang@amd.com>, "Averineni, Sai Ankith"
 <SaiAnkith.Averineni@amd.com>
Subject: [PATCH v2 0/7] drm/amdkfd: argument checks in the GPUVM memory ioctls
Thread-Topic: [PATCH v2 0/7] drm/amdkfd: argument checks in the GPUVM memory
 ioctls
Thread-Index: AQHdinyneBLaK78LY02K4evqDnU75w==
Date: Sat, 12 Dec 2026 21:06:28 +0000
Message-ID: <cover.1797109217.git.praneeth.vallem@amd.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: LV2PR12MB903269:EE_|PH8PR12MB7184:EE_
x-ms-office365-filtering-correlation-id: d317d3bb-b20f-4dc5-1d35-08df5893c9df
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|11063799006|261022075727099003|261021123027099003|261021121427099003|261026121527099003|38070700021|18002099003|56012099006|260925021311599003|260925022911599003|260925021911599003|261009223027099003|261102123227099003|10067099003;
x-microsoft-antispam-message-info: e080E2NwG19MQ8MhuqA1WDrupF0i1104ALiR0isQ0+dU3rSw7ctCQTcByneNgvN8ZHV82SZqO2tk9uTS+TgiH1kWZEY9hGdcFKHPPVhizVyAGToCY27R1yRUifMNCA8APw4yMfhcSfmbYF3n7otUzEDHyWR1v+5KQsdzF9yyzJUO7g2lduJXdICSZRW+BVjWJabV3QcS4Bqy9ifTMB6eSi+NkrNclEGofYz/OFfv5O+Xe0cT1BxozdbU6M3foqmXYs7imLYiwDWOgS18MP2R/I1jlzZ4/bt6KKeqZDnDjbMYoEnI6LQafMCCI1Ap/hQjQYsP7wxMYo2UR4lTOoY6wMs8GnHdL7lAvx2GvBbCWhEUFnIxCYs/isSCMLQf6wQXbDEJ8gY1WMMH9+H23SBs1pxbu2kf4KTZvBJceFmQmkMgj8RwGo6GikeVOLlMru699ieA6oSD4BLP71VYDmj/g/smNaJvLmlhxELaHv8ybF8BOlSz0A5wsHOdOWo9DVMWg6qSwJ/X2kZa7MbQ6FBGge/jJVwixqW+1Ie8KkUVSWhjXjR51Tl4QojY0AmJpXu1lQjMm/I7l6wTCHQ/vwuY6xi9jnaeM2LWJUHEqdrYCsKENvJyDiiaGa8xV1AFZ0AEsMIIijzf1N/EaDY2Q+6xA8WWbd+mk7eN16lyEkFRXcoxoGVVYZHKQUAK8I59F72S
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV2PR12MB903269.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(11063799006)(261022075727099003)(261021123027099003)(261021121427099003)(261026121527099003)(38070700021)(18002099003)(56012099006)(260925021311599003)(260925022911599003)(260925021911599003)(261009223027099003)(261102123227099003)(10067099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?Vk9uR0loOVc2SEhTdUZIRlA1RWdicDg5T1VKaUdqYmd1bTZTUkNxbThwcTBG?=
 =?utf-8?B?eVJrdmNCdlRUUDRuYWQ3NW9iZ0Vzb3RzV0FCVzgrN1pjOHF1d2Z0V2lUSmNn?=
 =?utf-8?B?QnE4MncxcFdyM1Y5QjlTdCtCZGpxdEdJdjBkdFNoaUdHN2N2N3pMbGdIaWtl?=
 =?utf-8?B?cXlYWExudE90Vmc3VnJYcDI2eTM1bnhTNW90cGtvNlJGaWZJdENrekRpajBQ?=
 =?utf-8?B?bG5jK3kzcU9EN0lETnJvRlJySHdLOEg1dVR1NkNJV2tJcVV0TDdvanptMWEy?=
 =?utf-8?B?TzlENGlxa3NBUlJyWFBuSWUwbXJIN2ZBSk8wUGJkQXFQRVQwUkx5dGxIMDZa?=
 =?utf-8?B?OURYVXMxYnR2RWxzVUNidUZEMjgzdUdiemxtaHRKajliN2ZOR2RFckVpTXQ0?=
 =?utf-8?B?d2hMVEN6T20rajZHZm9EeXp5YU4wTENCR1lNNHRCZDZRdnNVMjJaellXYnlr?=
 =?utf-8?B?ODZVVEMwTVV0Z0ZQZUcvNHBsZHh0TUJpTWhCMjNESmxOS3lzTmxUL2dvL2Iz?=
 =?utf-8?B?Uis2Y3I3bGJ0VStXSW5HTXhaOXlKQUozcE8vbEIybEhmQ2locTFudFhKMWdq?=
 =?utf-8?B?TTFnLzVKVUtQQkVYajY0eFhnZ0sxZE1XY00wODlsYnlhWnQ3WlFHcENML2JE?=
 =?utf-8?B?MG1RUHljcTd1ajQ0OEt6Z2NwOWlLRmx2NCtqdGV4cG1iQ1BUTzJTVjkrSnRV?=
 =?utf-8?B?anVMQ3JtVEYxQVlWc1c4OHJPZFBvZVJSOGVOYkFXdk4xOEtwalRXK3liR2FJ?=
 =?utf-8?B?eGhtYWg3Ty9FSFNCT1crZzFtM3ZvQmdtaWkrMDQwYU5UOENHdUptMFZsdHBN?=
 =?utf-8?B?Z3BSb0NlL0RIQjJ5d3RVU0FNUFArRlR0aFpuTEVzSEVKa2xzREcrV3pxTEpS?=
 =?utf-8?B?SEw4dVdIcWZjeitPSEVRY25GUE5FRHdWR3Bickx0dFRiUlZhRGNyV2p3a0xq?=
 =?utf-8?B?aFY0c2llbkt4NytyNWlpQVdGekFCUzRUNEdUa0YyWHFIalhrMFRSb0FpR2hF?=
 =?utf-8?B?QzdDLzlzL01iVHNBNlNjT3EzSmV6N1J6RHROTlAybVpJMXlydmhaWnBvdzA0?=
 =?utf-8?B?amo4Z2VwZHRZUHhiMXcvWDBJdnBPSzk3eG4ySlVnanhMQjNZRGprZEtqR0o1?=
 =?utf-8?B?dFlJdCt6L2xzRjNVRDJWZnNHTTRnV0NqR09QNDFxYzRmeHM2QVh6cEcxNDda?=
 =?utf-8?B?Qm9lSi92RU5LYy9NaFROS0ZiTnFSME4zaHBKN2hiUHlicDJGQXlSRXM4WW9i?=
 =?utf-8?B?aEY3UW5ESkJCcnc5bTRJK0RMeUQ1RzB1ZWlxMDVZTG01TndWb2RLd2lITUFF?=
 =?utf-8?B?bm5FWmJlOXR6NzJzcGU3ZmNjWUY0UjVEVWgraUJvd3FPQUlXeFBGb2t0ZGxZ?=
 =?utf-8?B?YXJicmRXRFJERGdYOVlpT3RTTFVYOWFuS1g4MHdudndJeGNjaG84M09NS2M1?=
 =?utf-8?B?U1dDdmxzdnBTQlpvRnk3VXpKSE9WMi9vNTE0dmJ2ZVpDMlJXcEJUUUU5YmN0?=
 =?utf-8?B?QjVLVStUUnF5ZTFjWXVkSXUyQkw3dEhKVmswOHlMVkREQUNBTnZuY2xGOG1B?=
 =?utf-8?B?M1RlWDY3OTUxejlJQUNXVjZkcFFRT2sxdTFEN3BzWEF4QXFKSTl0RGpaTVRn?=
 =?utf-8?B?QlhSU3FJRnJGVUFaYnZsejZqNjY4SWFsd3BxOTNHQm82ZktONEQ4emJHdGJ0?=
 =?utf-8?B?c0ZnOFpnZTk0UjltWng0dC9POUg3Z1FVME1jZDk0TEtPdERDcTc0NjF1L3gy?=
 =?utf-8?B?RnJxUVdYY0ZxWFREWE92dnRSSDNybzJxQXoxcVJEYmtvUGFsL0ZWT3h1czcx?=
 =?utf-8?B?cnNtSDlpM0FlWW1scGZkL25CdVVSSUxYeGNWckU4ZGVqeDhoOGZTL2RzOW1a?=
 =?utf-8?B?U3UvUTNHUXJxcXlkTHI1eVVxdDYvWXlwRDdUY1B4blM2VlBIemdXQTZTa0ov?=
 =?utf-8?B?M0JrR0J6SzJ0VXVmUEZEZDNHUWVsMlZCMDZWa3MwSW5lUzNCMC9nZkxyTFlI?=
 =?utf-8?B?VVFrWm1wL3lUalFIYXdsUGgrUUlDcFpSck1CTGlQNHpvclVFVkMxcktOU2xD?=
 =?utf-8?B?TDZSeDZZaE1ObzJxSnhZWk13OHhLb0lPazExVXZ5MWpVVEtyQ1gra0c5MzdP?=
 =?utf-8?B?cW9vMmEwQS9Ralk3Z2NqVzJYdlVka0VDVmhicHFtaWtOcU8vQk1Xd1JXUm9S?=
 =?utf-8?B?YWg2MG9PL2JMNGdMSnhmMUZjR01lUUpKeEM1c3V4M2ZYT3ZEUUgxUG9HWUJ0?=
 =?utf-8?B?dDRFVVFHMlJOZlR1VlZiZXZLM0lIQnJTNHJTWEZxdkFZZldhQXBLL0tEdTlh?=
 =?utf-8?Q?OP4OwzA/Uf9eDiCnvT?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LV2PR12MB903269.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d317d3bb-b20f-4dc5-1d35-08df5893c9df
X-MS-Exchange-CrossTenant-originalarrivaltime: 12 Dec 2026 21:06:28.0106 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: OM4v610ptvH+mZeNNjnYKZsYDNtK4RAsvcxwfIHy8a9NatGoquVpGWxZKFvZUeIi
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR12MB7184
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
ZW50IGRldmljZS4KClBhdGNoIDYgcmVqZWN0cyBWUkFNIG9yIEdUVCB0b2dldGhlciB3aXRoIERP
T1JCRUxMIG9yIE1NSU9fUkVNQVAsIHNvIGEKZG9vcmJlbGwgb3IgTU1JTyBCTyBpcyBhbHdheXMg
dGhlIFNHIEJPIHRoZSBkcml2ZXIgZXhwZWN0cy4KClBhdGNoIDcgRE1BLW1hcHMgYW4gTU1JT19S
RU1BUCBCTyBvbiBpdHMgb3duIEdQVSB0b28sIGFzIHRoZSBydWxlCmRvY3VtZW50ZWQgaW4ga2Zk
X21lbV9hdHRhY2goKSBhbHJlYWR5IHNheXMsIGFuZCBrZWVwcyB0aGUgY2FjaGluZyBmbGFncwpv
ZiB0aGUgb3JpZ2luYWwgQk8uCgpUaGUgc2VyaWVzIGlzIGJ1aWxkLXRlc3RlZCBvbiBhbWQtc3Rh
Z2luZy1kcm0tbmV4dCAoVz0xIGNsZWFuIGZvciB0aGUKdG91Y2hlZCBmaWxlcykgYW5kIHdhcyB0
ZXN0ZWQgd2l0aCB1bml0IHRlc3RzIGFuZCByZXByb2R1Y2VycyBvbiBvdXIKREtNUyB0cmVlLgoK
djI6Ci0gTmV3IHBhdGNoIDY6IHJlamVjdCBWUkFNIG9yIEdUVCB0b2dldGhlciB3aXRoIERPT1JC
RUxMIG9yIE1NSU9fUkVNQVAuCiAgVGhlIHJldmlldyBvZiB2MSBwYXRjaCA2IHBvaW50ZWQgb3V0
IHRoYXQgQUxMT0NfTUVNT1JZX09GX0dQVSBhY2NlcHRzCiAgR1RUIHwgTU1JT19SRU1BUCBhbmQg
Y3JlYXRlcyBhIHBpbm5lZCBkZXZpY2UgQk8sIHdoaWNoIHdpdGggdjEgd291bGQKICB0YWtlIHRo
ZSBkbWEtYnVmIHBhdGggb24gaXRzIG93biBHUFUgYW5kIGdldAogIEFNREdQVV9HRU1fQ1JFQVRF
X1BSRUVNUFRJQkxFIHNldCBvbiBpdC4KLSBQYXRjaCA3ICh2MSBwYXRjaCA2KTogY29kZSB1bmNo
YW5nZWQ7IHRoZSBjb21taXQgbWVzc2FnZSBzYXlzIGl0CiAgcmVsaWVzIG9uIHBhdGNoIDYuCi0g
UGF0Y2hlcyAxLTU6IHVuY2hhbmdlZC4KCnYxOiBodHRwczovL2xvcmUua2VybmVsLm9yZy9hbWQt
Z2Z4L2NvdmVyLjE3OTcxMDIwMDIuZ2l0LnByYW5lZXRoLnZhbGxlbUBhbWQuY29tLwoKUHJhbmVl
dGggVmFsbGVtICg3KToKICBkcm0vYW1ka2ZkOiBjaGVjayBldmVyeSBkZXZpY2UgSUQgaW4gdGhl
IG1hcCBhbmQgdW5tYXAgaW9jdGxzCiAgZHJtL2FtZGtmZDogcmVqZWN0IGRldmljZXMgd2l0aG91
dCBhIFZNIGluIHRoZSBtYXAgYW5kIHVubWFwIGlvY3RscwogIGRybS9hbWRrZmQ6IHJlamVjdCBV
U0VSUFRSIHdpdGggRE9PUkJFTEwgb3IgTU1JT19SRU1BUCBvbiBhbGxvYwogIGRybS9hbWRrZmQ6
IHJlamVjdCBBUUxfUVVFVUVfTUVNIGZvciBET09SQkVMTCBhbmQgTU1JT19SRU1BUCBCT3MKICBk
cm0vYW1ka2ZkOiByZWplY3QgdGhlIHJlbmRlciBmZCBvZiBhbm90aGVyIEdQVSBpbiBBQ1FVSVJF
X1ZNCiAgZHJtL2FtZGtmZDogcmVqZWN0IFZSQU0gb3IgR1RUIHRvZ2V0aGVyIHdpdGggRE9PUkJF
TEwgb3IgTU1JT19SRU1BUAogIGRybS9hbWRrZmQ6IERNQSBtYXAgYW4gTU1JT19SRU1BUCBCTyBv
biBpdHMgb3duIEdQVSB0b28KCiAuLi4vZ3B1L2RybS9hbWQvYW1kZ3B1L2FtZGdwdV9hbWRrZmRf
Z3B1dm0uYyAgfCA0MiArKysrKysrKysrKysrKysrLS0tCiBkcml2ZXJzL2dwdS9kcm0vYW1kL2Ft
ZGtmZC9rZmRfY2hhcmRldi5jICAgICAgfCAyOCArKysrKysrKysrKystCiBkcml2ZXJzL2dwdS9k
cm0vYW1kL2FtZGtmZC9rZmRfcHJvY2Vzcy5jICAgICAgfCAyMiArKysrKystLS0tCiAzIGZpbGVz
IGNoYW5nZWQsIDc4IGluc2VydGlvbnMoKyksIDE0IGRlbGV0aW9ucygtKQoKLS0gCjIuNDMuMAoK
