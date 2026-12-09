Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E1A5606A31D
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 04:16:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=GDVC6ALw
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0AA7510E7B7;
	Wed,  9 Dec 2026 04:16:40 +0000 (UTC)
Received: from CH5PR02CU005.outbound.protection.outlook.com
 (mail-northcentralusazon11012014.outbound.protection.outlook.com
 [40.107.200.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C338910E7B7
 for <amd-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 04:16:33 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Gl++Q8R+WuQXGLXHfoEzausTAeR2CVoblYBNvK3u5Ep0Q6VKfSsXEcHTjzC3YuMkwlUGC+9SO/W308ktVJhzgwImNHdDBtK469jUX2PoHRU8FREEdT9cwd0SPqZFwWrZnr/EtIQy5sssulPSOkv0EKszIu0EYLdWA+efkyAbDOPgiP0AWQFcf6l7UC71KwmDhTrzubtkybmkIoqqTY8GdsZ9LQgPyZyczwidwKhqq/KBoTim4k46vAebOBBJd2J2uR8R+QPkWsEiRRLHqXpAPlKUzcijtggSWR9X4Lr3DItQ9JoAfm4LOzqQHfbEBKOYX9WGDxKdrkWAk4X0JzX2qA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=IMwB9ZjwdACf+56qJ6eg/x+5KeBZcmHmRFD1S+LF1Ow=;
 b=GuH/HsiKdurktno1AhH3ZlJbvvqqpMGx8/TJXlvGdjUXc6/h+S8Ut5+oRq8tUyHdoU8siKdzuwJh5n8mPqsrPAKE4b2DLJSQC7PGxL6HljU6oKNoGJbTecuSCi35jIblTws1/MQMbVzJJ7yQ7QUKLFdVX/2367vYvLSwquOpCZy1FORFxlpxcT5b0QcJjs4HpGz57u1w94GV8Y04PwQyhkLbkcLIa4aOVRcpD5+sVLUCpPXmH0N6daxlyjTxHKSXSwK17Fj/pmTpBljrmpeUUHAHmXEWSf23gybsr0kSWjhU9V8KUR3EAzHWi8gI0JBbPd+OtT2DVbisTDyYZHRJXw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=IMwB9ZjwdACf+56qJ6eg/x+5KeBZcmHmRFD1S+LF1Ow=;
 b=GDVC6ALwwCzX0wFsAuTDgZjODh2iBagCRKNtCr8pZ2kHoFGqVPit6g61NbNjS+rjDA0wWslGBAuZj06WuJfJJZT14N4CFBILFhDNZWO4xF/4PeOwic//ogwf7MlCeRP/JoF7rxESOuti/gc8C5hbBB2jPmyMuMw2DhlgdgIANAg=
Received: from LV2PR12MB903269.namprd12.prod.outlook.com
 (2603:10b6:408:40f::22) by DS4PR12MB258939.namprd12.prod.outlook.com
 (2603:10b6:8:506::22) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 04:16:31 +0000
Received: from LV2PR12MB903269.namprd12.prod.outlook.com
 ([fe80::29c8:652e:e2b0:4dd1]) by LV2PR12MB903269.namprd12.prod.outlook.com
 ([fe80::29c8:652e:e2b0:4dd1%4]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 04:16:31 +0000
From: "Vallem, Praneeth" <Praneeth.Vallem@amd.com>
To: "amd-gfx@lists.freedesktop.org" <amd-gfx@lists.freedesktop.org>
CC: "Deucher, Alexander" <Alexander.Deucher@amd.com>, "Koenig, Christian"
 <Christian.Koenig@amd.com>, "Lazar, Lijo" <Lijo.Lazar@amd.com>, "Zhang,
 Hawking" <Hawking.Zhang@amd.com>, "Kasiviswanathan, Harish"
 <Harish.Kasiviswanathan@amd.com>, "Averineni, Sai Ankith"
 <SaiAnkith.Averineni@amd.com>
Subject: [PATCH v2] drm/amdgpu: fix NULL dereference in mem_ecc_supported
 without VBIOS
Thread-Topic: [PATCH v2] drm/amdgpu: fix NULL dereference in mem_ecc_supported
 without VBIOS
Thread-Index: AQHdh5QRmYhaUs+KYkS99X6oxSC+2g==
Date: Wed, 9 Dec 2026 04:16:31 +0000
Message-ID: <LV2PR12MB903269E30A0A2FA7E39DA2FB7DFD552@LV2PR12MB903269.namprd12.prod.outlook.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: LV2PR12MB903269:EE_|DS4PR12MB258939:EE_
x-ms-office365-filtering-correlation-id: 0f509fdd-ac59-411f-2ada-08df55ab3416
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|1800799024|376014|366016|23010399003|18002099003|38070700021|10067099003|261102123227099003|56012099006|261026121527099003|261026140227099003|261022105027099003|261022115727099003|261028144727099003|261022075727099003|261021121427099003|261009223027099003|261009221227099003|11063799006|5023799004;
x-microsoft-antispam-message-info: BbjeehJhko+IcFVEG80JN19flD7RgFUvUBq2OigRkFrBS3ks2rbmAHUHpGaHsrcCEqlT5ecVsCvoMVCftgE50+y+8mBGvx/N7Hg6CFRKE/YnV+kx8hNI9hgrnwHLYkFGdrmc/+NtfauKh+oXUqXl4YFWRl0UNNLQ8X+l9jAaz9TlGEuVSRgi+a3SRano5hFg5eLI89cbmalxHZ6wK8R+pLe/GKIxjtnQnX/3F/n/MFGSgH1Q4TSts8Uo+ThougmB56Gih5OqlW6n/2QqAOcQlkrl4P4QQo0e0Td3ewFldV5G/Sj2bCX69+FWszIfOr5FnoWyZ75+WBnzw4ymgjgoc2C6jFm46N52jDM+B2K0lUxE0YjJVvcrG1nnFHtaYbRasFjKMznohH6UC1oi1gzlcyiARkeP1Wh91EfXcHxp5iNEnu0lMFTG23Q2nUVph9CxMnXEubN7Pn2bF8/QbrhJXxbC+7KP6pBn2NGlwKVyZE9dMhdSLv+BY6UrbaFGGJsQJIwVRq1UVrqlAMsdYsEqgZVQ0PlaJE6KPqhyEZWdAUYeo1WjEoJ6vE2wmoxvfiqNixA2KwIoqhgO2p3t5etD4XQ5rGbTfjIDI8utovyCC+FtjamQ8jwgXGh2QW9LnToth/LZxTcm5ZJt7ifCIj1zEDCtE+MbckQYKFxOnKLZooXhsbC7T1x3C7x1gNF/K/tEuNantNWYqIr4D7FgF5f51PFKT0J7TeRd0Ludz6mbm7A=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV2PR12MB903269.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(366016)(23010399003)(18002099003)(38070700021)(10067099003)(261102123227099003)(56012099006)(261026121527099003)(261026140227099003)(261022105027099003)(261022115727099003)(261028144727099003)(261022075727099003)(261021121427099003)(261009223027099003)(261009221227099003)(11063799006)(5023799004);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?SHpkTGdXamh4cXRWZFZLRklnSXd6U01qbytmZmlMUThnT1o5blJaRFhndi9J?=
 =?utf-8?B?OTdjTXRXVnl3dW9kN0RETm1ock1WekpzYkZjbVNFK1IwV3QrUDk5bEZZb002?=
 =?utf-8?B?cmxKN3lqWW1UMG1QaFZCQkRmcUdoZDlVVEp2K1MvQ3BVWU4vSFZzSkozWGR0?=
 =?utf-8?B?WXZTaTB1cnhFaWFXamo2alc2dm5adWcvZlhMdTE1UnBxVnM3WGMyTGM0cnhC?=
 =?utf-8?B?cU9Ld241N0pOWUw5eVZVR21TZ1BZa2IrckNZY3FFM2lpdUtzY05OYW1GdmMy?=
 =?utf-8?B?dHBnRXpFczlscGRGWlVWNFk5aWM2UkM4WVA2Nk5jRk9Tdkl3MGN1bVlTcytL?=
 =?utf-8?B?TnJlcEl6SGUra2ZoTjNKSmJOY3AzVnlOamJNbThQa1hOUFJQQlVnb1NBaDZD?=
 =?utf-8?B?Ui92aHpmOGpabnM3aXQvTHNRZEEyNFZxSzU0S0xrV3JLZ2FuT291SmJlNUly?=
 =?utf-8?B?WEliUWIyelEzL2NNaE9qVFA4Q0VZT3g2di80SXdBWHFoZktmVndQYVJOZ1dv?=
 =?utf-8?B?MGR0YmpLNExhTktTWklDeThKa1gwdHBVUEUwYVg4d1ozS1A0aXRQZXhFMERR?=
 =?utf-8?B?NXpXYjgzZlIwLzl1a2kxdlFQYUhESzNFRVVlaDNWOXdiN3lJR3lWV3cvR3R3?=
 =?utf-8?B?bXB1UUhNS2VKTndYeDJ6ZGk3YnhKSU96a1Z4V1JQZ1BIamJQbDkrUEtFclBo?=
 =?utf-8?B?cnNRdyt4ZGVjN01aUUJHUmxqeHhhaWwzczVTUUIvcEQ2cExKQ3dOc0MvaFVy?=
 =?utf-8?B?MkdSMWxFaTIxbk4yakp6b3hJOXorSGxRV0RZdzRJV3ExYTBvM3FiSXNYNFdT?=
 =?utf-8?B?V0lkM2o1RjBJZmUyMVpPcVl2YU5BanZsWVc5WmtyOHZMZ1hjWU5KbVlCRTBQ?=
 =?utf-8?B?YXBHN3p6dWNvbDlmNDI1Ty9mT0lhakl0YzV1ZUZ6bXc3ZDI4K1NjUStvb1Fo?=
 =?utf-8?B?YlZVb2NaajF6UC9GRVRRZnB6ZzZUcHVPc3dubmxqSTd4RTRpVHArRVpXejlz?=
 =?utf-8?B?dE5oSVJva3lJNzk3SXN5c3hOcDRRaUpaZXpPdzJKeG10K1c0b1JSNVh0SjIw?=
 =?utf-8?B?TGxrZzF0MjFTbnFkcS84SW04VW9mM2xkM09va2Rna3k4c2FWVWt4UGkzNlJu?=
 =?utf-8?B?dklzejVEbUtKdkZKRDFFL3lLd1NRRU5wZjNnVVZFOXB1aU14VW5qUUhGMFBE?=
 =?utf-8?B?QTZXWE1wdEl2UXlRTFJqV2c1bXU5b0hCVi91SEdyUWUwb01yVGdqMW50M2RM?=
 =?utf-8?B?UjNnME5WWEUxL3g2VDc5Z0RDMDd6ejc4OWVaTEZOdGYzQWxOWUM5bStmVGJ1?=
 =?utf-8?B?UXlMbUVXSkJsYmFnUHduYXRmVnJUdURMYlpLdHp5alVFRlBYbnpaMnZuZWpN?=
 =?utf-8?B?QlAxMmRWbUF4RWVhZUVYUm9sOWRTdEJKb1JGSHBnWmVSOFR3d0NrZ3k0NWpr?=
 =?utf-8?B?Snh0Z280U2FYOS9CODlpNTJVMFBhSnk4enJiTy8rNXdrMEJ3RFpEcGNMYjY0?=
 =?utf-8?B?WkFYUmRVWEVNN3lXYkJuSkJYcVRzaFl2MU11aVB5RU9NVjl4UjJiWnd4Sy9H?=
 =?utf-8?B?UmR2RFJHMzdqMlRwaTh0YWlOS3FQckxJUTVvdUJFN1piOFBqSnMzU2cyWTFD?=
 =?utf-8?B?V2hzMGVuMmRhYnlFcmcvTFpmNEQ2SmxlVEJIbVMvRDh2VW5ib2tZbmJFVm12?=
 =?utf-8?B?RG5pUW9wc2xWSzh4RVR0MmdsVHd0R2lJSEFOZTAxeEZ0VFJkbG1PZjBCN08z?=
 =?utf-8?B?M3VvV2cvQk9MbHlTM0FUb3hOdVJWSUdOdFgxUkdGWFpqWERvdkF1WkJDcTgv?=
 =?utf-8?B?ZzIxajRSenRJa1ZiN0ZVRXg3YnQ2TW9aWU43TUVSZ09tbTE1WlJ2MjAzcFE4?=
 =?utf-8?B?aWhldjFXTXJUYmFQWEYxVDA2cjdQNHQ4dnpwS01qK0RJRUlCeFFxbFYxdzVy?=
 =?utf-8?B?OEtHWVZvbmhyclNqWloydnRWNk1yYnNucERNYUpLWFZCcWx2L1YrVVlVcUlO?=
 =?utf-8?B?Q0JxZEpPTHQvRmJoOTIzRmZIeTZWZ1lRdnJIdXU4NmNScHZJTTZMNzdsK3Bs?=
 =?utf-8?B?aGNvRlJNKys2QTE1eUYwc3lOUmFwVDZuLzlJMkk3ajE4TDZYb3NGQnJEdnhT?=
 =?utf-8?B?Z1lQdTBuM2lvTzFIZ2NNUmhkVmpmT3RTUHdzTzllVlpMZi9vOW9ta3IxcTNZ?=
 =?utf-8?B?ZVV3T2wwU3RWeXJWdmJtaE8zaFhJQ3B4Q1Y0dmNRSjdBaTZXbzlaMHpxbFZp?=
 =?utf-8?B?WEw1cTVqYk84Rml2d0lrUXU2cFhDMXI1c3lrcE9aOXA3dDFmTjdOT3RONTl3?=
 =?utf-8?Q?s3YNE5h5xOp06/lta4?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LV2PR12MB903269.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0f509fdd-ac59-411f-2ada-08df55ab3416
X-MS-Exchange-CrossTenant-originalarrivaltime: 09 Dec 2026 04:16:31.1358 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: p3VjnE4Zg9ObGet/c99gb3Fu6DZd/haU+Gg1/HbAuM3Uy07/jJXpjIR6DI8zVNX9
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS4PR12MB258939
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

RnJvbTogUHJhbmVldGggVmFsbGVtIDxwcmFuZWV0aC52YWxsZW1AYW1kLmNvbT4KCkEgbXVsdGkt
QUlEIEdQVSBpbiB3aG9sZS1HUFUgcGFzc3Rocm91Z2ggbWF5IGNvbWUgdXAgd2l0aG91dCBhIFZC
SU9TCmltYWdlIChBTURHUFVfVkJJT1NfT1BUSU9OQUwpLCB3aGljaCBsZWF2ZXMgbW9kZV9pbmZv
LmF0b21fY29udGV4dCBOVUxMLgpXaGVuIHRoZSBQU1AgZG9lcyBub3QgcmVwb3J0IFJBUyBjYXBh
YmlsaXR5LCBhbWRncHVfcmFzX2NoZWNrX3N1cHBvcnRlZCgpCmZhbGxzIGJhY2sgdG8gYW1kZ3B1
X3Jhc19xdWVyeV9yYXNfY2FwYWJsaXR5X2Zyb21fdmJpb3MoKSwgd2hpY2ggY2FsbHMKYW1kZ3B1
X2F0b21maXJtd2FyZV9tZW1fZWNjX3N1cHBvcnRlZCgpLiBUaGF0IGhlbHBlciBwYXNzZXMgdGhl
IE5VTEwKYXRvbV9jb250ZXh0IHRvIGFtZGdwdV9hdG9tX3BhcnNlX2RhdGFfaGVhZGVyKCkgYW5k
IHRoZSBwcm9iZSBvb3BzZXM6CgogIEJVRzoga2VybmVsIE5VTEwgcG9pbnRlciBkZXJlZmVyZW5j
ZSwgYWRkcmVzczogMDAwMDAwMDAwMDAwMDAyMAogIFJJUDogMDAxMDphbWRncHVfYXRvbV9wYXJz
ZV9kYXRhX2hlYWRlcisweGYvMHhiMCBbYW1kZ3B1XQogIENhbGwgVHJhY2U6CiAgIGFtZGdwdV9h
dG9tZmlybXdhcmVfbWVtX2VjY19zdXBwb3J0ZWQrMHg1Zi8weDEwMCBbYW1kZ3B1XQogICBhbWRn
cHVfcmFzX2luaXQrMHg2NTMvMHg4ZjAgW2FtZGdwdV0KICAgYW1kZ3B1X2RldmljZV9pbml0KzB4
MTY1ZC8weDI2OTAgW2FtZGdwdV0KICAgYW1kZ3B1X2RyaXZlcl9sb2FkX2ttcysweDE0LzB4ODAg
W2FtZGdwdV0KICAgYW1kZ3B1X3BjaV9wcm9iZSsweDI0Ny8weDY1MCBbYW1kZ3B1XQoKV2l0aG91
dCBhIFZCSU9TIGltYWdlIHRoZXJlIGlzIG5vdGhpbmcgdG8gcXVlcnksIGFuZCBuZWl0aGVyIHRo
ZQptZW1fZWNjIG5vciB0aGUgc3JhbV9lY2MgaGVscGVyIGlzIHZhbGlkLiBSZXR1cm4gZWFybHkg
ZnJvbQphbWRncHVfcmFzX3F1ZXJ5X3Jhc19jYXBhYmxpdHlfZnJvbV92YmlvcygpIGluIHRoYXQg
Y2FzZSwgYXMKYW1kZ3B1X3Jhc19nZXRfcXVpcmtzKCkgYWxyZWFkeSBkb2VzIGZvciBhIE5VTEwg
YXRvbV9jb250ZXh0LgoKRml4ZXM6IGNjMGU5MWE3NTUzMyAoImRybS9hbWRncHU6IE1ha2UgVkJJ
T1MgaW1hZ2UgcmVhZCBvcHRpb25hbCIpCkNvLWRldmVsb3BlZC1ieTogU2FpIEFua2l0aCBBdmVy
aW5lbmkgPFNhaUFua2l0aC5BdmVyaW5lbmlAYW1kLmNvbT4KU2lnbmVkLW9mZi1ieTogU2FpIEFu
a2l0aCBBdmVyaW5lbmkgPFNhaUFua2l0aC5BdmVyaW5lbmlAYW1kLmNvbT4KU2lnbmVkLW9mZi1i
eTogUHJhbmVldGggVmFsbGVtIDxwcmFuZWV0aC52YWxsZW1AYW1kLmNvbT4KLS0tCnYyOgogLSBN
b3ZlIHRoZSBjaGVjayB0byB0aGUgY2FsbGVyLCBhbWRncHVfcmFzX3F1ZXJ5X3Jhc19jYXBhYmxp
dHlfZnJvbV92YmlvcygpLAogICBzbyB0aGUgc3JhbV9lY2MgcXVlcnkgaXMgc2tpcHBlZCBhcyB3
ZWxsIChMaWpvKS4KIC0gRHJvcCB0aGUgS1VuaXQgdGVzdCBwYXRjaDsgaXQgdGVzdGVkIHRoZSBh
dG9tZmlybXdhcmUgaGVscGVycywgd2hpY2ggbm8KICAgbG9uZ2VyIG5lZWQgdG8gaGFuZGxlIGEg
bWlzc2luZyBWQklPUy4KIC0gRHJvcCBIYXJpc2gncyBSZXZpZXdlZC1ieSwgYXMgdGhlIGNoYW5n
ZSBtb3ZlZC4KCiBkcml2ZXJzL2dwdS9kcm0vYW1kL2FtZGdwdS9hbWRncHVfcmFzLmMgfCA0ICsr
KysKIDEgZmlsZSBjaGFuZ2VkLCA0IGluc2VydGlvbnMoKykKCmRpZmYgLS1naXQgYS9kcml2ZXJz
L2dwdS9kcm0vYW1kL2FtZGdwdS9hbWRncHVfcmFzLmMgYi9kcml2ZXJzL2dwdS9kcm0vYW1kL2Ft
ZGdwdS9hbWRncHVfcmFzLmMKaW5kZXggMjdkNjVlNmU3ZDMwLi5lYWQwOWJjMDEwMDggMTAwNjQ0
Ci0tLSBhL2RyaXZlcnMvZ3B1L2RybS9hbWQvYW1kZ3B1L2FtZGdwdV9yYXMuYworKysgYi9kcml2
ZXJzL2dwdS9kcm0vYW1kL2FtZGdwdS9hbWRncHVfcmFzLmMKQEAgLTMzNjYsNiArMzM2NiwxMCBA
QCBzdGF0aWMgdm9pZCBhbWRncHVfcmFzX2dldF9xdWlya3Moc3RydWN0IGFtZGdwdV9kZXZpY2Ug
KmFkZXYpCiAvKiBRdWVyeSByYXMgY2FwYWJsaXR5IHZpYSBhdG9tZmlybXdhcmUgaW50ZXJmYWNl
ICovCiBzdGF0aWMgdm9pZCBhbWRncHVfcmFzX3F1ZXJ5X3Jhc19jYXBhYmxpdHlfZnJvbV92Ymlv
cyhzdHJ1Y3QgYW1kZ3B1X2RldmljZSAqYWRldikKIHsKKwkvKiBBTURHUFVfVkJJT1NfT1BUSU9O
QUwgZGV2aWNlcyBtYXkgcnVuIHdpdGhvdXQgYSB2YmlvcyBpbWFnZSAqLworCWlmICghYWRldi0+
bW9kZV9pbmZvLmF0b21fY29udGV4dCkKKwkJcmV0dXJuOworCiAJLyogbWVtX2VjYyBjYXAgKi8K
IAlpZiAoYW1kZ3B1X2F0b21maXJtd2FyZV9tZW1fZWNjX3N1cHBvcnRlZChhZGV2KSkgewogCQlk
ZXZfaW5mbyhhZGV2LT5kZXYsICJNRU0gRUNDIGlzIGFjdGl2ZS5cbiIpOwotLSAKMi40My4wCgo=
