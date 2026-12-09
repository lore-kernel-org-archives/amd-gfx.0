Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA16B606A31D
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 04:36:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=YJX+izgF
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 73AA910E62A;
	Wed,  9 Dec 2026 04:36:03 +0000 (UTC)
Received: from CH4PR04CU002.outbound.protection.outlook.com
 (mail-northcentralusazon11013004.outbound.protection.outlook.com
 [40.107.201.4])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5775110E643
 for <amd-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 04:35:57 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=TA7LfrFpYj8UNK5y96p6bSnU/xcwC8wjcsYl0KZuisyiNPNraR45Djq24yYLunB10Ub6QkPUumtD9HFdSb8MD17MQtJjP8w3yX/1dhfQal4nUl9w5xSTHUhsjDCN8bWyNTrrm3BHtOKDlyM0ojX8eISkUNLlGSXcRuwIpIWcZnPFmE9qcYij8Ezw6+xRJJ6zNUOFB2KaYmSr2qaa2A4t14ICT/Q3nV7vLMJkvdijGP3hQWSdYnNe8pM0PhSlLjIKCkUjbiEP7r5D70PkcVK1tDqoJukTpJqqlqu6uRJMYA5aNb4OicvLsDLk9rvqp3U0LZyA4VxDR8jkqqnz9o2kTQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=LjW6/cMg1XlFtOeAepnmOPKdfPSyVjJdgVAj0kU51UU=;
 b=ymlcnWa7sJX3k2/gMgyc2aSIeJgbKC7XY84gG9Yr0EwLKfIxCF1stV4TqAMGeSvkx3i+eeWWUr/rEvlbhOSycvYf7tQCsEJHSWvXBEFL/cYzaReHciIsp6m1yu3QDcUnvQicBH7F/uXJFndJ6ZVF6iyvL5hDKJDosOpc3Q4qZTkGMHfIsiuNDcfQ4mKiYy6kpmVJnYdeLPyEMI2/fapUyTTHt+cJN8Fh5RxmgTZSRitAIM1+AHByM3mCqsAKcAi5RmQYbAxST1AKkdVdphaYWAAV0Y28qRSLzOKKPjjLhpHdis5tpO0RZSX4Jslk1fO9y1lk9w3LE+YaXvNFIzEkFg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=LjW6/cMg1XlFtOeAepnmOPKdfPSyVjJdgVAj0kU51UU=;
 b=YJX+izgFbi00m8umY/9in6gqxqBJhz2wgk5Qo68igU7tnpteFhvfERIiYq0LfXv4GTioeDQrI0I2nzvD631Z6KDz+ypoUNep4oh5LBDsED8FFG8+zeFrt2rn90S/MPUgE/XbSpYo8GwXypPRbK0urKX9T+gAKf4UZ5Sf31xBd4M=
