Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF6F4606A31D
	for <amd-gfx@archiver.kernel.org>; Sun, 13 Dec 2026 01:56:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=PUee6KyN
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 48DFB10EA09;
	Sun, 13 Dec 2026 01:56:07 +0000 (UTC)
Received: from CY7PR03CU001.outbound.protection.outlook.com
 (mail-westcentralusazon11010029.outbound.protection.outlook.com
 [40.93.198.29])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5501E10F09D
 for <amd-gfx@lists.freedesktop.org>; Sun, 13 Dec 2026 01:56:00 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=pDJhijuZ+WE7mEnmRQ10jogAWlpcEB5ZtwQ25noYwpGxHgS/1AAKPzQnNvKt0mzMcanyvEXWLiIsKh2/pG1z2z5tvRmty4KzjH/Q1EgB/i3uI3uQksrjFH9kg+7WaO2q0uEvoYzHKTBYBB+ONeIl+J4siN1xWT+tIdZ3l0xi4tFqPo8Q+9wy2mMVM35yscV+gDpkPMivnrmB/K65sqQq12QhZrRHrSL0YDuVMzx5vfL2BG8S8ApIempWaiBQBMW11OrwD9Axu2rtCNX5vLw4P79Dquclk1uolBFetb/ECLg5kwifp5aJ0BTTQ09LLbUiaNRNWiCPaHQYzaUphdCoHA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=tG6XtrHMgvM3YAzDAxdnQHISXRdiZQHL+V+SBdKoay4=;
 b=fFsP3exDZ5p7M2Bs95md7MYYKVZAooiQUo+9nKnkeFXgmm5MBm0FtWmAsozUPHxkf58LpzqDwQfniQkUNyopSm3sE2Ly9Umf4Y23ay0d1hFeUAVqfRH0w9J0RNgWPsRw4GFJwQm7J0mbHYxdMXyT3CYK5bs/lPgX1PqqaQLxKQ2F/25/P6qmRczIoHucEEyMyxSCsALv5R1QEGKOxSulAZa5cEb53gFrDv9pYCMB6ICAf89rS/BNIatrwkOmm+fvTIJw7Z4SHXjxmzsbV54nlUZceWTHyBByAcGYmft5wC24HLFvMwL6kuAT8Izwkb0iWSWJmQhgNNvv45SMABD5pw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=tG6XtrHMgvM3YAzDAxdnQHISXRdiZQHL+V+SBdKoay4=;
 b=PUee6KyN/tu+UQ2KzvCMmldDC5/UzVIYR9rd2QiDo4nWh44RxxRDIUFN9ZQvNFPZauBG81zjjATNT0cN7PnQCcQ5waNtjGbPG8rQkTzSKDOUe8wqY4KPFMBcuNdUfR4WZlIzc0YOrxpvFUA+cbbagg2q4FWNEnYg2QTahfcn81Y=
Received: from LV2PR12MB903269.namprd12.prod.outlook.com
 (2603:10b6:408:40f::22) by LV2PR12MB5749.namprd12.prod.outlook.com
 (2603:10b6:408:17f::20) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.11; Sun, 13 Dec
 2026 01:55:47 +0000
Received: from LV2PR12MB903269.namprd12.prod.outlook.com
 ([fe80::29c8:652e:e2b0:4dd1]) by LV2PR12MB903269.namprd12.prod.outlook.com
 ([fe80::29c8:652e:e2b0:4dd1%4]) with mapi id 15.21.0688.013; Sun, 13 Dec 2026
 01:55:47 +0000
From: "Vallem, Praneeth" <Praneeth.Vallem@amd.com>
To: "amd-gfx@lists.freedesktop.org" <amd-gfx@lists.freedesktop.org>
CC: "Kuehling, Felix" <Felix.Kuehling@amd.com>, "Deucher, Alexander"
 <Alexander.Deucher@amd.com>, "Koenig, Christian" <Christian.Koenig@amd.com>,
 "Yang, Philip" <Philip.Yang@amd.com>, "Averineni, Sai Ankith"
 <SaiAnkith.Averineni@amd.com>
Subject: [PATCH v3 4/5] drm/amdkfd: reject the render fd of another GPU in
 ACQUIRE_VM
Thread-Topic: [PATCH v3 4/5] drm/amdkfd: reject the render fd of another GPU
 in ACQUIRE_VM
