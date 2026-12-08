Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C02360A2607
	for <amd-gfx@archiver.kernel.org>; Tue,  8 Dec 2026 14:46:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=XxR1xDDk
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2965810E739;
	Tue,  8 Dec 2026 14:46:24 +0000 (UTC)
Received: from CY3PR05CU001.outbound.protection.outlook.com
 (mail-westcentralusazon11013069.outbound.protection.outlook.com
 [40.93.201.69])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E8B3810E739
 for <amd-gfx@lists.freedesktop.org>; Tue,  8 Dec 2026 14:46:17 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nZ9yTFTUcTAzBNTGhlV24XGciEPix0QwrdUZIjEmJvkRgK/efEMu9KNgkAoeawLmXgAdHt2cdEFQtQh4VTn2E/S3E2IyWxt0L3MTMlmw3chXEhAhWYvxsKA+yCowPV50AJDLFiOiRBWbGCqujNFfiOR8gwkuR07FAIHaCrS1yoPSJvG5GKiVATUHfALcIHwzMpggblhR0JTh3PNUobL4It6e7VvYqR/kzO+ovAHcA9pNYojq8Wt3Am/7fwgdnoxf5DxOQHaRTWyQ79TvxE5edmqVI+gCb0aZt88Q7pH19RP0ky95jWhUMRYxHon+C23+no533S9tYZ3DLl/tffP8zw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=GWMn0A+BjH58zJpnjIhb91Aqv8tD97oV/bCfrRo/Ups=;
 b=y8JxKJapOvWtZqBc1FlQWyJDNzQvB0yufxF8lkQy6B5XXknW5GVvv//WYiL/Rb028pNwKIx6S2GvVa9y/aTHx6UKoVjHUFTc071CI6y+OyikpU9NPRxvfNXRCyKcVlvna9f8jMV71PhOjTEnDWBRqfRiuZ1gSiVYOkWRXKOQDR4EwQrVBZqDIloRy3Vl99OGUj5pf9IgXd4uxpuHr9ec59rBvQ3ptqic9GLAlO059nB7Nq4hhJcxpYx09vLC0jBmWqZpwSbeMQlB0oOUarP8GUZsBlB2hsa688sktEGpCXzrEzy+8jq2TBBryil1peDBngsL10apgIBIKMS4x8GC/g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=GWMn0A+BjH58zJpnjIhb91Aqv8tD97oV/bCfrRo/Ups=;
 b=XxR1xDDkHc7qLiyOXwRH5fgDFR+Q46QnWwE2lr/TcKqQtx3McMeVXDZ2JfVigDwJQaggMGRyrQRDsD5EdVL7DL/UuLgNtb0znZcgKM91n2PGdHdHNV0a5CivXc/hG/dPql0e0e0ykZyV78S/8oHUwl23DAiWQmd+BACV8BNoxbc=
Received: from CH8PR12MB918461.namprd12.prod.outlook.com
 (2603:10b6:610:704::16) by MW3PR12MB4476.namprd12.prod.outlook.com
 (2603:10b6:303:2d::11) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 14:46:11 +0000
Received: from CH8PR12MB918461.namprd12.prod.outlook.com
 ([fe80::3753:be46:9d1f:3fa2]) by CH8PR12MB918461.namprd12.prod.outlook.com
 ([fe80::3753:be46:9d1f:3fa2%5]) with mapi id 15.21.0709.005; Tue, 8 Dec 2026
 14:46:11 +0000
From: "Kasiviswanathan, Harish" <Harish.Kasiviswanathan@amd.com>
To: "Vallem, Praneeth" <Praneeth.Vallem@amd.com>,
 "amd-gfx@lists.freedesktop.org" <amd-gfx@lists.freedesktop.org>
CC: "Deucher, Alexander" <Alexander.Deucher@amd.com>, "Koenig, Christian"
 <Christian.Koenig@amd.com>, "Lazar, Lijo" <Lijo.Lazar@amd.com>, "Zhang,
 Hawking" <Hawking.Zhang@amd.com>, "Averineni, Sai Ankith"
 <SaiAnkith.Averineni@amd.com>
