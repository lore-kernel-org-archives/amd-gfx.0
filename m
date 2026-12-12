Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AC90606A31A
	for <amd-gfx@archiver.kernel.org>; Sat, 12 Dec 2026 21:06:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=zQVTFvqY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8EF2110F0CE;
	Sat, 12 Dec 2026 21:06:48 +0000 (UTC)
Received: from CH4PR04CU002.outbound.protection.outlook.com
 (mail-northcentralusazon11013012.outbound.protection.outlook.com
 [40.107.201.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7833210F0C6
 for <amd-gfx@lists.freedesktop.org>; Sat, 12 Dec 2026 21:06:42 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tyCAEJ1XBgPzDPSwVFxQIo+l16NC/QHRWKJNW86OsUO/nqLmeB2pBC24Gue9xzTAiHS46H6imTr1hkuMhECsgX0gcLSPsAI+yb78IEO1Cgc0QcCM/pNZy8J6lDfWT9A4aQJs0qHzYvA+RotAZkTUNLIxi2pxPFjAfbbeAxlwYzuzxycM/EcKmyt58GVo/Iuzh+93FpPOkhYHWJtnSHKeLZa900ZJCtXNHgSW1R/uZt6E/rX+utAqYod9up2IY2fabPFHQ/fn/xPkTJUyRmbXSUReOnXmbKQnG8a6b3DlttBJIe0xDSkNf1wcc5OpSiKcX+m49pYtmeYqh0hJvFB0hw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cv+6h9XE8Bc2iopxSMdHFJGY8oWEkVaevh2qRGg/+yc=;
 b=azslGHVnNxCgus4EahCdvLUU3puEu1uKtox/1VDf0asaQSTuGdGf80YYgrrXqnQF45qQuYcAmPJ6GX8Xvfqh6Get7fYfDbyORZ0Wmtds2gy0zpy3+Ybxnbey9HX39RSUE1tJ7oQXUp8RHxV5KmCyyUdvAzw2834bSFCiELkV5dFlRoJ73NHuyjXtUgZPhpII1pDSYynEVXNB4wNPSnl/kfB1pNLaQ0Xh21RZlm5ES6uIG1zH5Tv5Z8Aov0oX2NHXR9z5jImJ1ZvMyicabkG+ozJZxv9NsWSX3A1h4Qbf3GDdI/58WQD9eHXZhX4qOl1tI7XeEsefmXa5sr5l4Kd7gg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=cv+6h9XE8Bc2iopxSMdHFJGY8oWEkVaevh2qRGg/+yc=;
 b=zQVTFvqY4s0MLG6l3NmqVschm7l7iEVQsW5GiaoZ49W4r5enA9y4MploOG8PAbvBnnpNgd/HWgrlV5DD3REWdOF/P6JrGVyq2p4kX1pClg/uco1R1nk6ykq3O0IvNR4h850PJ3Nddmc+qWS9ti56hl3RLRh2tqmn6TtMpWLvSyk=
Received: from LV2PR12MB903269.namprd12.prod.outlook.com
 (2603:10b6:408:40f::22) by SJ1PR12MB6099.namprd12.prod.outlook.com
 (2603:10b6:a03:45e::13) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Sat, 12 Dec
 2026 21:06:29 +0000
Received: from LV2PR12MB903269.namprd12.prod.outlook.com
 ([fe80::29c8:652e:e2b0:4dd1]) by LV2PR12MB903269.namprd12.prod.outlook.com
 ([fe80::29c8:652e:e2b0:4dd1%4]) with mapi id 15.21.0688.013; Sat, 12 Dec 2026
 21:06:29 +0000
From: "Vallem, Praneeth" <Praneeth.Vallem@amd.com>
To: "amd-gfx@lists.freedesktop.org" <amd-gfx@lists.freedesktop.org>
CC: "Kuehling, Felix" <Felix.Kuehling@amd.com>, "Deucher, Alexander"
 <Alexander.Deucher@amd.com>, "Koenig, Christian" <Christian.Koenig@amd.com>,
 "Yang, Philip" <Philip.Yang@amd.com>, "Averineni, Sai Ankith"
 <SaiAnkith.Averineni@amd.com>
Subject: [PATCH v2 2/7] drm/amdkfd: reject devices without a VM in the map and
 unmap ioctls
Thread-Topic: [PATCH v2 2/7] drm/amdkfd: reject devices without a VM in the
 map and unmap ioctls
Thread-Index: AQHdinynblHbDXtfbE2LkNRqDLeR9Q==
Date: Sat, 12 Dec 2026 21:06:28 +0000
Message-ID: <f0fc72f3f229ec12e83328a4b6c26a3d55d87cd6.1797109217.git.praneeth.vallem@amd.com>
References: <cover.1797109217.git.praneeth.vallem@amd.com>
In-Reply-To: <cover.1797109217.git.praneeth.vallem@amd.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: LV2PR12MB903269:EE_|SJ1PR12MB6099:EE_
x-ms-office365-filtering-correlation-id: 19436bfd-62ea-4b2b-4525-08df5893cad1
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|376014|1800799024|366016|23010399003|18002099003|22082099003|38070700021|10067099003|56012099006|261028144727099003|261026140227099003|261102123227099003|261021121427099003|261022075727099003|261009223027099003|261022105027099003|11063799006|5023799004;
x-microsoft-antispam-message-info: u9Vqn5ppwaI1u3TE01qyhzdl7b+h96DbTe8tbAVuN+npvU1PcUJ5ROQjCVR6wEzYr1KEGeEKO1RXCwQ4uKhL7yTYnWTyA775+xHmrKxjoLrQUpEyt3hX6ZXs4Kd6I+rvp+1YS+UrNZ1Cx2/W0aSl+mhmzqopRTZ2OAiSZWpWY/C/Gm0UFwgeAEA/vdxMlfd3Q/mYdmv2BqahhLkiDxSOzJzfi/dUndUyUl4FUBCQ8kYg3MKUNj5U2ZCS00JAy47/HgWsmrqZuhjZn9SKSDPXXR7D/t1vMWr02v5FAvHWXmvoFl/djysHn2X2mUvRmh36GWgj3Cxv4XKwydDCYcL8JOlaI/rZwxkQtvvPdPM2FTNskvWm6iVxuawPkPqOojQzHws9ocI2AB1fX2Z6noo86JB5fdf3a427PvReaTt/R7oufTGhPVYNTRV7ncSBc1ZyvuCsiKaX9SRtLzC4Z4HGC6qhocspQW90cfGa22epyL8g+R1CaaYYboGfENwAiea/IKaLnso02Dl+IEkV9Pt76hROY4BU6OQ9eOJcr29WGZrhmXDlDWcl9HRl7A3gJ38BRhPjAfh09U0EXkFUfFa6UMaxpv52UCj7eIXS2pfLrAwYpM7Ukbjuu6qTuuER2sIX/Zw6NxYuqvSWr71MyPEPj5U/eDk8qZ5fq1nvCBnIYH99uG7TlVxP2bJW1Y3ZBTHEZK3l1SJbWby2IOBSuGqbyDqGM9d8c9GxdYER7MYUGAM=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV2PR12MB903269.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(18002099003)(22082099003)(38070700021)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261102123227099003)(261021121427099003)(261022075727099003)(261009223027099003)(261022105027099003)(11063799006)(5023799004);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?M2EwcWFlQmpaVnBQNUFPcUVEMElXTGV6Zm1YMnYwSFJ2bEVCMDFiYThtTGU3?=
 =?utf-8?B?cGlQSm9kSEFWdTNVVUlYYlh4YWFwa2haeTlmSUtXUk9HT0xuamJYZEN1Skty?=
 =?utf-8?B?RlA5c1NkcSt3RnlRa1VTSGllbTdCQnlTb0FzVDdzY3JxQW11eG1uOFpLWStY?=
 =?utf-8?B?bk1JUDYvOFJDd2d4YjdidnF0eFgrcGFNakR2VUZDQzlpeXNQVC9QRlZ2ZTFo?=
 =?utf-8?B?Y2xtMFVsT0N1L1ZnL2hEbS93Mmtid1VNR1FObkVGYVIxVGxqOHZoY3drZHlk?=
 =?utf-8?B?Ni8ySTlMbTNuYkdYVnZKQzh1bVMva0ZIVXdTWndUenpheFZxenRKTG5hRmhq?=
 =?utf-8?B?c09MVDUrNUVKbllHdmpqK0pvc3NodFJpQk1kT2diVjFUcXE2SU4rNVN3ZjIz?=
 =?utf-8?B?RWt3VDRjM1Z4RWNIRmsxbVc3aUlrNXRid0daQVZKaE0yOXlaeHBYYk1QdWc1?=
 =?utf-8?B?UzE2aXFMWHJSYzJyZkRCcndoMjNvVUdJclJTMTU1V00xV1BQWlZnNldFbnNz?=
 =?utf-8?B?TjBCZ2orQ3ZOMHdCU0VMaEpVbUR3ZFIyUnBWc1p6VlJpK093ZGp2dkZ6YjJw?=
 =?utf-8?B?ekV6WVVxb0djVzhCTDF5SGlUVVJYeTZhZVk0eUpxYUlRODNXZjEwVDRHK3Q0?=
 =?utf-8?B?TWdibEQvMmxraHdFVEpLai9mbU1VM1MvWHVETlVSeExCTkJQSDYwL0lQbGZR?=
 =?utf-8?B?VkQ0cnVQMDlCa3hpcFJ3QTJIaFdNSmlSU2hZR2xmaEVpT0hjWGM5TXN5T0NZ?=
 =?utf-8?B?bEEvZnR6Tm85T1ZhSFVXMUNzRHlKa3JIMElvU3RRV0liS3BvQmc5aS9kbWx1?=
 =?utf-8?B?NXpKTlQvcFZjcHdmTDdEcXEybm9qV2xJbk1nUHRhUERLVjhiN25GR3Zqak1R?=
 =?utf-8?B?R01QVjIzcllIQlBVSmlQcXl3STRoTFV5bEtyYlZCYnlyelVBbVBodlJWNTU0?=
 =?utf-8?B?ckozejlQYzBYRFljYmlkVFFuMlBkUG1VUXAvczNoektEMWFEaUp3aGxjeENX?=
 =?utf-8?B?TWJsSFM0WXJ5UE9oTzIyNy9ENTJURXNjQVhoVEMrajdtQUhJMS9pUlF6SHlH?=
 =?utf-8?B?M0NwVWVmNUloVkVFbkRPNDdzRUd5VkxLemVjdEZidHlEMjRQRzFPcEY3N0dU?=
 =?utf-8?B?bVBoZ2ZGVE0raFQ3UHVDV0RNaU9mOE1xeFJkNFFVNHMwNnVjOEttL1UyQWFU?=
 =?utf-8?B?eDFkM0ZxYnh0WUhMc2lHLzlIcTlKRUcvb20xcS95UXFCdWhUNVQ1UFNyY3Rm?=
 =?utf-8?B?c29qNVp3ZEFrMDZxSC8rKzRHbFNWU3Z5YlJ1aVFGV3RTUXhOd25qeGZqeGIz?=
 =?utf-8?B?OHB6Uk1Jci9keHMvZTRaaE14YmJleEN1SDJLOEZpSXoyVytOS2pEM0JtajlE?=
 =?utf-8?B?SXVzQkF2OGxyT3R1K1ZDbVVkQ3dJcmU3SzhlK0thc2R2MmpRMkdmbm4rWVdD?=
 =?utf-8?B?U0lJbUNodDIxTVQxM1dFMU5DWk0wUXhKbXhxVXN5VjArKzUvSjZHRWlNak45?=
 =?utf-8?B?Yjh6NFp4cHNPTXBRUWZkV1FDNEljQWNqM1NleDJ0dW15d1BGbHhwKzVVcjVp?=
 =?utf-8?B?ZURlYXNvM0JVMUUvenFRUlNEMmpsZDdYUllWNFgzL0JQcDBxRTlqeWN2N0dF?=
 =?utf-8?B?L243N2s3TWhPUFg1UWpRSzRybzJobXZkN0FQR0IyNjYyRCtxN0ptUG1wbjE5?=
 =?utf-8?B?TUtyRmxtaWdncEVVdDVyaXNTbFQ1Zi9sWlpnais3MnFzclE2emIvRjJSdHE4?=
 =?utf-8?B?MERZbTVvUjB0OHZZTWlLYzJpMm5wbkt0ei9aOTJrRFloN3AzdTVpWmN3V0Vn?=
 =?utf-8?B?SkVUd0RkY05nNkU2aE1Kd3NGTnZhaEt4UXJOSlFiTndrbUVGbXo0QVNHdWdq?=
 =?utf-8?B?MHhKVVlCa2xUVHozVFd1OGFzNlJ3SlhFTkg2ejJHeVo5NTQ0R0s0OG1IMEda?=
 =?utf-8?B?eGl1OC8yZ1c3ZnVaaXNVTFhHVW14T21sejdhMGxJcndZbEdCZmpscGVzV0Y1?=
 =?utf-8?B?VDF4TG5DaUxFVS83dXhCdVdQNmc5VElIa25FUWxCV1ZqaHovQ212ZTNrcW1z?=
 =?utf-8?B?V2RjejlqdGZ2aFN0cDE0OGdMelBlM3B3bUd3eG9OY2k0akhyd0NxNWE3Wm9P?=
 =?utf-8?B?NVBEeEY3Mnk1b0ZYU1VQSEE0NUNsU1RNU2VDYzUyUHpnZmJ0Sjd0bkdqc2JM?=
 =?utf-8?B?a1VDMU5ZMTBDblhHWnR5MjlTRjhsWk1sNVlua3VQeDRHeEpmQ29SeDE2aG9t?=
 =?utf-8?B?L2x6bFhHR0MvNkFBKzlvajRzS2IvYndRK1RUL3R4Y2k1Yk9FU0FETE5BOWty?=
 =?utf-8?Q?CvRMl0+EEiMvp9xQ3q?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LV2PR12MB903269.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 19436bfd-62ea-4b2b-4525-08df5893cad1
X-MS-Exchange-CrossTenant-originalarrivaltime: 12 Dec 2026 21:06:28.6011 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: UkiEpm/Tur0j3Ms7WnEWyDKW5SBaOQqPCyJS2D1ef77O6MzNYa/QrE29iQwFe/Fz
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ1PR12MB6099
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

QSBwcm9jZXNzIGhhcyBhIHByb2Nlc3MtZGV2aWNlIGZvciBldmVyeSBHUFUgaXQgY2FuIHNlZSwg
YnV0IHRoYXQKZGV2aWNlJ3MgZHJtX3ByaXYgc3RheXMgTlVMTCB1bnRpbCB0aGUgcHJvY2VzcyBj
YWxscwpBTURLRkRfSU9DX0FDUVVJUkVfVk0gb24gaXQuIGtmZF9pb2N0bF9tYXBfbWVtb3J5X3Rv
X2dwdSgpIGFuZAprZmRfaW9jdGxfdW5tYXBfbWVtb3J5X2Zyb21fZ3B1KCkgb25seSBjaGVjayB0
aGF0IGVhY2ggZGV2aWNlIElECnJlc29sdmVzLCBhbmQgdGhlbiB1c2UgZHJtX3ByaXY6CgotIHRo
ZSB1bm1hcCBsb29wIHBhc3NlcyBpdCB0byBhbWRncHVfYW1ka2ZkX2dwdXZtX3VubWFwX21lbW9y
eV9mcm9tX2dwdSgpCiAgd2l0aG91dCBiaW5kaW5nIHRoZSBkZXZpY2UsIHNvIG5vdGhpbmcgY2hl
Y2tzIGZvciBhIFZNOwotIHRoZSBtYXAgbG9vcCBiaW5kcyB0aGUgZGV2aWNlLCBhbmQga2ZkX2Jp
bmRfcHJvY2Vzc190b19kZXZpY2UoKQogIHJldHVybnMgLUVOT0RFViB3aXRob3V0IGEgVk0sIGJ1
dCBvbmx5IGZvciB0aGUgZW50cmllcyBhdCBvciBhZnRlcgogIG5fc3VjY2Vzcy4gVGhlIFRMQiBm
bHVzaCBhZnRlciB0aGUgbG9vcCBjYWxscyBrZmRfZmx1c2hfdGxiKCkgb24gZXZlcnkKICBlbnRy
eSwgYW5kIHRoYXQgZGVyZWZlcmVuY2VzIGRybV9wcml2X3RvX3ZtKGRybV9wcml2KS4KCkFueSBw
cm9jZXNzIHRoYXQgY2FuIG9wZW4gL2Rldi9rZmQgY2FuIG9vcHMgdGhlIGtlcm5lbCB0aGlzIHdh
eS4gQQpyZXByb2R1Y2VyIHRoYXQgYWxsb2NhdGVzIGEgYnVmZmVyIG9uIG9uZSBHUFUgYW5kIHBh
c3NlcyB0aGUgSUQgb2YgYQpzZWNvbmQgR1BVLCBvbiB3aGljaCBpdCBuZXZlciBhY3F1aXJlZCBh
IFZNLCBnaXZlcyBmb3IgVU5NQVAgd2l0aApuX3N1Y2Nlc3MgPSAwOgoKICBCVUc6IGtlcm5lbCBO
VUxMIHBvaW50ZXIgZGVyZWZlcmVuY2UsIGFkZHJlc3M6IDAwMDAwMDAwMDAwMDAwODgKICBSSVA6
IDAwMTA6YW1kZ3B1X2FtZGtmZF9ncHV2bV91bm1hcF9tZW1vcnlfZnJvbV9ncHUrMHgxYS8weDE3
MCBbYW1kZ3B1XQoKYW5kIGZvciBNQVAgd2l0aCBuX2RldmljZXMgPSBuX3N1Y2Nlc3MgPSAxOgoK
ICBCVUc6IGtlcm5lbCBOVUxMIHBvaW50ZXIgZGVyZWZlcmVuY2UsIGFkZHJlc3M6IDAwMDAwMDAw
MDAwMDAwODgKICBSSVA6IDAwMTA6a2ZkX2lvY3RsX21hcF9tZW1vcnlfdG9fZ3B1KzB4Mjg2LzB4
MzcwIFthbWRncHVdCgpGYWlsIGJvdGggY2FsbHMgd2l0aCAtRU5PREVWIHdoZW4gYSBkZXZpY2Ug
aW4gdGhlIGFycmF5IGhhcyBubyBWTSwgaW4KdGhlIGxvb3AgdGhhdCBhbHJlYWR5IGxvb2tzIHVw
IGV2ZXJ5IElELiBUaGF0IGlzIHdoYXQgTUFQIGFscmVhZHkKcmV0dXJucyBmb3Igc3VjaCBhIGRl
dmljZSBhdCBvciBhZnRlciBuX3N1Y2Nlc3MsIHNvIGJvdGggaW9jdGxzIG5vdwpyZXBvcnQgaXQg
dGhlIHNhbWUgd2F5IHdoZXJldmVyIGl0IGlzIGluIHRoZSBhcnJheS4KCkZpeGVzOiA1ZWM3ZTAy
ODU0YjMgKCJkcm0vYW1ka2ZkOiBBZGQgaW9jdGxzIGZvciBHUFVWTSBtZW1vcnkgbWFuYWdlbWVu
dCIpCkZpeGVzOiBiZmZhOTFkYWRmNTkgKCJkcm0vYW1ka2ZkOiBzdGFydCB1c2luZyB0bGJfc2Vx
IGZyb20gdGhlIFZNIHN1YnN5c3RlbSIpCkNvLWRldmVsb3BlZC1ieTogU2FpIEFua2l0aCBBdmVy
aW5lbmkgPFNhaUFua2l0aC5BdmVyaW5lbmlAYW1kLmNvbT4KU2lnbmVkLW9mZi1ieTogU2FpIEFu
a2l0aCBBdmVyaW5lbmkgPFNhaUFua2l0aC5BdmVyaW5lbmlAYW1kLmNvbT4KU2lnbmVkLW9mZi1i
eTogUHJhbmVldGggVmFsbGVtIDxwcmFuZWV0aC52YWxsZW1AYW1kLmNvbT4KLS0tCiBkcml2ZXJz
L2dwdS9kcm0vYW1kL2FtZGtmZC9rZmRfY2hhcmRldi5jIHwgMTIgKysrKysrKysrKysrCiAxIGZp
bGUgY2hhbmdlZCwgMTIgaW5zZXJ0aW9ucygrKQoKZGlmZiAtLWdpdCBhL2RyaXZlcnMvZ3B1L2Ry
bS9hbWQvYW1ka2ZkL2tmZF9jaGFyZGV2LmMgYi9kcml2ZXJzL2dwdS9kcm0vYW1kL2FtZGtmZC9r
ZmRfY2hhcmRldi5jCmluZGV4IGI2MTZlOGM2N2U0Zi4uOTE5NjIzMzEzZjYxIDEwMDY0NAotLS0g
YS9kcml2ZXJzL2dwdS9kcm0vYW1kL2FtZGtmZC9rZmRfY2hhcmRldi5jCisrKyBiL2RyaXZlcnMv
Z3B1L2RybS9hbWQvYW1ka2ZkL2tmZF9jaGFyZGV2LmMKQEAgLTEzODcsNiArMTM4NywxMiBAQCBz
dGF0aWMgaW50IGtmZF9pb2N0bF9tYXBfbWVtb3J5X3RvX2dwdShzdHJ1Y3QgZmlsZSAqZmlsZXAs
CiAJCQllcnIgPSAtRUlOVkFMOwogCQkJZ290byBnZXRfbWVtX29ial9mcm9tX2hhbmRsZV9mYWls
ZWQ7CiAJCX0KKwkJLyogVGhlIFRMQiBmbHVzaCBiZWxvdyB1c2VzIHRoZSBWTSBvZiBldmVyeSBk
ZXZpY2UgaW4gdGhlIGFycmF5ICovCisJCWlmICghcGVlcl9wZGQtPmRybV9wcml2KSB7CisJCQlw
cl9kZWJ1ZygiR1BVIDB4JXggaGFzIG5vIFZNIGFjcXVpcmVkXG4iLCBkZXZpY2VzX2FycltpXSk7
CisJCQllcnIgPSAtRU5PREVWOworCQkJZ290byBnZXRfbWVtX29ial9mcm9tX2hhbmRsZV9mYWls
ZWQ7CisJCX0KIAkJLyoKIAkJICogVGhlIFRMQiBmbHVzaCBiZWxvdyB3YWxrcyB0aGUgd2hvbGUg
YXJyYXksIHNvIGV2ZXJ5IElEIGlzCiAJCSAqIGNoZWNrZWQuIFRoZSBmaXJzdCBuX3N1Y2Nlc3Mg
d2VyZSBtYXBwZWQgYnkgYW4gZWFybGllciBjYWxsLgpAQCAtMTQ5Myw2ICsxNDk5LDEyIEBAIHN0
YXRpYyBpbnQga2ZkX2lvY3RsX3VubWFwX21lbW9yeV9mcm9tX2dwdShzdHJ1Y3QgZmlsZSAqZmls
ZXAsCiAJCQllcnIgPSAtRUlOVkFMOwogCQkJZ290byBnZXRfbWVtX29ial9mcm9tX2hhbmRsZV9m
YWlsZWQ7CiAJCX0KKwkJLyogTm90aGluZyBjYW4gYmUgbWFwcGVkIG9uIGEgZGV2aWNlIHdpdGhv
dXQgYSBWTSAqLworCQlpZiAoIXBlZXJfcGRkLT5kcm1fcHJpdikgeworCQkJcHJfZGVidWcoIkdQ
VSAweCV4IGhhcyBubyBWTSBhY3F1aXJlZFxuIiwgZGV2aWNlc19hcnJbaV0pOworCQkJZXJyID0g
LUVOT0RFVjsKKwkJCWdvdG8gZ2V0X21lbV9vYmpfZnJvbV9oYW5kbGVfZmFpbGVkOworCQl9CiAJ
CS8qCiAJCSAqIFRoZSBUTEIgZmx1c2ggYmVsb3cgd2Fsa3MgdGhlIHdob2xlIGFycmF5LCBzbyBl
dmVyeSBJRCBpcwogCQkgKiBjaGVja2VkLiBUaGUgZmlyc3Qgbl9zdWNjZXNzIHdlcmUgdW5tYXBw
ZWQgYnkgYW4gZWFybGllciBjYWxsLgotLSAKMi40My4wCgo=