Thread-Index: AQHdiqUSbcYYMTIYrEq0BSYRU4xkEg==
Date: Sun, 13 Dec 2026 01:55:47 +0000
Message-ID: <2c87a45259c4c019b8b2012d7d809c190d926992.1797115442.git.praneeth.vallem@amd.com>
References: <cover.1797115442.git.praneeth.vallem@amd.com>
In-Reply-To: <cover.1797115442.git.praneeth.vallem@amd.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: LV2PR12MB903269:EE_|LV2PR12MB5749:EE_
x-ms-office365-filtering-correlation-id: 88ce8ba5-0413-4e83-abcc-08df58bc34fe
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|366016|23010399003|376014|1800799024|22082099003|18002099003|38070700021|261026121527099003|261026140227099003|261021123027099003|261021121427099003|261022105027099003|261009223027099003|261102123227099003|261028144727099003|10067099003|56012099006|11063799006;
x-microsoft-antispam-message-info: YMM05xHVo1sycihlBfU/53WzCMmi8JB4OlDn/qUrMfjtn+YXbyTuwnFnAVxiq0uxggYn1qJbCcods2jkSf7bA6WaHywsv/KVSCVI6nVJXt+WxitoP7JkVnx+1ARllbUPDNUnXjWxUxBGTh85jyBPus8YZtS5a6uTAuZVm5GRgI8ZjFKeCT1RZ2pVc4bTwNmS639hcZKPbsrRcXS1hqu1srsrbvLZI0GP2X/cpJ+0Ie4OOfBx9ll9xN4+LHSA8/GozWheAh3OcX4ScC+uloHBpfALhIXbRXEBugfrB//1dqOVWcTR4qVYZV5nbIOQfhr0x4AaZl+kOAa8qrsgZttfQMbgeTRM9xho77arB+VX52CvcFpkQhloBkE0EdDklsYjCHv5MFsWeqA18OA9fFFqTOQdoDY8H71QMzQpan2aHq6Gu4T4NyTQNNI7UUAzW2LxnkJQAEmiV5saAqx9sUT1LTwxQ2GXxK+ySO+80Y8WUTdKLX6WugK/ZP0DZos3t3IH7geSkJQJwthj5ilBibxzWIFuh6n9kdCfkWIwB8ceR9wXQyO++u//xnqre+maL6QBG3fvDDTswbvysCn5gmJV009yoI/h2zCqVQW2aU9+Xhcm8FdPXT+tmWE7QTsOmXt4MizNPYJ4oIRfnNd8EJWiL18rK3cM7EOPR5oojlNxipWcJHZiLlfvYdfROKQKvcgxLLr+2/okh0TOvdHOrGj5y5KTPSvux89DABv40UJhKy8=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV2PR12MB903269.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(22082099003)(18002099003)(38070700021)(261026121527099003)(261026140227099003)(261021123027099003)(261021121427099003)(261022105027099003)(261009223027099003)(261102123227099003)(261028144727099003)(10067099003)(56012099006)(11063799006);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?cXF5VW9wVE8wbWFOK2ZETmNPVmgrdzc1OUIvd1lhRFNWcGZBQ0oycDBKYURn?=
 =?utf-8?B?WDR6U2tSRWU0N0p1d0VmMUUrZmpJRkhpSUxidDZTcGU5dnZCTEV2VUc2RWJT?=
 =?utf-8?B?bW5saENBN09jMnhnajRxU1BMbzZMbjVvcnk5ODlLbXc4a0RRL3ArbW1nbjNn?=
 =?utf-8?B?Z3EyWWFsUVBOTmlPUXVWQzBMdjVGSnNtZHdrYlR6Wmd5NlhBN0dHZjZteC9Z?=
 =?utf-8?B?eVd3dWVzdEpzQ1E4OFYxTEFLZ2svNDhBYXJkYzRISXlWMUJWeHNDbU1ROFFJ?=
 =?utf-8?B?SHhnZnNUdDhOajRhdFgyYlNOeGQ0SGY3UFlDdktJY3lZMTRXQ2I2dnBtZ2s2?=
 =?utf-8?B?bFRxeG9xczRYRkJxb2k3YkszL1B5Wi96SVF6Qm9nYVJHblJRckR4eHREa1hw?=
 =?utf-8?B?cnlmY2dmTTlWVHM0WVVvRi9FVURUN05sVm52azNtOFNieUJHOW1YMHlUV28y?=
 =?utf-8?B?Nm5CMDJMU2VxSi9xbGJLUXlBbjJJU2RmUlBlU09RcUE0Q29NUnltcHpPRTF5?=
 =?utf-8?B?ZTBiMUZ6eG9ZaXBBZkMrWkt3d2tOZjFYOTVKRUROdThGTkhhMmF1cU5ZcDQx?=
 =?utf-8?B?TzFYdnRreHRiTjBNSGlTZU0wWFU3K3ZNaWN5ZlF3WWliRzh3eEVjcGFRMHBy?=
 =?utf-8?B?bldkSFpkeXlMMjVWb2NyczZxQy9NNW5ndktmc2hkODR5VjBkVWJrci9ncTRj?=
 =?utf-8?B?TXNqQ3A3NW9kTXZjK3dLb0FaMjZPZ0h6YlFNeWVhYXNlOFpHVDQ5cXlyY29m?=
 =?utf-8?B?ZGFwSGpIQkNJK3lxVGZ2N2lNVXRZbktsZCttU1czeGs3c045S2VINXVRRlB5?=
 =?utf-8?B?SXF2Z2c3a1BHYlpXT21aZktHN1lXZHlnaldPd1luSlBZU3I0Rks4NDVUT0hi?=
 =?utf-8?B?dk5YQXp6MCtYVS8rODhYZGpsM0dYazN6ditMNDNvMllyS3VZZ0FXaXAwK3Zp?=
 =?utf-8?B?dUprNWpMbGF3WkExZkJGdGV3c2d4aXVxVTNuMFo5YzZvck9KYk9sMEtXTU5n?=
 =?utf-8?B?VFoxUkNpUndkQ2ZZWEVNYlo4OW5NWHR5OTdodlkvb24zUFB4Q0Y3akRrZS9T?=
 =?utf-8?B?Sm9YcW0yRkFWeU1PcDVtL2RuTzdJMmtXYjU5eldzSTVoWVMzK1ZXSi8rYzBa?=
 =?utf-8?B?VzBvV1pxUmNqTFBaRGg1NkpCVzRlN0pNQWJsK1prdjRZL1ZQVjZUT3pSMFcv?=
 =?utf-8?B?a2ROM0paTGpUbGJ1d1gzMDZMMjBidDJCRkpIWE9BT0tBNjV3NTUxNVdhS0JX?=
 =?utf-8?B?d016K09uWktuN2dZUzdrSUFHKy9GV1hPMXkra2xxa05vOFBTWEtwMDhZVmR1?=
 =?utf-8?B?aUJidmt5YkNnZ0h5bEZ6Q1dCZHdYUk9vNGM3UnFEb05nOTQxazAwdXhqNnE2?=
 =?utf-8?B?UkVEaENRSGFXU1ZEeGtVaTN1eXZTY0ZVd1d1VEYyWVdIb2c1dXorWThSZEZZ?=
 =?utf-8?B?N2hLWHBnenJRcUFmV2RWUVdLd1E5VFRmTEo3KysxSlBIR1J3QWFBVVEzanh6?=
 =?utf-8?B?bUVDUVdtdWJnMGNCK3pJODNXVGJlSnZibWJaTFRhZHMvU2JOWS9tMGlSWVg5?=
 =?utf-8?B?Z2Vzbk1zVHdtdFRqUEdIdFNHQlRKS3JrZWY4SXpvQ3dUOTAxajA4VWdheTdx?=
 =?utf-8?B?SDZ0UlhCREx6Vi96SlBubGc2NmhZK1praGk0OFdtd2dKWlh6N3NnSnpKTlU5?=
 =?utf-8?B?cmZ1OVdiQTBrVjIyQm9LMUtpUFpyakZCUG9MbXNlbjQ2WmJFQ00xUHEvVUl6?=
 =?utf-8?B?Smx2eTJNRWcyeW1HVFRlTUc3ZXlBaldMc2xYc05oVWlpT25RMzNHLzJkOGM4?=
 =?utf-8?B?ZWpHOWJwazgxRnRRMVN3bmJxMGJZSXdQQ0Z5amc5RFordFc1NktFNlV0N1lw?=
 =?utf-8?B?a3p6bVpuL1dOalB3Ry83czMxVnFJdzhNNWNmazhWbFE2c29JOVpkUnh5QnVy?=
 =?utf-8?B?U05XcS9ITlJwL1JjV1ZoRTVRNGM4RjJFUUNyYmZVVGF5MXBiL08zY0VmYkVi?=
 =?utf-8?B?dXlxaG9vbW0wSm04bE81djFKNFBkUU9NVTVWM1FJUWVMYVBHamUrL2pqalJu?=
 =?utf-8?B?cEhDK01WQmVIODE2dGpTRms3alVSZ0pIdW1Yb2hQRnk0eHhSRGUrS0I2L055?=
 =?utf-8?B?bnY0RmlUT2JtVGhvSnNYRGdYVFgraVNKVS9CV25FMDJLRCtCZFkyK2E1THA2?=
 =?utf-8?B?a29RcHg0aHczNnp5bUhXTWNuWmZyRVhEZDBlVUhXSHZhTlRObHYwWDVZVjli?=
 =?utf-8?B?L1QyZnpIV3dCTG1FU1p1Wm5TbWVObzBZZ0NiVXZvSUJnRXh0NTZWYXFjWWtN?=
 =?utf-8?Q?rvmlWwkPktihkwzN8T?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LV2PR12MB903269.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 88ce8ba5-0413-4e83-abcc-08df58bc34fe
X-MS-Exchange-CrossTenant-originalarrivaltime: 13 Dec 2026 01:55:47.5233 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 2j3d+D4QNSTdUSgP7XITOwcbevfZ2f4RxfP2yDIrGSgskjUU8dJOT6JgiaucH+Cs
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV2PR12MB5749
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