Subject: Re: [PATCH 1/2] drm/amdgpu: fix NULL dereference in mem_ecc_supported
 without VBIOS
Thread-Topic: [PATCH 1/2] drm/amdgpu: fix NULL dereference in
 mem_ecc_supported without VBIOS
Thread-Index: AQHdhtXsNXIH4gKj1UO1hckEIDJhFLdTN+mt
Date: Tue, 8 Dec 2026 14:46:11 +0000
Message-ID: <CH8PR12MB918461E4F1C51B60621475C9368C562@CH8PR12MB918461.namprd12.prod.outlook.com>
References: <d36ca8165b74713094655d790571baaa9b64159f.1796707799.git.praneeth.vallem@amd.com>
In-Reply-To: <d36ca8165b74713094655d790571baaa9b64159f.1796707799.git.praneeth.vallem@amd.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: MSIP_Label_2d0b1989-8fc8-4a69-bcac-d46889461ba5_Enabled=True;
 MSIP_Label_2d0b1989-8fc8-4a69-bcac-d46889461ba5_SiteId=3dd8961f-e488-4e60-8e11-a82d994e183d;
 MSIP_Label_2d0b1989-8fc8-4a69-bcac-d46889461ba5_SetDate=2026-12-08T14:46:11.836Z;
 MSIP_Label_2d0b1989-8fc8-4a69-bcac-d46889461ba5_Name=AMD
 Public; MSIP_Label_2d0b1989-8fc8-4a69-bcac-d46889461ba5_ContentBits=1;
 MSIP_Label_2d0b1989-8fc8-4a69-bcac-d46889461ba5_Method=Privileged; 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CH8PR12MB918461:EE_|MW3PR12MB4476:EE_
