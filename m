Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3419606A31A
	for <amd-gfx@archiver.kernel.org>; Sat, 12 Dec 2026 21:06:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=POZo8XoF
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7EFC410F0C9;
	Sat, 12 Dec 2026 21:06:45 +0000 (UTC)
Received: from CH4PR04CU002.outbound.protection.outlook.com
 (mail-northcentralusazon11013012.outbound.protection.outlook.com
 [40.107.201.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3C9FB10F0C6
 for <amd-gfx@lists.freedesktop.org>; Sat, 12 Dec 2026 21:06:37 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=bUpiPETG4q0mZRFUDFFXBX3ArtYQTL+lokT5gIZhuCLOvQcaYvmbzpR85o/1jG5IbK35dO52Qd7I0lceITrstwictdV99yolDPlXH10OgNX5Cw9xbC65a93TIacymuw1b0IhTje8irFEXajK//hdyUlxhaEDbmi7d04H3ikvQJIVR3KEXwWH4WxUMgMc/TQuGblxjNITYBHwvhgzdOn0zbWBThPD6CVo5Er3pu/bze3oUXDRqsEBII2lY/xQZ+SrSnSj1sIk6b5OxaNJMR1qMVDdPRxl4e68clFDdpIL6Fk9oPUfPfXKwtki4z8pH1VMOLqFJurEcI3ZLZkgVX5rYg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=iFO+2S0eHwxuq+yAJx8iCwFQcsNuTLeOS0bkrpMUe5I=;
 b=slYTSWqsapZp2THr8D2Uoma9auzFlA+Afa9YDLmt8OIi40Dk5P6IaQwDdCErTlPckRKwj/ULTKQxaGSPyeqER+fbPDDILOV3QIdfsgy95//JS0B6YG6cgl+c1zsXcbtSSKoytct/agZrf6sjeaMU6MOZAwnjaF6smE06KOabaRX2AqevjZRyQQOMU+Y5A5W+XpxszgN16U7w/wyDhx4iE0HlayQjjScVK3pEXJtyPeVGsdIUjtODqqsEJm9J+4kfGUr6TGgIIvoDjqgn6UUXkyt2KI174s3ZbnI1WhzgZZakCQQ743U6hvyNoyHba/Oz0lsz4v1mT0wpsB0rJ7j42w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=iFO+2S0eHwxuq+yAJx8iCwFQcsNuTLeOS0bkrpMUe5I=;
 b=POZo8XoF0uEnt9yPRu3cFK9hDm+CzlWzOt9f+FEqKybdKtFfWdlmMU/DxdLyklwLlpsE+RVISuiPzbPDeoJCEraDglLumj9DUiC7a+J2My7DN2gGin6NHA+5wHqrnwighMOI2Dqwwtqd7Z4Jgi/oV49KTuryBYEjxkE73+PMSa4=
Received: from LV2PR12MB903269.namprd12.prod.outlook.com
 (2603:10b6:408:40f::22) by SJ1PR12MB6099.namprd12.prod.outlook.com
 (2603:10b6:a03:45e::13) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Sat, 12 Dec
 2026 21:06:29 +0000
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
Subject: [PATCH v2 1/7] drm/amdkfd: check every device ID in the map and unmap
 ioctls
Thread-Topic: [PATCH v2 1/7] drm/amdkfd: check every device ID in the map and
 unmap ioctls
Thread-Index: AQHdinynck+BRlz5Z0mw5XbK6vanrA==
Date: Sat, 12 Dec 2026 21:06:28 +0000
Message-ID: <c8af13f516ab7df079d106b6ebdcff49dd55717b.1797109217.git.praneeth.vallem@amd.com>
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
x-ms-office365-filtering-correlation-id: 8f4aa95a-c951-47c5-35a0-08df5893ca36
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|376014|1800799024|366016|23010399003|18002099003|22082099003|38070700021|10067099003|56012099006|261026121527099003|261028144727099003|261026140227099003|261102123227099003|261021123027099003|261021121427099003|261021135927099003|261022075727099003|261009223027099003|261022105027099003|11063799006|5023799004;
x-microsoft-antispam-message-info: T+HmtFekS9D/NIVyZvWqIKhmTIrryr+UJs8PCj/Hh8LMz/oQiFZ2NlxmS00TR/l6zFPzca/sAL0QTUh9/iktN/ntKu0i4WdH/yYzgnsTN0Z3z9XAKlccDm1WX0H4OKv38VbArfehMmgTPLF9KC6YBMJ6mdvmqDBF0FbE47Sa1tSmscKAeod6v+e42d+p6sqy8MjCoKVOqw9bdv16tvXwL/KxCpNKnWIr6vs8lvQPjBTmWjLKPxRHBMRGSlYkL2HOugDp3erdaePs6f2Npr7ox9ejv1X6MaVAyzmv8o+tDngvUT//v73JXNR9bnepQ8pKbs3pCnApzotK4NKDeFYply2sSjihfwQgv81U16DWxGZruiySZzTlRtimoffrjTthLra8HWXB27BIQDxRmL7z3MDBIgEXCENUiyGgXQlXxgkJed8LsJl9jP/6Y9bdlW1cmq8axZ4BR3/+qBeHrPgHXZUS8S74tOGQF/FJroReyIc+/nC6QhkYGGPMV/JXs1NNBSqv63sMoj6TpMMYvVicPZud1/CKZYy31klhYaOZKonT2ww6C3Hbs22n5vAVzgZjaKBYN65Nx/dFrbBIJj5lic5DvElLiFQrSfD2Mckb2i1XzkxGEx6o7g7cMkyisek+HZQZ4cwRN1fxYRuq3tchO8ei9FP21PZdBGdxwb7cTyfgvCDqpfZ2ezQ8IuDcdFHzmVEZDAC8SPW0eStJfSUjlS/xTdYiEPz/qPFpPXnND2U=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV2PR12MB903269.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(18002099003)(22082099003)(38070700021)(10067099003)(56012099006)(261026121527099003)(261028144727099003)(261026140227099003)(261102123227099003)(261021123027099003)(261021121427099003)(261021135927099003)(261022075727099003)(261009223027099003)(261022105027099003)(11063799006)(5023799004);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?eURuTm9vbm5xNUY0Uml6aklJb2d2K0syd28yTEdGN2M3SEwxN0FqSE85eHVs?=
 =?utf-8?B?bjNGeWFWMFJzLzNXd3FKdFFLN2hzOTJvUUhCYjAzalFvRUlUQk9qU3VDZENJ?=
 =?utf-8?B?ZFR1dHQwempUemhSWFhUbzgwZzZ2cWNzQnFUVlZnV2RQSzVoUXpYWUNEWHIw?=
 =?utf-8?B?aGhzMXV0VHI4c292alJ3RjEwZlpXcERFMGhoNTl5dW5ZckNpUFB2UzdpU1lz?=
 =?utf-8?B?UGQ4R2FtdGI5RDZMNUg1VzU0TFA0MmpDT243aFZ6VTBEdXJTcTk1YktCZDM4?=
 =?utf-8?B?Z0pLMmtsZTZsTFJpNGhMemkvdVRwMUQ0MzJIWWdlbkNJbFZ5ZzNHdnNERmMv?=
 =?utf-8?B?Tng5YmlpNmNkMGhEQ2lnaVNFWG54OWdNcW5YbTlGeGkxWVdjZkh5MWNwR2Nw?=
 =?utf-8?B?R0g2azBrM2FVYi9DYTVDb3dGQk94VVBMV29sa09ER2RlNEFDMEZKbFpidmhl?=
 =?utf-8?B?d0VVSTJSYUlvQUxsZ0ljSDdteHNrTlM2dDlIUDMzN1ZSbDJPUWJHd3gvWHpt?=
 =?utf-8?B?MkJzUUtuQit0N1h0ZmVLdWZaNXp3YUl0SDdTZW05TW9xZmpTaTgraldqeXd2?=
 =?utf-8?B?Nko5ck12SW1MMkdtTEVqVWtBWDk2TVpLOW1FUEhhcnlDekZ3MkUxQ2wySElQ?=
 =?utf-8?B?Z3FmMGVzMkE0QUloY0NGRi9pUi9WNnFaSGFoSzdDWXFOTXNjNjN1NGdaOFAx?=
 =?utf-8?B?TWN4NWhMUXpySXVFOHFVcGtZV20vMDV1VnNJQnVoZm83LzFtRHNUVjVFZHZP?=
 =?utf-8?B?OEFEVDdXa3NQQkp6QXVESk9sc05jVXFYdVZ5MmRJSG1iTlNPSFJRZ29sNk9s?=
 =?utf-8?B?U0t2V2xCdjBFM01LV3dMRkJUOElRMGFTKzJtYmR3UWlQMDgyclRDd1NoMktu?=
 =?utf-8?B?OGZJbVIyMC9FWkt4VmJUOXRNZDlYdUJuMHlrNHR6QUxRd1h5enBMc0dlUmVK?=
 =?utf-8?B?b2UzUTdjejh6L29kbXJwTXdIM2Vock5zOFl0M3N5T2Z6dUNDRWxBMDNMM2JI?=
 =?utf-8?B?WnpVZ0ZGNTM1SFMwTjhxc1VTRzVvQWoxdGN3UWFueEJTbU9RVVYvRnBlMDR3?=
 =?utf-8?B?WE8rYWt0OGtpbG1BTFI1M3NqTERsdjRTajBDaG1LMzY4Y0dvRGNKZTF3TVJz?=
 =?utf-8?B?cVl5Umk4NWk5cCtBck51UkVwOG9GWmhIeXJFLy9VQ3ZLYkdVSG53ekxieXJM?=
 =?utf-8?B?d25SRURCL2ROcVhKSFZVbDZpdkdxWVY4c2U0OUxXdC9iVXJIdkJFR0x5Zjll?=
 =?utf-8?B?RXlBWXpGTm9wTDVLZVRhZHhtbUcvU1dSRjJQNXFKTU9pKzdlcXlzZmdXbGFF?=
 =?utf-8?B?NThGUkFGaUtnemhJU2lEWFJKd3VwSEg1em1KeVFUbjdtSWFHS3dadWEwdTh1?=
 =?utf-8?B?VEJXM3ErZWFPaWIwcGNlcllRMitOWUtvVGpnd1RPVGZXMHhqY2p3TVpsTVFU?=
 =?utf-8?B?K3lLSUZ2Sk4zaUtjZVU5dm1vUXpkUnVjeTB0MmRVeEg5aVpVdmVTVzNXeEIx?=
 =?utf-8?B?V1lyK05idUdwdnFTbTVEc0l2bllRSGRQMWtPMUhSY2FodHdpQUlJNiswZjFp?=
 =?utf-8?B?d0NDQllzb0dHVkw5SXpZOGhZK09OVHN3YlAxb1ltanpBdU9CZWk5ZGYvVFZx?=
 =?utf-8?B?bzZ4TkM1N0U1WG54aVA0QzdhRFRPc0VmSXJpTjhGWXBqSGlkVytZY0VsMmZ0?=
 =?utf-8?B?ZmRpVHB0YTJBdDQzWGxHemVHYjJncTBzdWUyOXdSdnBCN1VNZm1ZYis1VG10?=
 =?utf-8?B?VXVyaUEzakVkS0JQcnpUR0wrMThpU2xzMkNWMWZhZStOUFdqbEZFdUJTVlRv?=
 =?utf-8?B?aTJjcFMwaTNpNHBEemU3ZXgvTVR2V2xxWFU1UVlUV09ydkNRblk3UE5HUlNm?=
 =?utf-8?B?bEdndHE2emlPSDdpQ3hlajRmVlBsOWFzSWpmSWtDSytydnNsM010eTZuM0dW?=
 =?utf-8?B?RUtsbkJ5dHF5dG95dWloSnR4TnovSzlmcUtUN0s4aDRDU2NBQ1dVUGdzVXdU?=
 =?utf-8?B?TWg5Rk9YVXRFeG1wTzE5czlsVHA5Vjl6WmNkemtYTWZXUUNWREhhNmpweGRW?=
 =?utf-8?B?cHJ6bUZOeTNWelBrOGd0UXNQZ2k5WnJPWWNPb0pMTjZ5YzRKdW9kNnhnc1dm?=
 =?utf-8?B?QlVRRmRHMEJ3UUZBdGUwZndCNGxWTDBWSTRsTWlOU2Q2alg4STl1QlR6ajZT?=
 =?utf-8?B?MUZjRjNuQ01SMnlYVzJFY3R3Q2JRMGhWMHJZY1Z1QlZoZ1cxNkpZeUJzcHBS?=
 =?utf-8?B?MGU1TzVEWDBIS3lPazdBRkdrb0NLcUU3TFlSRnpWM2NsTEVIR0hyOXpKbVNi?=
 =?utf-8?Q?Kx2DpRgHw3gylELODY?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LV2PR12MB903269.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8f4aa95a-c951-47c5-35a0-08df5893ca36
X-MS-Exchange-CrossTenant-originalarrivaltime: 12 Dec 2026 21:06:28.2994 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: XBHgB1xxipwAK70PBkpxbOxa1uG6k4zIY0UgM/OKdAWmdNERMHsfmCPpxtQOTg0j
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

a2ZkX2lvY3RsX21hcF9tZW1vcnlfdG9fZ3B1KCkgYW5kIGtmZF9pb2N0bF91bm1hcF9tZW1vcnlf
ZnJvbV9ncHUoKSB0YWtlCmFuIGFycmF5IG9mIGRldmljZSBJRHMgYW5kIGFuIG5fc3VjY2VzcyBj
b3VudCwgc28gdGhhdCBhIGNhbGwgdGhhdCB3YXMKaW50ZXJydXB0ZWQgYWZ0ZXIgc29tZSBvZiB0
aGUgZGV2aWNlcyBjYW4gYmUgcmVzdGFydGVkLiBUaGUgbWFwL3VubWFwCmxvb3Agc3RhcnRzIGF0
IG5fc3VjY2VzcyBhbmQgaXMgdGhlIG9ubHkgcGxhY2UgdGhhdCBsb29rcyB0aGUgSURzIHVwLApi
dXQgdGhlIFRMQiBmbHVzaCBsb29wIGFmdGVyIGl0IHdhbGtzIHRoZSB3aG9sZSBhcnJheSBhbmQg
ZXhwZWN0cyBldmVyeQpJRCB0byByZXNvbHZlLiBXaXRoIG5fc3VjY2VzcyA9PSBuX2RldmljZXMg
dGhlIGZpcnN0IGxvb3AgZG9lcyBub3RoaW5nLAphbiB1bmtub3duIElEIGluIHRoZSBhcnJheSBy
ZWFjaGVzIFdBUk5fT05fT05DRSghcGVlcl9wZGQpIGluIHRoZSBmbHVzaApsb29wLCBhbmQgdGhl
IGlvY3RsIHJldHVybnMgMC4gQW55IHByb2Nlc3MgdGhhdCBjYW4gb3BlbiAvZGV2L2tmZCBjYW4g
ZG8KdGhpcywgYW5kIHdpdGggcGFuaWNfb25fd2Fybj0xIGl0IHRha2VzIHRoZSBtYWNoaW5lIGRv
d24uIEEgcmVwcm9kdWNlcgp0aGF0IGNhbGxzIE1BUCB3aXRoIGEgdmFsaWQgYnVmZmVyIGhhbmRs
ZSwgbl9kZXZpY2VzID0gbl9zdWNjZXNzID0gMiBhbmQKYW4gdW5rbm93biBkZXZpY2UgSUQgZ2l2
ZXM6CgogIFdBUk5JTkc6IGRyaXZlcnMvZ3B1L2RybS9hbWQvYW1kZ3B1Ly4uL2FtZGtmZC9rZmRf
Y2hhcmRldi5jOjE0MjAKICAgICAgICAgICBhdCBrZmRfaW9jdGxfbWFwX21lbW9yeV90b19ncHUr
MHgzNDcvMHgzNTAgW2FtZGdwdV0KICBSSVA6IDAwMTA6a2ZkX2lvY3RsX21hcF9tZW1vcnlfdG9f
Z3B1KzB4MzQ3LzB4MzUwIFthbWRncHVdCiAgQ2FsbCBUcmFjZToKICAga2ZkX2lvY3RsKzB4NDcz
LzB4NGMwIFthbWRncHVdCiAgIF9feDY0X3N5c19pb2N0bCsweDkxLzB4ZTAKICAgZG9fc3lzY2Fs
bF82NCsweGY5LzB4NTQwCiAgIGVudHJ5X1NZU0NBTExfNjRfYWZ0ZXJfaHdmcmFtZSsweDc3LzB4
N2YKClVOTUFQIGhpdHMgdGhlIHNhbWUgV0FSTiBpbiBrZmRfaW9jdGxfdW5tYXBfbWVtb3J5X2Zy
b21fZ3B1KCkuCgpMb29rIHVwIGV2ZXJ5IElEIGluIHRoZSBtYXAvdW5tYXAgbG9vcCBhbmQgc2tp
cCBvbmx5IHRoZSBtYXAvdW5tYXAKaXRzZWxmIGZvciB0aGUgZmlyc3Qgbl9zdWNjZXNzIGVudHJp
ZXMuIEFuIHVua25vd24gSUQgYW55d2hlcmUgaW4gdGhlCmFycmF5IG5vdyBmYWlscyB0aGUgY2Fs
bCB3aXRoIC1FSU5WQUwsIGFzIGl0IGFscmVhZHkgZGlkIGF0IG9yIGFmdGVyCm5fc3VjY2Vzcywg
YW5kIHRoZSBmbHVzaCBsb29wIG9ubHkgc2VlcyBJRHMgdGhhdCByZXNvbHZlLgoKRml4ZXM6IDVl
YzdlMDI4NTRiMyAoImRybS9hbWRrZmQ6IEFkZCBpb2N0bHMgZm9yIEdQVVZNIG1lbW9yeSBtYW5h
Z2VtZW50IikKRml4ZXM6IDYyNjgwM2QxZjIxNyAoIlJldmVydCAiUmV2ZXJ0ICJkcm0vYW1ka2Zk
OiBBZGQgbWVtb3J5IHN5bmMgYmVmb3JlIFRMQiBmbHVzaCBvbiB1bm1hcCIiIikKQ28tZGV2ZWxv
cGVkLWJ5OiBTYWkgQW5raXRoIEF2ZXJpbmVuaSA8U2FpQW5raXRoLkF2ZXJpbmVuaUBhbWQuY29t
PgpTaWduZWQtb2ZmLWJ5OiBTYWkgQW5raXRoIEF2ZXJpbmVuaSA8U2FpQW5raXRoLkF2ZXJpbmVu
aUBhbWQuY29tPgpTaWduZWQtb2ZmLWJ5OiBQcmFuZWV0aCBWYWxsZW0gPHByYW5lZXRoLnZhbGxl
bUBhbWQuY29tPgotLS0KIGRyaXZlcnMvZ3B1L2RybS9hbWQvYW1ka2ZkL2tmZF9jaGFyZGV2LmMg
fCAxNiArKysrKysrKysrKysrKy0tCiAxIGZpbGUgY2hhbmdlZCwgMTQgaW5zZXJ0aW9ucygrKSwg
MiBkZWxldGlvbnMoLSkKCmRpZmYgLS1naXQgYS9kcml2ZXJzL2dwdS9kcm0vYW1kL2FtZGtmZC9r
ZmRfY2hhcmRldi5jIGIvZHJpdmVycy9ncHUvZHJtL2FtZC9hbWRrZmQva2ZkX2NoYXJkZXYuYwpp
bmRleCAyZDRkMDViNjAxZGQuLmI2MTZlOGM2N2U0ZiAxMDA2NDQKLS0tIGEvZHJpdmVycy9ncHUv
ZHJtL2FtZC9hbWRrZmQva2ZkX2NoYXJkZXYuYworKysgYi9kcml2ZXJzL2dwdS9kcm0vYW1kL2Ft
ZGtmZC9rZmRfY2hhcmRldi5jCkBAIC0xMzc5LDcgKzEzNzksNyBAQCBzdGF0aWMgaW50IGtmZF9p
b2N0bF9tYXBfbWVtb3J5X3RvX2dwdShzdHJ1Y3QgZmlsZSAqZmlsZXAsCiAJCWdvdG8gZ2V0X21l
bV9vYmpfZnJvbV9oYW5kbGVfZmFpbGVkOwogCX0KIAotCWZvciAoaSA9IGFyZ3MtPm5fc3VjY2Vz
czsgaSA8IGFyZ3MtPm5fZGV2aWNlczsgaSsrKSB7CisJZm9yIChpID0gMDsgaSA8IGFyZ3MtPm5f
ZGV2aWNlczsgaSsrKSB7CiAJCXBlZXJfcGRkID0ga2ZkX3Byb2Nlc3NfZGV2aWNlX2RhdGFfYnlf
aWQocCwgZGV2aWNlc19hcnJbaV0pOwogCQlpZiAoIXBlZXJfcGRkKSB7CiAJCQlwcl9kZWJ1Zygi
R2V0dGluZyBkZXZpY2UgYnkgaWQgZmFpbGVkIGZvciAweCV4XG4iLApAQCAtMTM4Nyw2ICsxMzg3
LDEyIEBAIHN0YXRpYyBpbnQga2ZkX2lvY3RsX21hcF9tZW1vcnlfdG9fZ3B1KHN0cnVjdCBmaWxl
ICpmaWxlcCwKIAkJCWVyciA9IC1FSU5WQUw7CiAJCQlnb3RvIGdldF9tZW1fb2JqX2Zyb21faGFu
ZGxlX2ZhaWxlZDsKIAkJfQorCQkvKgorCQkgKiBUaGUgVExCIGZsdXNoIGJlbG93IHdhbGtzIHRo
ZSB3aG9sZSBhcnJheSwgc28gZXZlcnkgSUQgaXMKKwkJICogY2hlY2tlZC4gVGhlIGZpcnN0IG5f
c3VjY2VzcyB3ZXJlIG1hcHBlZCBieSBhbiBlYXJsaWVyIGNhbGwuCisJCSAqLworCQlpZiAoaSA8
IGFyZ3MtPm5fc3VjY2VzcykKKwkJCWNvbnRpbnVlOwogCiAJCXBlZXJfcGRkID0ga2ZkX2JpbmRf
cHJvY2Vzc190b19kZXZpY2UocGVlcl9wZGQtPmRldiwgcCk7CiAJCWlmIChJU19FUlIocGVlcl9w
ZGQpKSB7CkBAIC0xNDgxLDEyICsxNDg3LDE4IEBAIHN0YXRpYyBpbnQga2ZkX2lvY3RsX3VubWFw
X21lbW9yeV9mcm9tX2dwdShzdHJ1Y3QgZmlsZSAqZmlsZXAsCiAJCWdvdG8gZ2V0X21lbV9vYmpf
ZnJvbV9oYW5kbGVfZmFpbGVkOwogCX0KIAotCWZvciAoaSA9IGFyZ3MtPm5fc3VjY2VzczsgaSA8
IGFyZ3MtPm5fZGV2aWNlczsgaSsrKSB7CisJZm9yIChpID0gMDsgaSA8IGFyZ3MtPm5fZGV2aWNl
czsgaSsrKSB7CiAJCXBlZXJfcGRkID0ga2ZkX3Byb2Nlc3NfZGV2aWNlX2RhdGFfYnlfaWQocCwg
ZGV2aWNlc19hcnJbaV0pOwogCQlpZiAoIXBlZXJfcGRkKSB7CiAJCQllcnIgPSAtRUlOVkFMOwog
CQkJZ290byBnZXRfbWVtX29ial9mcm9tX2hhbmRsZV9mYWlsZWQ7CiAJCX0KKwkJLyoKKwkJICog
VGhlIFRMQiBmbHVzaCBiZWxvdyB3YWxrcyB0aGUgd2hvbGUgYXJyYXksIHNvIGV2ZXJ5IElEIGlz
CisJCSAqIGNoZWNrZWQuIFRoZSBmaXJzdCBuX3N1Y2Nlc3Mgd2VyZSB1bm1hcHBlZCBieSBhbiBl
YXJsaWVyIGNhbGwuCisJCSAqLworCQlpZiAoaSA8IGFyZ3MtPm5fc3VjY2VzcykKKwkJCWNvbnRp
bnVlOwogCQllcnIgPSBhbWRncHVfYW1ka2ZkX2dwdXZtX3VubWFwX21lbW9yeV9mcm9tX2dwdSgK
IAkJCXBlZXJfcGRkLT5kZXYtPmFkZXYsIChzdHJ1Y3Qga2dkX21lbSAqKW1lbSwgcGVlcl9wZGQt
PmRybV9wcml2KTsKIAkJaWYgKGVycikgewotLSAKMi40My4wCgo=