Received: from LV2PR12MB903269.namprd12.prod.outlook.com
 (2603:10b6:408:40f::22) by CH3PR12MB8306.namprd12.prod.outlook.com
 (2603:10b6:610:12c::5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 04:35:52 +0000
Received: from LV2PR12MB903269.namprd12.prod.outlook.com
 ([fe80::29c8:652e:e2b0:4dd1]) by LV2PR12MB903269.namprd12.prod.outlook.com
 ([fe80::29c8:652e:e2b0:4dd1%4]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 04:35:52 +0000
From: "Vallem, Praneeth" <Praneeth.Vallem@amd.com>
To: "amd-gfx@lists.freedesktop.org" <amd-gfx@lists.freedesktop.org>
CC: "Deucher, Alexander" <Alexander.Deucher@amd.com>, "Koenig, Christian"
 <Christian.Koenig@amd.com>, "Lazar, Lijo" <Lijo.Lazar@amd.com>, "Zhang,
 Hawking" <Hawking.Zhang@amd.com>, "Kasiviswanathan, Harish"
 <Harish.Kasiviswanathan@amd.com>, "Averineni, Sai Ankith"
 <SaiAnkith.Averineni@amd.com>
Subject: [PATCH v3] drm/amdgpu: fix NULL dereference in mem_ecc_supported
 without VBIOS
Thread-Topic: [PATCH v3] drm/amdgpu: fix NULL dereference in mem_ecc_supported
 without VBIOS
Thread-Index: AQHdh5bFDyW/MgdQO0+XBcTECQNSuw==
Date: Wed, 9 Dec 2026 04:35:52 +0000
Message-ID: <LV2PR12MB903269ADF21F07A887784E338FFD552@LV2PR12MB903269.namprd12.prod.outlook.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: LV2PR12MB903269:EE_|CH3PR12MB8306:EE_
x-ms-office365-filtering-correlation-id: a341bac5-a2a6-4d88-74ff-08df55ade859
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|366016|376014|1800799024|23010399003|5023799004|11063799006|56012099006|18002099003|261022075727099003|261022105027099003|261026121527099003|261028144727099003|261026140227099003|10067099003|261022115727099003|261102123227099003|261021121427099003|261009221227099003|38070700021|261009223027099003;
x-microsoft-antispam-message-info: a5+lHKlWwrKrLsit0NteTUU/e/01CFlJ67uCJFVVISUkSNQVy7QYITeJHMoZJDvVVneKhFXiLJEcsKKb8JyQ1ucuw/IYrYk6zXFSH61Wu5xMuz2sR4hMqyqIYzMaAqKiDDk+MkUZdFFvAzgxVnIKq0tTAlIBiVj+KhWjXX6ZXVQJY+1W3TGgU2u7X9Y6IB/PPLmPauLR2THapqUuDwXG8r+tifgez2u8XZL/8pnzfQFGRnGnk/DBxsyAWm54Ki7x+KYGNPQTHd8hUeWINXnOB69m5/PsXdhPl1utnVXMpGzR+SMGzTYw2TW/OCej9SBv4fYnTLtFwVdT+0eBm5qLvwAxXZc/ICCiJqJSXVYYgYNcDqwOZ8DQ0aLc4q9Kj/Tz28Elj8Wi6HGO9hfpk9WjuXbRF3E3IMghVD3cJOCQo2OcUNUdx4XaRfZg0vfnewNXUnOD4QHuAQ9HTWALA+oHFuPs1rxNvolEaCOYkUJalz4fId4JTz1Emodq6CLHdhsW2QE+gQsS6QVZoqoubcI4OZ33S3hJGfaPjthm38E6KHfm1Kgzh/HDFwly61MxBbhB24AexrAnQsapANE3BuxIpOY1brKgfJMKOVJnbHEP0ylyD9gcqVNXEWdNyQaJcrIzOnDzqFuDljpmgBldFi9Gu388q/7T1Cl4StGqVtK0dH67g478099T5YEIWQC1mip8STbLJzGNMLVX23IACvSoyXErB+6X4luicF7y6LzgJ/I=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV2PR12MB903269.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(376014)(1800799024)(23010399003)(5023799004)(11063799006)(56012099006)(18002099003)(261022075727099003)(261022105027099003)(261026121527099003)(261028144727099003)(261026140227099003)(10067099003)(261022115727099003)(261102123227099003)(261021121427099003)(261009221227099003)(38070700021)(261009223027099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?SFRKblMzL05lQzZWQ0tQaFZNcEU4NWtkbTJrMyt0TElTOEswazRSNEpDOWxM?=
 =?utf-8?B?ZTc3N21xSzRUZkhvZnB4YmRFK3BWMTFvVlZ2NVk4YWtLcXFMZ1FGazdPYXIr?=
 =?utf-8?B?dEZQUVpFWjB2RUR3V3ZBMGZhOUpjUnQxYzVKeWhtZDRoZy9zcnBVMUVHaDN5?=
 =?utf-8?B?NFhaZXM4VC81MGU0cWdXRGo2NXk2SFFPeVFPNDRUaGJkb2lUQzg2ZmxTMEU5?=
 =?utf-8?B?bEc5VWtBWENvdXFObjhSckphM2YrVEtnS2NBK1dMRzZZVnFrZGFEZXcvejRn?=
 =?utf-8?B?YURjeVRxT0NUY0NnbWswSWFPMVNmcnV1SzFEL05KUXpObURyNnBNeUZoYkVF?=
 =?utf-8?B?RFNxRjl3OXRwVG1pNXlJTEpWU0huK2orWXFYY3ZORlZwTHZwQXN4czdtMWFx?=
 =?utf-8?B?T0JQbzFNRDlTeHEyTW0xVjRBTDFjQTYwcDRlR0xVZGhiUVFjT0NuSmVtNFVx?=
 =?utf-8?B?S21rYjE5ZnpaUk5MT2U2dFk1dE5Sb0JwZ3krUG9MWkdhTGpZNEZlODlsRUtw?=
 =?utf-8?B?OW82cUVKSlhsSUxXdFdEaVNPZjUwMjlESEVRamNpdUExeTB3K2x3dytZV0Ny?=
 =?utf-8?B?SDd6a0M3TXoyK1U4R0wyOGZFc05xczJxWmM5Vm1JSlFvT1BjbnRvWjJ1UDB1?=
 =?utf-8?B?WksyRStCdGFHK085bXdNcS90cmJTZUVaczZvZHR6YzBiTzRpdlBRUlhsOFdU?=
 =?utf-8?B?Q2lRSERJQmExZmJZaTI2L1RUcGlXNmgzR0ZFZlFQaXdEZWtpQzZCYVhTQ1lm?=
 =?utf-8?B?NVZ4RHBESmNnVmpleDh4dGpFU3F4Tk9PejZvY056QzZ2Z3FyU08wODZJYlhi?=
 =?utf-8?B?eVpvT2hTOG5yZk1jOFFKR1Rocm82ZFArb05nd3FwTUZiTUtjOUxmejFpeStC?=
 =?utf-8?B?QTk2d25rSlJmeFhoeU9YSkFqdXFsSHMxaEJtTzZDUzNhbnllTlVtelJldURB?=
 =?utf-8?B?ekFtMUdEcTJEZ1VaK0g4NSsrZTJWeXEyVW1DT09FSzJJY0hJdEtXSlZJUVBF?=
 =?utf-8?B?bzJQSzFpcm94Y2grQ2poSGJEMlErYXg2SzBEV3BVdnMxSTJURm4xRFNodmg4?=
 =?utf-8?B?NTJjRHdKS2FPMWlubjJHWnlWUWxDdFlpcVhlR2xRRnRvWE1FalE5U0d2SUhk?=
 =?utf-8?B?MmZVbkRZVlF1UEh3ZEwxQlMrZkVOcTQ1MzlqRncyUjVZK3JNY1BRd2dSWnBK?=
 =?utf-8?B?bjgvM0VqYUw2MDBYenNyME9GMk5lZmFNL3puY3NMSTlPZ1hMVG95cyszNE02?=
 =?utf-8?B?UjhRMm1RR0NPa05JaldqaTdGejlpTzYzRklhY0E3K2ZCUVA5UDVzNksvbUZD?=
 =?utf-8?B?NXpoMnZMSlJlM0xJV3lOQ2E0aFVXcWN6YXR4OHJjRnB5czB3WlB6d1JpL0F2?=
 =?utf-8?B?UCtxVm44WktiWlpPZWZ2UzU2K1YrVExiMGwyb2tZdmgwVTlmamJIOUhZemRr?=
 =?utf-8?B?UU5oT1R6SDlQMWtmYzVZSkg0a3F6akd3S0duU2hRMGN6TUl3TG5WQkZvdXJI?=
 =?utf-8?B?Qm5UT0RVREF3NzNnVEE3bjBRZ2Z6UmRza3c0cG83TkRDNEF4VXFOUGZ0N29Q?=
 =?utf-8?B?cVI2ODBqdS9zV1ZXdDlvSG5QV3BEcmd0Yi90cDVMd0ViR0NSZkdrdGpDaFNH?=
 =?utf-8?B?clpwdjVkbjEwcTY2c1FjbXJNOGJIVkVTNHlra3VMeWVyK0cxejRMZmNMdi9p?=
 =?utf-8?B?RXdjVi9nYjdDZUE3bEF0bEV1cTRiQXZXSmIybFFUcFBrS1IrYUlScW8ySXFE?=
 =?utf-8?B?RGNVKzMwK3dLM3dyZm5KZnpSZ3Y2YmNlVTNUbTk1Q2ZsdDJhNFpmWE1PQTBp?=
 =?utf-8?B?aVJxcTRWbTAra0lxbGxpckVFRllCdllZeEtadndKMXhaWjc3RzVtVnJ4aWRh?=
 =?utf-8?B?dWV4WURaZm55dUdiUk5PVlFQN3NUZlVRZ1FMaURMRVJZdzcxemlYMmlESGhm?=
 =?utf-8?B?MUFMNE9CUUxhZEFiWk9pZXJCS0M3T1d6TU9TUnliVlgwdVpkS0JIbWJ3eFpM?=
 =?utf-8?B?RDV4MHlKMDRNVHNjZENRWXdWNTNQRXdqZXVSSnF4RC9wSTk1NHM2V2hCZDg0?=
 =?utf-8?B?YjhXd1BNdTcwdVpxOGdhSmVjYjlmcDFuL05ZaFlVN1piSWpTOTNJSk5oZmxk?=
 =?utf-8?B?SVgxYWRvV0RENXpHelBod3lpS05Ma1lCalNNQzMwaUNuTnlrYUNOZGoxS2Vk?=
 =?utf-8?B?N1Y0MHJWRW0yMFo2bDUrQUxibktydEZVVjRhRy91cDl0NXpESW9GZFYyV2ZC?=
 =?utf-8?B?aTdIN2s3QUxOUW5Tc1dIWTBRWXpUdWhxeW1FU0J3TVRjWWhrL0JCSVNyQWFz?=
 =?utf-8?Q?G1HO0/9q4J1KUD7vSn?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LV2PR12MB903269.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a341bac5-a2a6-4d88-74ff-08df55ade859
X-MS-Exchange-CrossTenant-originalarrivaltime: 09 Dec 2026 04:35:52.5730 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 26LZguzgUNLuJlifYzFWErGL0FV1izIx6eEi5wwGOfL1wm3gy0eHswOoC30JSLyY
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB8306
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
ZnJvbQphbWRncHVfcmFzX3F1ZXJ5X3Jhc19jYXBhYmxpdHlfZnJvbV92YmlvcygpIHdoZW4gdGhl
cmUgaXMgbm8gVkJJT1MKaW1hZ2UuCgpGaXhlczogY2MwZTkxYTc1NTMzICgiZHJtL2FtZGdwdTog
TWFrZSBWQklPUyBpbWFnZSByZWFkIG9wdGlvbmFsIikKQ28tZGV2ZWxvcGVkLWJ5OiBTYWkgQW5r
aXRoIEF2ZXJpbmVuaSA8U2FpQW5raXRoLkF2ZXJpbmVuaUBhbWQuY29tPgpTaWduZWQtb2ZmLWJ5
OiBTYWkgQW5raXRoIEF2ZXJpbmVuaSA8U2FpQW5raXRoLkF2ZXJpbmVuaUBhbWQuY29tPgpTaWdu
ZWQtb2ZmLWJ5OiBQcmFuZWV0aCBWYWxsZW0gPHByYW5lZXRoLnZhbGxlbUBhbWQuY29tPgotLS0K
djM6CiAtIENoZWNrIGFkZXYtPmJpb3MgaW5zdGVhZCBvZiBtb2RlX2luZm8uYXRvbV9jb250ZXh0
IChMaWpvKS4KCnYyOgogLSBNb3ZlIHRoZSBjaGVjayB0byB0aGUgY2FsbGVyLCBhbWRncHVfcmFz
X3F1ZXJ5X3Jhc19jYXBhYmxpdHlfZnJvbV92YmlvcygpLAogICBzbyB0aGUgc3JhbV9lY2MgcXVl
cnkgaXMgc2tpcHBlZCBhcyB3ZWxsIChMaWpvKS4KIC0gRHJvcCB0aGUgS1VuaXQgdGVzdCBwYXRj
aDsgaXQgdGVzdGVkIHRoZSBhdG9tZmlybXdhcmUgaGVscGVycywgd2hpY2ggbm8KICAgbG9uZ2Vy
IG5lZWQgdG8gaGFuZGxlIGEgbWlzc2luZyBWQklPUy4KIC0gRHJvcCBIYXJpc2gncyBSZXZpZXdl
ZC1ieSwgYXMgdGhlIGNoYW5nZSBtb3ZlZC4KCiBkcml2ZXJzL2dwdS9kcm0vYW1kL2FtZGdwdS9h
bWRncHVfcmFzLmMgfCA0ICsrKysKIDEgZmlsZSBjaGFuZ2VkLCA0IGluc2VydGlvbnMoKykKCmRp
ZmYgLS1naXQgYS9kcml2ZXJzL2dwdS9kcm0vYW1kL2FtZGdwdS9hbWRncHVfcmFzLmMgYi9kcml2
ZXJzL2dwdS9kcm0vYW1kL2FtZGdwdS9hbWRncHVfcmFzLmMKaW5kZXggMjdkNjVlNmU3ZDMwLi5m
NWNjMTFiYTlkM2UgMTAwNjQ0Ci0tLSBhL2RyaXZlcnMvZ3B1L2RybS9hbWQvYW1kZ3B1L2FtZGdw
dV9yYXMuYworKysgYi9kcml2ZXJzL2dwdS9kcm0vYW1kL2FtZGdwdS9hbWRncHVfcmFzLmMKQEAg
LTMzNjYsNiArMzM2NiwxMCBAQCBzdGF0aWMgdm9pZCBhbWRncHVfcmFzX2dldF9xdWlya3Moc3Ry
dWN0IGFtZGdwdV9kZXZpY2UgKmFkZXYpCiAvKiBRdWVyeSByYXMgY2FwYWJsaXR5IHZpYSBhdG9t
ZmlybXdhcmUgaW50ZXJmYWNlICovCiBzdGF0aWMgdm9pZCBhbWRncHVfcmFzX3F1ZXJ5X3Jhc19j
YXBhYmxpdHlfZnJvbV92YmlvcyhzdHJ1Y3QgYW1kZ3B1X2RldmljZSAqYWRldikKIHsKKwkvKiBB
TURHUFVfVkJJT1NfT1BUSU9OQUwgZGV2aWNlcyBtYXkgcnVuIHdpdGhvdXQgYSB2YmlvcyBpbWFn
ZSAqLworCWlmICghYWRldi0+YmlvcykKKwkJcmV0dXJuOworCiAJLyogbWVtX2VjYyBjYXAgKi8K
IAlpZiAoYW1kZ3B1X2F0b21maXJtd2FyZV9tZW1fZWNjX3N1cHBvcnRlZChhZGV2KSkgewogCQlk
ZXZfaW5mbyhhZGV2LT5kZXYsICJNRU0gRUNDIGlzIGFjdGl2ZS5cbiIpOwotLSAKMi40My4wCgo=