x-ms-office365-filtering-correlation-id: f21c2682-8c1c-4937-9c66-08df553a00a7
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|376014|23010399003|366016|1800799024|11063799006|261009223027099003|261009221227099003|18002099003|22082099003|56012099006|261021123027099003|261022105027099003|261022115727099003|261102123227099003|261028144727099003|261022075727099003|261021121427099003|261026121527099003|261026140227099003|10067099003|38070700021;
x-microsoft-antispam-message-info: 0iGU+KiksiSp1Y2dYKiXAknemZG4vjfWWEJFSH6votByXzmN/uZSFmPB0UrmJUKIXbgFOXlvVwfdIiHJwtYFJbXD7RN1WWvsHpomiPIm3BkzF/LyC1tjrXP1B/fearFhGln0o9yylD9baKn0eLRMPF37H09zKKntfwvVRpVZd8gJx8bA27s1DxCf0Y2MfD6FXnLYVfnU6K/0T3LuEtjuTS0kQwLogkddSRgzx83sUzKtbxRy6RzSV3MG6Ynf9m0sE/stTNnFr7YrMepkOAkVLii+QLR4GuABHkBubRHYfRtqcZMP/hefQ5srlshSoPgK9AYWkQPB/pm7xgLCMyFgx627vKhPmwK1WLF7pIMz3rnQ8V8xHJwj79NUG/AGBwH8dXiHGs8wE0lp68QfxeFFDG1E1Xh0o8f3C5Wn4uKatt1ht0oR9cC2uktST7Tm29teIv3hL1dVAdKcA9R1DcRnaVP4IFGRP8ha5Gy9KhsBZPXH+q7U587n5Ipa1K9XVdt/PNF9FQBD3T+VjZhBqwZ1gHyCC8TxWOzjb7ikQVEMUTxyW364KoAykFqW5sM73k2GMQBviczbRjK1zaidgo14IcbmzbM00wRvR8zwf31Kt5ej9kL+rsael25eZVeELtMfob7EGuxSIdHAX5aEbhJi95ouky76w6JWzFe9fp1uT7mqSQzWOk4aJ7dfijgf7c8POPdDQDzJVoMF8i+p7eRDFEr7ABbv/9bocktH3vqeoOY=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CH8PR12MB918461.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(11063799006)(261009223027099003)(261009221227099003)(18002099003)(22082099003)(56012099006)(261021123027099003)(261022105027099003)(261022115727099003)(261102123227099003)(261028144727099003)(261022075727099003)(261021121427099003)(261026121527099003)(261026140227099003)(10067099003)(38070700021);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-8859-1?Q?8GfhABmK37jrKd7HRyKTnp7QyS3ErZxzJ8s0wkRhacEhtDVx7KoHISdnOW?=
 =?iso-8859-1?Q?upChhzGE2DJ9Oohe3kYpRPkwmDmfyNQA7TV12LKkUSz4LIfbargT0ybI6n?=
 =?iso-8859-1?Q?QW7CusTonqDIB1S+Qsfd2rIqnEerDh7s3CVuiSdhNpGWGC1XuS/r3bY+rg?=
 =?iso-8859-1?Q?5+u+Rsc+e232NJFSQ2BUZPftn/H7I4//PfQOtoCO0EJo6ijfJkqV8MPANI?=
 =?iso-8859-1?Q?i9FngGZ2MMqH9yWyV2MyYFuo8Lsn84q9MjP9AQX6mjJK2anClMFZ6vV/QC?=
 =?iso-8859-1?Q?iR4Ix7FgsHZExER6kVVSEt6Vn8GopyB4FgMkOiLKeTho+AJzmY0aKxjdK8?=
 =?iso-8859-1?Q?2teHs2y8NZmH9N1yMoZ1Hbyfc7WxnwkPhs76mih52hpPA+qBRgigIo1pFo?=
 =?iso-8859-1?Q?wKFOIx23ko3xxsDbKALWcdQmfNujzXlprDHxuRKGXL7VEg9Dtb+ZGZ7UJh?=
 =?iso-8859-1?Q?u+GlpnxBxU+A9C2CN5Np97fP3W4ZKKOXrDrD+dUsudvNCIBqSYdtrtkdSO?=
 =?iso-8859-1?Q?1ktZOu1EYJmlxAOtt9QVz1xdzphFayuz/e9rPhg8BJifRqmnEl6Uqh9rzA?=
 =?iso-8859-1?Q?m7EFLP/GzTassExBY5yKIyhGEU0p7/i7VgS/4RY31rW0K3Ziq0yeZHDVRe?=
 =?iso-8859-1?Q?wqMkODXU0H/ex+2nFlBbP8Y0QPY3sROGV59hU5Qm4Sh2roIxG8ZXOWhYyV?=
 =?iso-8859-1?Q?Ip/OvWET7bBpTVKdUTZEWPcGwRIZLy/48cgvQ04TFy+d83Mk7QqJO9QA72?=
 =?iso-8859-1?Q?ZOO/28WP7FflvKQRsFkX5XJlY3x6xJ57U0ZWao8EOK7RbQlP71brPEyHCY?=
 =?iso-8859-1?Q?TxeLYQGcx3b8+jO790dURhRAKKxh3JqcutcslwwLk/1L0vC3DkhZVULRp+?=
 =?iso-8859-1?Q?FCbKsGfovWY6AWpoRF7r/s4cA1yBxL7aIF8BBx7GnTNYPGWR2hMbqkFMz0?=
 =?iso-8859-1?Q?CFJBnVuOAAkqCgcZl1seDox0lsx7j3jvNrlKtTQoA9REuTN7pMgI3YQnSH?=
 =?iso-8859-1?Q?o9HpiYdS9jZOCiiQqTp4WYX6eJqapuWwaZn3SzNkRcnP4wpabrcvN0iXkH?=
 =?iso-8859-1?Q?3YtTuDk4xhsC498EET6iZJmgvSgjv5hHBsCGmdXvLzbEQxAvacM3gvngAD?=
 =?iso-8859-1?Q?zs4UExy6fUtcv1DML1s6iwrEoy9jBhDOZr+pjz+HedS5xzey14iorPTAEf?=
 =?iso-8859-1?Q?Z2xrqt1y7y5W9SLJk82QIXGA0c/KOMP+tx6Vxw4XDbPIPLCudjDmTUWAug?=
 =?iso-8859-1?Q?QoR/wQFKMu+NVlHyA3u0HRQsZU9pWQii+1S4d46fc8y3ZiKpMeIS9n3rpl?=
 =?iso-8859-1?Q?PtQxH9ahFGY6IccGrS6c8uD+9QqIbit4Ma3YMATq7ooMfkyB2tlYIwkaZf?=
 =?iso-8859-1?Q?cQASqKiYPjQen/OXW55w6le/8wxG5fkwUl71coLse/qZfuNvn6648eKkKG?=
 =?iso-8859-1?Q?zu6a3cA0HjWDnMpg4cb/DnX+tMTo+7ppdkgbmuIA/hKgAoMAwhq3Gfkj3u?=
 =?iso-8859-1?Q?MwTFUe96MYwxV6uTdNDmsRBeb76MCvZDAvMhCi4jSR+tmzLUHJ06n5Slsn?=
 =?iso-8859-1?Q?Aw8i57GHJqcu9GyM/+qnf9VoGpcq3IsklifUiMxjUUpqvk6Y4TWfU7smPc?=
 =?iso-8859-1?Q?YCSGbS1v2/f/Om8M1Sp9wfkEB3DPcFz2p7Ohfcmxri8+HuS4N1CXbm/eh7?=
 =?iso-8859-1?Q?Lp3DpP/Dw1yUs1ftkJmRmATMXag4e97PC2yOYlYTR0yqUECSyp08NIgXoX?=
 =?iso-8859-1?Q?woMtymX6Zpe7EKXwxAiOkRMTsVkmJRtuKUSL8gg62DBMOPFRETApvi+WDB?=
 =?iso-8859-1?Q?+lJ1D46Shw=3D=3D?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CH8PR12MB918461.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f21c2682-8c1c-4937-9c66-08df553a00a7
