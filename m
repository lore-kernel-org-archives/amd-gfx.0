Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B676606A31A
	for <amd-gfx@archiver.kernel.org>; Sat, 12 Dec 2026 19:01:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=PbvS7o4y
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 33D3710E635;
	Sat, 12 Dec 2026 19:01:32 +0000 (UTC)
Received: from BYAPR05CU005.outbound.protection.outlook.com
 (mail-westusazon11010063.outbound.protection.outlook.com [52.101.85.63])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3D85210E635
 for <amd-gfx@lists.freedesktop.org>; Sat, 12 Dec 2026 19:01:25 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=EE7HknV53lFkJHa/217xtnjbk+GJkhoCYJ7S4+m276UpbfncI2ry+1HujkJ0Ix9qtXuG7t6CrH6R4Qz4ZLpeZLi6eMFuMPuj5lPlACV4YwjkTXMjkXwg4Ihw+pQ6djC56vblULM1p4fZPKiY2fa4yFhCwnjglaQ4RQHyMvqf+BKGBn31bPe0InDX5uNdlUVk+dnpFocGgIME7odCko93gWno7NxcAIGJxnflNFFW+qlzK0ji63PgQiTss6r1poQ/3CMXtpnI6LR7aDkZPohiMi1I/8FgIqFl3GGmMkM2LZTvRinE1sGzATjdB+bgY7YsGmmsxp1I+blu76IuK+C9WQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=IOhD7T1BowR/GzoBqC6hqh3DHRxb7eEHixIrIksKoeo=;
 b=lI40RulU46O8l+x6vmrFsYNeCWwkAk7exshVib3EBVxR9BQ2sITVddwSpinLwAT6gvs4nCVnsIxxcrP+la4nrMQooB1tVVwgcA5HaJkmxTzO8HFBBGB27MZYE7OBLAaXHW2YkJHf6OAlhw/LxvcRd7muZFQQsa/HihmAt6t5bCC+aAob5IEEzwpgrLR2yhlPaSSUXwFc22H/iCmvzo+HhZeEhgL6u/I7fHp50ETFESQi5RJK33dJot6VdrI4cHGbCWLuy8EX5WNiCpPiuAN1y/etqa2D1rHg/e6c5vY0hn3IU6Zz4a7X8CS+9Yq1SF/ME8DH3TZG5aLmBaLk821bSA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=IOhD7T1BowR/GzoBqC6hqh3DHRxb7eEHixIrIksKoeo=;
 b=PbvS7o4ywT5s3HNT6ThHGATomyxK/ybZB1J82bLmO+9sF4cuS9I0j6P4cj4pSHcNr05j4nuI4PEti25IMg1DMJRqq5uygHKd5J4dfHLSbeeiRoXRIwVdCsfPCNSKyZ40BgDeMFYyEUTpmpxScK/4tetPKhD0OARG9O3Alv6zjPQ=
Received: from LV2PR12MB903269.namprd12.prod.outlook.com
 (2603:10b6:408:40f::22) by CH3PR12MB8726.namprd12.prod.outlook.com
 (2603:10b6:610:17b::15) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Sat, 12 Dec
 2026 19:01:08 +0000
Received: from LV2PR12MB903269.namprd12.prod.outlook.com
 ([fe80::29c8:652e:e2b0:4dd1]) by LV2PR12MB903269.namprd12.prod.outlook.com
 ([fe80::29c8:652e:e2b0:4dd1%4]) with mapi id 15.21.0688.013; Sat, 12 Dec 2026
 19:01:08 +0000
From: "Vallem, Praneeth" <Praneeth.Vallem@amd.com>
To: "amd-gfx@lists.freedesktop.org" <amd-gfx@lists.freedesktop.org>
CC: "Kuehling, Felix" <Felix.Kuehling@amd.com>, "Deucher, Alexander"
 <Alexander.Deucher@amd.com>, "Koenig, Christian" <Christian.Koenig@amd.com>,
 "Yang, Philip" <Philip.Yang@amd.com>, "Averineni, Sai Ankith"
 <SaiAnkith.Averineni@amd.com>
Subject: [PATCH 3/6] drm/amdkfd: reject USERPTR with DOORBELL or MMIO_REMAP on
 alloc
Thread-Topic: [PATCH 3/6] drm/amdkfd: reject USERPTR with DOORBELL or
 MMIO_REMAP on alloc