X-MS-Exchange-CrossTenant-originalarrivaltime: 08 Dec 2026 14:46:11.7193 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: Vh0SyAW+adHG3WGrmGMwXUliWH54ps976lau/JSNXgId0jAdaiwqfJvOdqxbQXUtbKfMZL/UwLUV5TK7D9D1CQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW3PR12MB4476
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
X-Spam-Status: No, score=-16.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Reviewed-by: Harish Kasiviswanathan <Harish.Kasiviswanathan@amd.com>=0A=
=0A=
=0A=
=0A=
=0A=
=0A=
________________________________________=0A=
From: Vallem, Praneeth <Praneeth.Vallem@amd.com>=0A=
Sent: Tuesday, December 8, 2026 12:35 AM=0A=
To: amd-gfx@lists.freedesktop.org <amd-gfx@lists.freedesktop.org>=0A=
Cc: Deucher, Alexander <Alexander.Deucher@amd.com>; Koenig, Christian <Chri=
stian.Koenig@amd.com>; Lazar, Lijo <Lijo.Lazar@amd.com>; Zhang, Hawking <Ha=
wking.Zhang@amd.com>; Kasiviswanathan, Harish <Harish.Kasiviswanathan@amd.c=
om>; Averineni, Sai Ankith <SaiAnkith.Averineni@amd.com>=0A=
Subject: [PATCH 1/2] drm/amdgpu: fix NULL dereference in mem_ecc_supported =
without VBIOS=0A=
=0A=
=0A=
From: Praneeth Vallem <praneeth.vallem@amd.com>=0A=
=0A=
=0A=
=0A=
A multi-AID GPU in whole-GPU passthrough may come up without a VBIOS=0A=
=0A=
image (AMDGPU_VBIOS_OPTIONAL), which leaves mode_info.atom_context NULL.=0A=
=0A=
When the PSP does not report RAS capability, amdgpu_ras_check_supported()=
=0A=
=0A=
falls back to amdgpu_ras_query_ras_capablity_from_vbios(), which calls=0A=
=0A=
amdgpu_atomfirmware_mem_ecc_supported(). That helper passes the NULL=0A=
=0A=
atom_context to amdgpu_atom_parse_data_header() and the probe oopses:=0A=
=0A=
=0A=
=0A=
=A0 BUG: kernel NULL pointer dereference, address: 0000000000000020=0A=
=0A=
=A0 RIP: 0010:amdgpu_atom_parse_data_header+0xf/0xb0 [amdgpu]=0A=
=0A=
=A0 Call Trace:=0A=
=0A=
=A0=A0 amdgpu_atomfirmware_mem_ecc_supported+0x5f/0x100 [amdgpu]=0A=
=0A=
=A0=A0 amdgpu_ras_init+0x653/0x8f0 [amdgpu]=0A=
=0A=
=A0=A0 amdgpu_device_init+0x165d/0x2690 [amdgpu]=0A=
=0A=
=A0=A0 amdgpu_driver_load_kms+0x14/0x80 [amdgpu]=0A=
=0A=
=A0=A0 amdgpu_pci_probe+0x247/0x650 [amdgpu]=0A=
=0A=
=0A=
=0A=
Return false when there is no VBIOS image, as=0A=
=0A=
amdgpu_atomfirmware_asic_init() already does for a NULL atom_context.=0A=
=0A=
=0A=
=0A=
Fixes: cc0e91a75533 ("drm/amdgpu: Make VBIOS image read optional")=0A=
=0A=
Co-developed-by: Sai Ankith Averineni <SaiAnkith.Averineni@amd.com>=0A=
=0A=
Signed-off-by: Sai Ankith Averineni <SaiAnkith.Averineni@amd.com>=0A=
=0A=
Signed-off-by: Praneeth Vallem <praneeth.vallem@amd.com>=0A=
=0A=
---=0A=
=0A=
=A0drivers/gpu/drm/amd/amdgpu/amdgpu_atomfirmware.c | 6 +++++-=0A=
=0A=
=A01 file changed, 5 insertions(+), 1 deletion(-)=0A=
=0A=
=0A=
=0A=
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_atomfirmware.c b/drivers/gpu=
/drm/amd/amdgpu/amdgpu_atomfirmware.c=0A=
=0A=
index 6d97cf355de7..a0b361443aee 100644=0A=
=0A=
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_atomfirmware.c=0A=
=0A=
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_atomfirmware.c=0A=
=0A=
@@ -654,7 +654,8 @@ int amdgpu_atomfirmware_get_vram_info(struct amdgpu_dev=
ice *adev,=0A=
=0A=
=A0=0A=
=0A=
=A0/*=0A=
=0A=
=A0 * Return true if vbios enabled ecc by default, if umc info table is ava=
ilable=0A=
=0A=
- * or false if ecc is not enabled or umc info table is not available=0A=
=0A=
+ * or false if ecc is not enabled, umc info table is not available, or the=
re is=0A=
=0A=
+ * no vbios image at all (AMDGPU_VBIOS_OPTIONAL devices may run without on=
e)=0A=
=0A=
=A0 */=0A=
=0A=
=A0bool amdgpu_atomfirmware_mem_ecc_supported(struct amdgpu_device *adev)=
=0A=
=0A=
=A0{=0A=
=0A=
@@ -668,6 +669,9 @@ bool amdgpu_atomfirmware_mem_ecc_supported(struct amdgp=
u_device *adev)=0A=
=0A=
=A0=A0=A0=A0=A0=A0=A0=A0 u32 umc_config1;=0A=
=0A=
=A0=A0=A0=A0=A0=A0=A0=A0 adev->ras_default_ecc_enabled =3D false;=0A=
=0A=
=A0=0A=
=0A=
+=A0=A0=A0=A0=A0=A0 if (!mode_info->atom_context)=0A=
=0A=
+=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 return false;=0A=
=0A=
+=0A=
=0A=
=A0=A0=A0=A0=A0=A0=A0=A0 index =3D get_index_into_master_table(atom_master_=
list_of_data_tables_v2_1,=0A=
=0A=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 um=
c_info);=0A=
=0A=
=A0=0A=
=0A=
--=0A=
=0A=
2.43.0=0A=
=0A=
=0A=
=0A=