Thread-Index: AQHdimsk6HqF1GSihEynCm0vH2Ua0g==
Date: Sat, 12 Dec 2026 19:01:06 +0000
Message-ID: <4707867aae8d9ab4b30431c6a171d20f6292daf1.1797102002.git.praneeth.vallem@amd.com>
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
x-ms-office365-filtering-correlation-id: 19426099-f9d1-4378-657a-08df5882479b
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|56012099006|11063799006|261009221227099003|261009223027099003|38070700021|22082099003|18002099003|261102123227099003|261028144727099003|261026121527099003|261026140227099003|261021135927099003|261021123027099003|261021121427099003|261022075727099003|261022105027099003|10067099003;
x-microsoft-antispam-message-info: kRWQGfDJcoosan5er1f7ywdvu/Vv7I7yl6RZweN9POdpBDdPs0aG1znI/Uwu1IR+N6cyhLtt+tJqbZmbAT8xCVu/kashzBIc4lsepmRLuP2VJKIzNGDsz2eAOzAAcooItS6AQItUOcKvloLorhCGYwCO82W+0Hl0ov0aC6GG52c0jRNi8f6F3Cso1ZE9ry2Ypg7AM/HP7kXRSzp0xRlRrrecmCRKuggt73cu8aqpDnxsyyi8UK6n0eho/MSmKRGpfwxxh/fdzvzvvt8ZvUrN5cSxFQey0JLXvAe5NkusIB8C6QTpKkKL8RjNiTDnxl0kMUz7UKkRYRbZmg9RLPCC7kKVP+KQq31sJOQ5Zq6mrJqqYeOclQbWL/PU2CaUJGTy+yFpHIT+jBigj3hQnElee+XdSoB21UYpm1od8UUyXdzGKgAf9sJQJ0FwAp4DvfYIm2J+1TDD5OFcVKUz/0m8Dm9ocglUYcC5bBc0AE7cymiXDYfFA9wgvhNZvaaMW+y0lIjmmgqyd1symJJUWlV4CTBZQD2oTxPv4Uwk5FfzKEyBjBkGwN2yaQ0mWCNEcfKhVZd2miTUDoIzmm4dZzSMQW9YWC34BgVS1O2Av8mYDLqnOjOQLu3BaSnf5LwjQTYjTdDehKzw755jjBKV4MeL8J6RHLVVFlyMkC8sAILV3fKM9rxXHPYQq+iVFWUqnBRY1/YhQlpFrNZzq/wPNB2A8AdkbM34DFWMAPnlfZTyPek=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV2PR12MB903269.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(56012099006)(11063799006)(261009221227099003)(261009223027099003)(38070700021)(22082099003)(18002099003)(261102123227099003)(261028144727099003)(261026121527099003)(261026140227099003)(261021135927099003)(261021123027099003)(261021121427099003)(261022075727099003)(261022105027099003)(10067099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?MitrYjNwSXBkOW91WkJ2RG9Xb3NteXR0RHc4elhNSzgzZzdUc3V1aXBIYmhE?=
 =?utf-8?B?Yzd5bTVKQ3ZLSW8ydzJmc2xTcXIwcSt0RXZjdWdLaDdveHY5QWYydXpUbkJH?=
 =?utf-8?B?TEVFK0JXWnhjdVdtM1laSU1SSkNEMnNmd1dTWG9pdzFJU3dJYXp3Y0RMTUpC?=
 =?utf-8?B?WXRBamwxdUYwckt3eVZYWlF1akl0eEJUQnZuQzU5TmpxWmsvdFJOdTVxcFZ0?=
 =?utf-8?B?MThhamovYTM0MW91ajBtTzJpYnVuU1JnNVhwNW5xVGhrcm9zN0dhbTdrdkpU?=
 =?utf-8?B?TEIrL1I0dHFkLzRqT0xGOStBOUp6azB2T3RiVWZNRUVPMkxMamhmUkdJZVln?=
 =?utf-8?B?d0VrYk8vTTNDM0ZTdUtMSXJQbHN0dHV2SnYxNDUxdVpacnlvcE5HcGNLVThN?=
 =?utf-8?B?T1cxYnlrblJVUnNXL05HelgzZnQrZjgrS3Q0R2ZFVjROcWNUMUplMld0aFRO?=
 =?utf-8?B?ZHRHaFZxOWI1aDFVa2xuQjFkRVlqNit4UFZ1SnUxdE1yVG9QTHFmSnpvdnJ1?=
 =?utf-8?B?L3BsL1VmVkZGRTJUY1ovYUdHeGRpSU1ja1VzTW00bWErUEdVWjJhSm5ZN3Mx?=
 =?utf-8?B?ZCtNdXd0WHVMKzdZOFArZHNCWm1MYnhRSzlveUltY2o0MVUwSWkxS29vZlFt?=
 =?utf-8?B?S1VORldHSlJLUzFBTStJWHBkdUJDam9TaTJvdG9IeFlCL0RuOUVHN01FZ2dF?=
 =?utf-8?B?dWRMRnBQUlFDUHEyQ29jZFVnclpQdWtoSisxaU9MRWR3REtHa1hFdFBmUWNh?=
 =?utf-8?B?U3lndTAzRVl6S3JKazdJMTZiWHJUZjdjQ2x5NHUwWDFzS3hhdU9GLy94UmxK?=
 =?utf-8?B?MzkvWk50bDdQR1Q2TzlhK0VFZ1VvSUNJVjJYQlpzSlh1UEhLYW1FT1pjelhr?=
 =?utf-8?B?N0wzNDgyNEdtSEY1OExsL1lPOWtrbTVFdWRNcFlkNUJsUktyNStKUitDODJZ?=
 =?utf-8?B?Rko4YU1icEZFQWRiRENFb3ljMmlRQW5iRENZNEp3dURWbUtKTGRKcEpJOWdm?=
 =?utf-8?B?UTVheGltbWFiME9wbDNMblRmVUxneEhkOVM0bGhkdFVDb2R4TE1lZUg2ZXF1?=
 =?utf-8?B?cmRNeVY5NnhpMys3dURDYzlWSGFwcHRTQUpocHR1L3VXaUVndkFmSnZKZ2w4?=
 =?utf-8?B?QWxUdWhINXhtTmVETXludHpmSkUvV0FMR25STzBRR1R5NVJwOGlNem1YYzJh?=
 =?utf-8?B?UnV2c3RBeUlWTGU1SVpZZnhRMmVzTnN3czJCZEtVNyt0cnloS1p3dUc0UWcz?=
 =?utf-8?B?U201RXhCVzM4cnJXQ00zeVUrVDUvN2QrUTYrS1BtL3o0MUlMazFrUUlTQW9l?=
 =?utf-8?B?SVV2bVNmMytGT053Ykd3SC9JaDFUSjhSdk5Vd1VZWmZLVmVmYk4vM3hpUmEr?=
 =?utf-8?B?YktPREdvbGJOMWNpaURlUk8xMDIwcXBlNlQ3UDQxZVhZQVJRTERheVJGckpC?=
 =?utf-8?B?SVVYNGh0Z1EwdDlibXRKdUpVMmlJRktjOGdBRmpNb0c3bUJNYmViTmJkOU1F?=
 =?utf-8?B?M1dRek8xamI3cTIwMGdrZnFac3FFQ3FKTlBBRnp6aTRvbGJmWGJyUUhnLzQy?=
 =?utf-8?B?ZWNkczVoaWlSWVZyQTI0QmlNZDJ6c2lBcHJabk5KNlJERk1TcFhwTGR5WHJr?=
 =?utf-8?B?Q2FUYUVLdnhHL3dMRjN0aXZQb0Y1RW4yRmQ0RFVJY1BhUUZwSjkzUEZ4ZGFN?=
 =?utf-8?B?bllGaDBIL3FhUEhwOFpjZk1udUtTRVcxc2JjZVBhc3gxcFJaOGZXcWlCZUdO?=
 =?utf-8?B?WFpRRForYzY1MGdicjlzUDBFTHZUWmZxRVcyTUZNVlk4R0RjYmdRd3oxR0tk?=
 =?utf-8?B?Yk92VldsWks4eXE2ZW9SaloxNHNYNk1IZWcxMGtZRFFlNzVnRU9aS3lUQTNK?=
 =?utf-8?B?dFdSZlRxZFdJQkRLYWt6dWtSdTNjSzVvZlVTNkFBYkRCNUlaSUVDM2J4Ulkr?=
 =?utf-8?B?VVMwNTdqeGY2TkUvdFE5WEdxcmk1dVRvazRHTFFtbDRPanF0Z1VoWU1VOTJW?=
 =?utf-8?B?ajZraDFBVHJtQXBQWkEvSEo5MUZKYU1vMDFwSlJjbmU4T2htTXRGOHlXWmhw?=
 =?utf-8?B?anowUzNpU2xpaENlMUtoVXh1L3hQTnAvY1IzUndIYU9FZzFNdDlOL2dvWmU1?=
 =?utf-8?B?MnpiTWhTME8vVmJRamxmaGVXQXBuZ2NGMkkyY2hSL2MxejBlSnJmak1PYTZx?=
 =?utf-8?B?UnlSUlUvclNKeHp2YTNJbzZJY0VhMENXT2hDVTdYejlDR3NCUXpCN1ZlaG1L?=
 =?utf-8?B?ZmRzNWRkTllsUS8yaDlvNUhpYkxGYVl2QVQwNkw5M3I4ZFRTSkFNNjFhcXZm?=
 =?utf-8?Q?CmFDHpLgW6ojSKqv2P?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LV2PR12MB903269.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 19426099-f9d1-4378-657a-08df5882479b
X-MS-Exchange-CrossTenant-originalarrivaltime: 12 Dec 2026 19:01:06.3300 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: dEGTGC9zMqL8pjR/j8jM9VYr4Lvj6zsK/m/WpLX8ysGj2nPOkRK7zfiSaQDH2EE9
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

YW1kZ3B1X2FtZGtmZF9ncHV2bV9hbGxvY19tZW1vcnlfb2ZfZ3B1KCkgcGlja3MgdGhlIEJPIHR5
cGUgZnJvbSB0aGUKZmxhZ3Mgd2l0aCBVU0VSUFRSIGFoZWFkIG9mIERPT1JCRUxMIGFuZCBNTUlP
X1JFTUFQLCBhbmQgcGlucyBvbmx5CkRPT1JCRUxMIGFuZCBNTUlPX1JFTUFQIEJPcyB0aGF0IGFy
ZSBub3QgdXNlcnB0ciBCT3MuIEZyZWUgZGVjaWRlcyBmcm9tCnRoZSBmbGFncyBhbG9uZSBhbmQg
dW5waW5zIGV2ZXJ5IEJPIHdpdGggRE9PUkJFTEwgb3IgTU1JT19SRU1BUCBzZXQuIEFuCkFMTE9D
X01FTU9SWV9PRl9HUFUgY2FsbCB3aXRoIFVTRVJQVFIgfCBET09SQkVMTCBvciBVU0VSUFRSIHwg
TU1JT19SRU1BUAphbmQgYSB2YWxpZCB1c2VyIGJ1ZmZlciB0aGVyZWZvcmUgY3JlYXRlcyBhbiB1
bnBpbm5lZCB1c2VycHRyIEJPLCBhbmQKRlJFRV9NRU1PUllfT0ZfR1BVIHVucGlucyBpdC4gQW55
IHByb2Nlc3MgdGhhdCBjYW4gb3BlbiAvZGV2L2tmZCBjYW4gZG8KdGhpcywgYW5kIHdpdGggcGFu
aWNfb25fd2Fybj0xIGl0IHRha2VzIHRoZSBtYWNoaW5lIGRvd24uIEEgcmVwcm9kdWNlcgp0aGF0
IGFsbG9jYXRlcyBVU0VSUFRSIHwgRE9PUkJFTEwgb3ZlciB0d28gcGFnZXMgb2YgYW5vbnltb3Vz
IG1lbW9yeSBhbmQKZnJlZXMgaXQgZ2l2ZXM6CgogIFdBUk5JTkc6IGRyaXZlcnMvZ3B1L2RybS90
dG0vdHRtX2JvLmM6NjQ5IGF0IHR0bV9ib191bnBpbisweDZkLzB4ODAKICBSSVA6IDAwMTA6dHRt
X2JvX3VucGluKzB4NmQvMHg4MAogIENhbGwgVHJhY2U6CiAgIGFtZGdwdV9ib191bnBpbisweDE5
LzB4OTAgW2FtZGdwdV0KICAgYW1kZ3B1X2FtZGtmZF9ncHV2bV91bnBpbl9ibysweDMzLzB4YzAg
W2FtZGdwdV0KICAgYW1kZ3B1X2FtZGtmZF9ncHV2bV9mcmVlX21lbW9yeV9vZl9ncHUrMHgyZjEv
MHgzNjAgW2FtZGdwdV0KICAga2ZkX2lvY3RsX2ZyZWVfbWVtb3J5X29mX2dwdSsweDhkLzB4MTEw
IFthbWRncHVdCgpVU0VSUFRSIHwgTU1JT19SRU1BUCBnaXZlcyB0aGUgc2FtZSBXQVJOLgoKUmVq
ZWN0IFVTRVJQVFIgdG9nZXRoZXIgd2l0aCBET09SQkVMTCBvciBNTUlPX1JFTUFQIHdpdGggLUVJ
TlZBTCwgc28KdGhlIEJPcyB0aGF0IGZyZWUgdW5waW5zIGFyZSBleGFjdGx5IHRoZSBvbmVzIHRo
YXQgYWxsb2MgcGlubmVkLiBVc2VyCnNwYWNlIG5ldmVyIGNvbWJpbmVzIHRoZXNlIGZsYWdzLgoK
Rml4ZXM6IGE4OTlmZThiNDMzYiAoImRybS9hbWRrZmQ6IGVycl9waW5fYm8gcGF0aCBsZWFrcyBr
ZmRfYm9fbGlzdCIpCkNvLWRldmVsb3BlZC1ieTogU2FpIEFua2l0aCBBdmVyaW5lbmkgPFNhaUFu
a2l0aC5BdmVyaW5lbmlAYW1kLmNvbT4KU2lnbmVkLW9mZi1ieTogU2FpIEFua2l0aCBBdmVyaW5l
bmkgPFNhaUFua2l0aC5BdmVyaW5lbmlAYW1kLmNvbT4KU2lnbmVkLW9mZi1ieTogUHJhbmVldGgg
VmFsbGVtIDxwcmFuZWV0aC52YWxsZW1AYW1kLmNvbT4KLS0tCiBkcml2ZXJzL2dwdS9kcm0vYW1k
L2FtZGdwdS9hbWRncHVfYW1ka2ZkX2dwdXZtLmMgfCA4ICsrKysrKystCiAxIGZpbGUgY2hhbmdl
ZCwgNyBpbnNlcnRpb25zKCspLCAxIGRlbGV0aW9uKC0pCgpkaWZmIC0tZ2l0IGEvZHJpdmVycy9n
cHUvZHJtL2FtZC9hbWRncHUvYW1kZ3B1X2FtZGtmZF9ncHV2bS5jIGIvZHJpdmVycy9ncHUvZHJt
L2FtZC9hbWRncHUvYW1kZ3B1X2FtZGtmZF9ncHV2bS5jCmluZGV4IGE2NjE2NDQ3YWJjOC4uYzU1
ZWRiM2JmZWU0IDEwMDY0NAotLS0gYS9kcml2ZXJzL2dwdS9kcm0vYW1kL2FtZGdwdS9hbWRncHVf
YW1ka2ZkX2dwdXZtLmMKKysrIGIvZHJpdmVycy9ncHUvZHJtL2FtZC9hbWRncHUvYW1kZ3B1X2Ft
ZGtmZF9ncHV2bS5jCkBAIC0xNzg0LDcgKzE3ODQsMTMgQEAgaW50IGFtZGdwdV9hbWRrZmRfZ3B1
dm1fYWxsb2NfbWVtb3J5X29mX2dwdSgKIAkJYWxsb2NfZmxhZ3MgPSBBTURHUFVfR0VNX0NSRUFU
RV9QUkVFTVBUSUJMRTsKIAogCQlpZiAoZmxhZ3MgJiBLRkRfSU9DX0FMTE9DX01FTV9GTEFHU19V
U0VSUFRSKSB7Ci0JCQlpZiAoIW9mZnNldCB8fCAhKm9mZnNldCkKKwkJCS8qIEEgdXNlcnB0ciBC
TyBpcyBub3QgcGlubmVkIGJlbG93LCBzbyBpdCBtdXN0IG5vdAorCQkJICogY2FycnkgdGhlIERP
T1JCRUxMIG9yIE1NSU9fUkVNQVAgZmxhZyB0aGF0IG1ha2VzCisJCQkgKiBmcmVlIHVucGluIGl0
LgorCQkJICovCisJCQlpZiAoIW9mZnNldCB8fCAhKm9mZnNldCB8fAorCQkJICAgIChmbGFncyAm
IChLRkRfSU9DX0FMTE9DX01FTV9GTEFHU19ET09SQkVMTCB8CisJCQkJICAgICAgS0ZEX0lPQ19B
TExPQ19NRU1fRkxBR1NfTU1JT19SRU1BUCkpKQogCQkJCXJldHVybiAtRUlOVkFMOwogCQkJdXNl
cl9hZGRyID0gdW50YWdnZWRfYWRkcigqb2Zmc2V0KTsKIAkJfSBlbHNlIGlmIChmbGFncyAmIChL
RkRfSU9DX0FMTE9DX01FTV9GTEFHU19ET09SQkVMTCB8Ci0tIAoyLjQzLjAKCg==
