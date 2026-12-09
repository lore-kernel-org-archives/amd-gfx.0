Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB69D606A31D
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 11:26:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=TO8gicME
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4B2CC1121F8;
	Wed,  9 Dec 2026 11:26:31 +0000 (UTC)
Received: from BN1PR04CU002.outbound.protection.outlook.com
 (mail-eastus2azon11010010.outbound.protection.outlook.com [52.101.56.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A4FC51121F8
 for <amd-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 11:26:25 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jXhN5cF1PVOzzWKweDPImXPmKi00uk+bbWxsiLCRnFOxuMEKr1Ii3mOer80KgJul7wYGB+lZYjM9nC0tN383ZyFulxY48m2IpRSOMqn6ir6OapSLarPkXaQY3w2CjFnuoO6JAUCy+Y/4mDkDO1vyZBr5DXfK4lGIL1OPLtrXbdQbVjm5cJ08rrD3JKPWmrSzP1zFg85hMMLFPT48bthrsDfroxUGlWtUPcATLyWJJy4XkmGeb9ROTNbRizTOOVPIgKIwQGJmcbF8XR9CpWpbI6amWhRS6e992Cdam7/vXU/ed9MR47YZ1vMFSzdfzlt3sjdxzweLeSr0r1ev9D/rMQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Lk0WnCU4DR7NjUx5Hv2YsG9l+6rIjj7d5yBWi8M9rws=;
 b=KsdtQLqIJaGlt/lpRwbOSEnC7ypDUKm0wP1I2lN7t4tPCyCCPvAcUMOEPD1rAFfWpYblG0S4UOKPrmvZaxAgPLkEIPQH7XtVXz4ESkW4jmjTh/+sOi2oyc86yTjnjBlyhBvCX9vrOrGJGfge3hmSpP64uT+YVY2BZrFPEqfYNAEYXlifbZQfUKH07I5UWo7JhQ7inPnONiW/Xu8V1253fdFBltmjJoWBpZM9UaYckq4h/wXV3eVtghRRO+ihVl+auUYwC6YS0Ma74rJ9Veum0UvMrciUdsxQZxjyk2RJRJnV/JsD2M+/PKmKzeBL9b/mhwjnmHpf0sC7n8Utu4dLXw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Lk0WnCU4DR7NjUx5Hv2YsG9l+6rIjj7d5yBWi8M9rws=;
 b=TO8gicMEvVaFAJYJ9rId8R1LfH4dLzTDij4RZjM4Vj3etM5WBC3k8Kb90EDn5QxqcyexW8Pt1Vd/Y1Th+CO9cK7xnYJFAGRdmvynvsUT0RyI7UTuwVmAYYMjVdKnU+difolxpCz0xQSVgcxLhkSIqy/4AF4rGGaLehWTc7wbW5E=
Received: from CH1PR12MB9598.namprd12.prod.outlook.com (2603:10b6:610:2ae::10)
 by FT1PR12MB266007.namprd12.prod.outlook.com (2603:10b6:170:26::19)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Wed, 9 Dec
 2026 11:26:22 +0000
Received: from CH1PR12MB9598.namprd12.prod.outlook.com
 ([fe80::1cf8:469b:2c4:1dd]) by CH1PR12MB9598.namprd12.prod.outlook.com
 ([fe80::1cf8:469b:2c4:1dd%5]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 11:26:22 +0000
From: "Indic, Vladimir" <Vladimir.Indic@amd.com>
To: "Six, Lancelot" <Lancelot.Six@amd.com>, "amd-gfx@lists.freedesktop.org"
 <amd-gfx@lists.freedesktop.org>
CC: "Ahmadi, Mohina" <Mohina.Ahmadi@amd.com>, "Cornwall, Jay"
 <Jay.Cornwall@amd.com>
Subject: Re: [PATCH v2 2/2] drm/amdkfd: gfx12.1 trap handler skip unallocated
 named barriers
Thread-Topic: [PATCH v2 2/2] drm/amdkfd: gfx12.1 trap handler skip unallocated
 named barriers
Thread-Index: AQHdh0285iQtcFhRtEmG9TsOUxf/4bdUkUOt
Date: Wed, 9 Dec 2026 11:26:22 +0000
Message-ID: <CH1PR12MB959818E73A4B511DB20B81A29A552@CH1PR12MB9598.namprd12.prod.outlook.com>
References: <20261208195234.217140-1-lancelot.six@amd.com>
 <20261208195234.217140-2-lancelot.six@amd.com>
In-Reply-To: <20261208195234.217140-2-lancelot.six@amd.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Enabled=True;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_SiteId=3dd8961f-e488-4e60-8e11-a82d994e183d;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_SetDate=2026-12-09T11:26:21.670Z;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Name=AMD
 General; MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_ContentBits=1;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Method=Standard; 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CH1PR12MB9598:EE_|FT1PR12MB266007:EE_
x-ms-office365-filtering-correlation-id: a5036dfe-e532-45bb-dd6f-08df55e740d9
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|366016|376014|23010399003|1800799024|8096899003|11063799006|4143699003|261009223027099003|18002099003|22082099003|261021121427099003|261102123227099003|261022075727099003|56012099006|261022105027099003|261026140227099003|261021123027099003|10067099003|261028144727099003|38070700021;
x-microsoft-antispam-message-info: Lg8OM0swsjvrku84VYIwyz8sSQuaEB5owUkGOPaHYBH+DUJFBHD+xRxBghUB+L4D0ZBv5h9VbYaqac1TS/Oq3i0lqfYAEuIX4rPFO0p7uMHJidtojAi3T0wjWd9kmFbJYiFnAL9J5hk11mTSqk2JiIdPJVZiJDLO7cMyXFv9GFSB7F4vc5Jxx5HetCSNkxONSroj9Snms/IW2C5TNfmGmeaNxKk3bRpOCnna9MKUW9/izyVsmbRyBc4wrQ5T8zyyekDO0PjXBMZrppMtGY4GEV4pLteOE2yHVjAinHayUlIBA+ysabhIMmzQ8awCuYWoq415pUsocIhmb9jNiq8OWMGbKM6QHMJheR6QpKK9+AALPGo/350tyuhq9M7vKHc+vEoFDKByFOsXUk5L24xGm7CrOzZDvFahvDANvY0MNCUe5XOYxzUCkdf3rOiABQb/OPdq/ivoTOZVl1DR7ai/Rf9MOB93CSKH3bG4feKqhCqER8nMiA4CDRIKe4oKVe1FvxQSGBCoQUVY6Z8T0syVoisSJ6H/zm9nmG+kHJMqWAbp83oE4i+fuqgkcrX9NoJoxNEoDRf3qzOk62YXZZVIjGCwb/0q2gjoJyrapnJzK6XgOcSqNcd8vOM51D7Xk8OBiu/kA37w3s06sIHaUf72eCNWijg0XL279PfyESxPdgHCj6xts9rDoz2VJHpeb0NPq1j7DDFw87o/nQeEnL1/DkpAAEf1OVYwS08DJEL9oZA=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CH1PR12MB9598.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(376014)(23010399003)(1800799024)(8096899003)(11063799006)(4143699003)(261009223027099003)(18002099003)(22082099003)(261021121427099003)(261102123227099003)(261022075727099003)(56012099006)(261022105027099003)(261026140227099003)(261021123027099003)(10067099003)(261028144727099003)(38070700021);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?ngNkfL+NF/eM6kC7pIhzILYdB3PvVWXrTx8rD+KOiGT+TDAs+G2+zsKLD8Zz?=
 =?us-ascii?Q?3MNGV/bIPq33YQi6TlcafCtOKB/MEY01+RhgVFHEBuAwpDoR2G/zIQ1QuJ9N?=
 =?us-ascii?Q?5J3zsmkzBr/a8NnAO2VlWy99wgOXeyMyNp8ZrwwIqw4EDPnVv1sd9WLm8JVn?=
 =?us-ascii?Q?4KMfDwaUlAFmHaKYeX6ASGd08BypDi1SkKNMOcfBkAmsvPQy6yHytUsquZlZ?=
 =?us-ascii?Q?gUlf4jJ/z/ZBZXCwVujTeduPsVEMvZd/nwqQGT02Bk7CrhJBJKMnGXT8yxrm?=
 =?us-ascii?Q?sl05vbs1m9my+N0iUyCjXi50aIqQ2L3TVGGrV2knoljfr9i8wrF8AepYmplf?=
 =?us-ascii?Q?TxHOve34+xqo263lrGYWyklBsxgCzAa3M81X6Px3cO7/zAuOgvW3kodc+pZK?=
 =?us-ascii?Q?kIdg1CtSdcP3ep+chpNSBR09SPoPyTM7mgFp6dO6xyPWXaV/8sOarUbVGeYZ?=
 =?us-ascii?Q?BqzuEzhL0XB9WZQTSlnUEvHqVm9TvgqSos4P16gYC3Q9wzHNTZjuvJlYaBll?=
 =?us-ascii?Q?RfY+Uf6mZ5KOAK698fPEt4vYcJFEmEzdcE26hePFR0GOZPSKtNCB6U9yejnO?=
 =?us-ascii?Q?C1lGBOhoq3St7FM0sw6Z6K+TBVSvNa6REc4gssaRkzfT8xpONWu70CYlMgza?=
 =?us-ascii?Q?yg2YtY15EtjhnHa3tjBAsn+GnU2NpZ0uI5pD+EBBq0+mBVxSGDDVu0gPKacU?=
 =?us-ascii?Q?QGGl0E98FTJJaCyH6aYnF/1IsUBJ4EY+31cwPK7NvkXZcLBqkkwxlmma2Cj1?=
 =?us-ascii?Q?FRE+YG409IV0ztKd8HSrWt7yl2Vvsmrav87WuIEKCv6VWCVNglf9kcO0OM1K?=
 =?us-ascii?Q?oHvSJ2Whx5cPzhPJkoDNF+5GSKCqkHxJpOp/M1ZDjeAVaZPxInjZ2MCnafdA?=
 =?us-ascii?Q?sVaBN5zHEw0rYAnKPPI5eq4cev6Toj/k33FGviL/CaWBx5h0fHLC7WrZVFon?=
 =?us-ascii?Q?fbVtHCEkmYg1LFHeZ3uy1XrcTpy08PejQgNrdnNqDp67Kff1OD1nwu/5Mltg?=
 =?us-ascii?Q?Uu393Ig2GdBvlaDFIsr5qH7N4GcOjPhDPbiBoCSJu/YPr8txdeIlDNgLMZ2c?=
 =?us-ascii?Q?JIf5sobSVS3W+l+vdwvU6ClttWXO6r56skYRMIG1tPsCyDcbKzy+nfPO9Jt4?=
 =?us-ascii?Q?ZqrVL1Y4rSqmf4RKGKTEESaF44DErKeHYwyvA/8nIxGmf2SkJQPOFcCC8S5B?=
 =?us-ascii?Q?0BA9P1AEPPbdNDYLs+23yoR6d+Olx+x5vW0C7HmO1bJC6lDz+iT2xh2qej5O?=
 =?us-ascii?Q?nF2Ie51MhlSHT/ptxNqxJ89aPANhT1Zzjv1k9ih/+DmaD/G6M12MT75VTmz2?=
 =?us-ascii?Q?VUfCM2xtjKTkvBphTX1rHbIIj92krMfbcNpVnfBARCm3hxl5Xczv8HTI0cSE?=
 =?us-ascii?Q?6LhKa3FmEjMetG9RS4Y2BLXt8np8mi0ve6IDextdQhMyWQf3sK3YCbT5hENG?=
 =?us-ascii?Q?RaYgzfIw572QNgBWJQPb8s2BIg0L/rCSXT3IB1Snq+b3jq+t66iJw1Xw6yrN?=
 =?us-ascii?Q?egstPWl6MHR3+/3r+4yFcWPVp9Nxt2aKdLSurkIcS/1urHAn/byyIKSftgxP?=
 =?us-ascii?Q?sfXFmXSUUKwhk1DRzARneo3GmCTgF9Dkq6JOsar7rFRuzUGh7hLOq7fiKY5a?=
 =?us-ascii?Q?xwP/4zPbXoW3ZoTHmeQ2eaB7be2fqm6glQmA6MJtZeBwRegNG8W+E9UTb9Jq?=
 =?us-ascii?Q?MbROckqfbwIQjHOnJsE9/bhYDXwO+poa0RvO/DCYitNekW3rRu6BZPhdvio6?=
 =?us-ascii?Q?3tlMM/kwhQ=3D=3D?=
Content-Type: multipart/alternative;
 boundary="_000_CH1PR12MB959818E73A4B511DB20B81A29A552CH1PR12MB9598namp_"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CH1PR12MB9598.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a5036dfe-e532-45bb-dd6f-08df55e740d9
X-MS-Exchange-CrossTenant-originalarrivaltime: 09 Dec 2026 11:26:22.3287 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: G9f/yc0Q4QpmfBNf3spehhOtSEGNnsmV2KLPWIdmZ878OxdJsslzxVAUNELpQU51nnsZfrMAVUWYJ4wydPBF7A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: FT1PR12MB266007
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	HTML_MESSAGE,INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--_000_CH1PR12MB959818E73A4B511DB20B81A29A552CH1PR12MB9598namp_
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable

AMD General

Hi Lance,

Thanks for the patch. LGTM, so approving.

One minor nit though: Instead of "// Check if the current barrier is part o=
f the allocated burriers", I think we should use "// Check if the current b=
arrier is part of the allocated barriers".

BR,
Vladimir

Reviewed-by: Vladimir Indic <vladimir.indic@amd.com>
________________________________
From: Six, Lancelot <Lancelot.Six@amd.com>
Sent: Tuesday, December 8, 2026 8:52 PM
To: amd-gfx@lists.freedesktop.org <amd-gfx@lists.freedesktop.org>
Cc: Six, Lancelot <Lancelot.Six@amd.com>; Ahmadi, Mohina <Mohina.Ahmadi@amd=
.com>; Indic, Vladimir <Vladimir.Indic@amd.com>; Cornwall, Jay <Jay.Cornwal=
l@amd.com>
Subject: [PATCH v2 2/2] drm/amdkfd: gfx12.1 trap handler skip unallocated n=
amed barriers

Restoring unallocated named barriers is invalid, and has unwanted side
effects.  When saving the named barriers, s_get_barrier_state indicates
the allocated named barrier count in bits 26:24.  Use this information
to be sure to not restore any barrier outside of the allocated range.

v2: - Add missing addequate Signed-off-by tags
    - Only rematerialize s_restore_size for gfx12.1 as gfx12 did not
      clobber it.

Signed-off-by: Lancelot SIX <lancelot.six@amd.com>
Co-developed-by: Mohina Ahmadi <Mohina.Ahmadi@amd.com>
Signed-off-by: Mohina Ahmadi <Mohina.Ahmadi@amd.com>
Cc: Vladimir Indic <vladimir.indic@amd.com>
Cc: Jay Cornwall <jay.cornwall@amd.com>
---
 .../gpu/drm/amd/amdkfd/cwsr_trap_handler.h    | 196 +++++++++---------
 .../amd/amdkfd/cwsr_trap_handler_gfx12.asm    |  13 ++
 2 files changed, 115 insertions(+), 94 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdkfd/cwsr_trap_handler.h b/drivers/gpu/d=
rm/amd/amdkfd/cwsr_trap_handler.h
index 9e4889f4ffbe9..0622a9563d399 100644
--- a/drivers/gpu/drm/amd/amdkfd/cwsr_trap_handler.h
+++ b/drivers/gpu/drm/amd/amdkfd/cwsr_trap_handler.h
@@ -5098,7 +5098,7 @@ static const uint32_t cwsr_trap_gfx12_1_0_rev_0_hex[]=
 =3D {
         0x018c0000, 0x00030000,
         0x807d847d, 0x8070ff70,
         0x00000400, 0xbf0a7b7d,
-       0xbfa2ffe9, 0xbfa0018e,
+       0xbfa2ffe9, 0xbfa00195,
         0xbef4007e, 0x8b75ff7f,
         0x01ffffff, 0xbef1007f,
         0xb8f20742, 0x84729972,
@@ -5243,68 +5243,72 @@ static const uint32_t cwsr_trap_gfx12_1_0_rev_0_hex=
[] =3D {
         0xb96ef812, 0xf4601bbb,
         0xf8000030, 0xbf8a0000,
         0xb96ef813, 0x8b6eff7f,
-       0x04000000, 0xbfa10024,
+       0x04000000, 0xbfa10029,
         0xf4601bbb, 0xf8000038,
         0xbf8a0000, 0xbf0d806e,
-       0xbfa1001f, 0x936eff6e,
+       0xbfa10024, 0x936eff6e,
         0x00070010, 0x8b6e6e6e,
         0xbfa10003, 0xbe804ec1,
         0x816ec16e, 0xbfa0fffb,
         0xbef800ff, 0x00000080,
         0xbefd0081, 0xf4601bbb,
         0xf0000000, 0xbfc70000,
-       0x80788478, 0x937eff6e,
-       0x00070004, 0x847e907e,
-       0x8c7d7e7d, 0xbe80517d,
-       0x917dff7d, 0x007f0000,
-       0x936eff6e, 0x00070010,
-       0x8b6e6e6e, 0xbfa10003,
-       0xbe804e7d, 0x816ec16e,
-       0xbfa0fffb, 0x807d817d,
-       0xbf08907d, 0xbfa1ffeb,
-       0xf4601bbb, 0xf800003c,
-       0xbfc70000, 0xbf0d806e,
-       0xbfa1000d, 0xbf0d9a7f,
-       0xbfa10002, 0xbf068180,
-       0xbe804fc4, 0xbf94fffc,
-       0xbfa10007, 0x936eff6e,
+       0x80788478, 0x9372ff6e,
+       0x00030018, 0x84728272,
+       0xbf08727d, 0xbfa20011,
+       0x937eff6e, 0x00070004,
+       0x847e907e, 0x8c7d7e7d,
+       0xbe80517d, 0x917dff7d,
+       0x007f0000, 0x936eff6e,
         0x00070010, 0x8b6e6e6e,
-       0xbfa10003, 0xbe804ec3,
+       0xbfa10003, 0xbe804e7d,
         0x816ec16e, 0xbfa0fffb,
-       0xf4601bbb, 0xf8000040,
-       0xbfc70000, 0xb96ef81a,
-       0xbefd006f, 0xbefe0070,
-       0xbeff0071, 0xb979f822,
-       0xb97b2011, 0x857b867b,
-       0xb97b0191, 0x857b827b,
-       0xb97bba11, 0xb973f801,
-       0xb8ee3b05, 0x806e816e,
-       0xbf0d9972, 0xbfa20002,
-       0x846e896e, 0xbfa00001,
-       0x846e8a6e, 0x806eff6e,
-       0x000001c0, 0x806e746e,
-       0x826f8075, 0xf4605c37,
-       0xf8000010, 0xf4605d37,
-       0xf8000020, 0xf4601e77,
-       0xf8000034, 0xbf8a0000,
-       0x856e9677, 0xb96e04a1,
-       0x856e9577, 0xb96e0421,
-       0x856e8e77, 0xb96e3021,
-       0x8b6dff6d, 0x01ffffff,
-       0x8bfe7e7e, 0x8bea6a6a,
-       0xb97af804, 0xb8eef802,
-       0xbf0c8b6e, 0xbfa20003,
-       0xbe804fc2, 0xbf94fffe,
-       0xbfa10001, 0xbe804ec4,
-       0xbf94fffc, 0x857a897a,
-       0xb97a0244, 0xbe804a6c,
+       0x807d817d, 0xbf08907d,
+       0xbfa1ffe6, 0xf4601bbb,
+       0xf800003c, 0xbfc70000,
+       0xbf0d806e, 0xbfa1000d,
+       0xbf0d9a7f, 0xbfa10002,
+       0xbf068180, 0xbe804fc4,
+       0xbf94fffc, 0xbfa10007,
+       0x936eff6e, 0x00070010,
+       0x8b6e6e6e, 0xbfa10003,
+       0xbe804ec3, 0x816ec16e,
+       0xbfa0fffb, 0xf4601bbb,
+       0xf8000040, 0xbfc70000,
+       0xb96ef81a, 0xbefd006f,
+       0xbefe0070, 0xbeff0071,
+       0xb979f822, 0xb97b2011,
+       0x857b867b, 0xb97b0191,
+       0x857b827b, 0xb97bba11,
+       0xb973f801, 0xb8f20742,
+       0x84729972, 0xb8ee3b05,
+       0x806e816e, 0xbf0d9972,
+       0xbfa20002, 0x846e896e,
+       0xbfa00001, 0x846e8a6e,
+       0x806eff6e, 0x000001c0,
+       0x806e746e, 0x826f8075,
+       0xf4605c37, 0xf8000010,
+       0xf4605d37, 0xf8000020,
+       0xf4601e77, 0xf8000034,
+       0xbf8a0000, 0x856e9677,
+       0xb96e04a1, 0x856e9577,
+       0xb96e0421, 0x856e8e77,
+       0xb96e3021, 0x8b6dff6d,
+       0x01ffffff, 0x8bfe7e7e,
+       0x8bea6a6a, 0xb97af804,
         0xb8eef802, 0xbf0c8b6e,
         0xbfa20003, 0xbe804fc2,
         0xbf94fffe, 0xbfa10001,
         0xbe804ec4, 0xbf94fffc,
-       0xbfb10000, 0xbf9f0000,
+       0x857a897a, 0xb97a0244,
+       0xbe804a6c, 0xb8eef802,
+       0xbf0c8b6e, 0xbfa20003,
+       0xbe804fc2, 0xbf94fffe,
+       0xbfa10001, 0xbe804ec4,
+       0xbf94fffc, 0xbfb10000,
         0xbf9f0000, 0xbf9f0000,
         0xbf9f0000, 0xbf9f0000,
+       0xbf9f0000, 0x00000000,
 };

 static const uint32_t cwsr_trap_gfx12_1_0_rev_1_hex[] =3D {
@@ -5796,7 +5800,7 @@ static const uint32_t cwsr_trap_gfx12_1_0_rev_1_hex[]=
 =3D {
         0x018c0000, 0x00030000,
         0x807d847d, 0x8070ff70,
         0x00000400, 0xbf0a7b7d,
-       0xbfa2ffe9, 0xbfa0018e,
+       0xbfa2ffe9, 0xbfa00195,
         0xbef4007e, 0x8b75ff7f,
         0x01ffffff, 0xbef1007f,
         0xb8f20742, 0x84729972,
@@ -5941,68 +5945,72 @@ static const uint32_t cwsr_trap_gfx12_1_0_rev_1_hex=
[] =3D {
         0xb96ef812, 0xf4601bbb,
         0xf8000030, 0xbf8a0000,
         0xb96ef813, 0x8b6eff7f,
-       0x04000000, 0xbfa10024,
+       0x04000000, 0xbfa10029,
         0xf4601bbb, 0xf8000038,
         0xbf8a0000, 0xbf0d806e,
-       0xbfa1001f, 0x936eff6e,
+       0xbfa10024, 0x936eff6e,
         0x00070010, 0x8b6e6e6e,
         0xbfa10003, 0xbe804ec1,
         0x816ec16e, 0xbfa0fffb,
         0xbef800ff, 0x00000080,
         0xbefd0081, 0xf4601bbb,
         0xf0000000, 0xbfc70000,
-       0x80788478, 0x937eff6e,
-       0x00070004, 0x847e907e,
-       0x8c7d7e7d, 0xbe80517d,
-       0x917dff7d, 0x007f0000,
-       0x936eff6e, 0x00070010,
-       0x8b6e6e6e, 0xbfa10003,
-       0xbe804e7d, 0x816ec16e,
-       0xbfa0fffb, 0x807d817d,
-       0xbf08907d, 0xbfa1ffeb,
-       0xf4601bbb, 0xf800003c,
-       0xbfc70000, 0xbf0d806e,
-       0xbfa1000d, 0xbf0d9a7f,
-       0xbfa10002, 0xbf068180,
-       0xbe804fc4, 0xbf94fffc,
-       0xbfa10007, 0x936eff6e,
+       0x80788478, 0x9372ff6e,
+       0x00030018, 0x84728272,
+       0xbf08727d, 0xbfa20011,
+       0x937eff6e, 0x00070004,
+       0x847e907e, 0x8c7d7e7d,
+       0xbe80517d, 0x917dff7d,
+       0x007f0000, 0x936eff6e,
         0x00070010, 0x8b6e6e6e,
-       0xbfa10003, 0xbe804ec3,
+       0xbfa10003, 0xbe804e7d,
         0x816ec16e, 0xbfa0fffb,
-       0xf4601bbb, 0xf8000040,
-       0xbfc70000, 0xb96ef81a,
-       0xbefd006f, 0xbefe0070,
-       0xbeff0071, 0xb979f822,
-       0xb97b2011, 0x857b867b,
-       0xb97b0191, 0x857b827b,
-       0xb97bba11, 0xb973f801,
-       0xb8ee3b05, 0x806e816e,
-       0xbf0d9972, 0xbfa20002,
-       0x846e896e, 0xbfa00001,
-       0x846e8a6e, 0x806eff6e,
-       0x000001c0, 0x806e746e,
-       0x826f8075, 0xf4605c37,
-       0xf8000010, 0xf4605d37,
-       0xf8000020, 0xf4601e77,
-       0xf8000034, 0xbf8a0000,
-       0x856e9677, 0xb96e04a1,
-       0x856e9577, 0xb96e0421,
-       0x856e8e77, 0xb96e3021,
-       0x8b6dff6d, 0x01ffffff,
-       0x8bfe7e7e, 0x8bea6a6a,
-       0xb97af804, 0xb8eef802,
-       0xbf0c8b6e, 0xbfa20003,
-       0xbe804fc2, 0xbf94fffe,
-       0xbfa10001, 0xbe804ec4,
-       0xbf94fffc, 0x857a897a,
-       0xb97a0244, 0xbe804a6c,
+       0x807d817d, 0xbf08907d,
+       0xbfa1ffe6, 0xf4601bbb,
+       0xf800003c, 0xbfc70000,
+       0xbf0d806e, 0xbfa1000d,
+       0xbf0d9a7f, 0xbfa10002,
+       0xbf068180, 0xbe804fc4,
+       0xbf94fffc, 0xbfa10007,
+       0x936eff6e, 0x00070010,
+       0x8b6e6e6e, 0xbfa10003,
+       0xbe804ec3, 0x816ec16e,
+       0xbfa0fffb, 0xf4601bbb,
+       0xf8000040, 0xbfc70000,
+       0xb96ef81a, 0xbefd006f,
+       0xbefe0070, 0xbeff0071,
+       0xb979f822, 0xb97b2011,
+       0x857b867b, 0xb97b0191,
+       0x857b827b, 0xb97bba11,
+       0xb973f801, 0xb8f20742,
+       0x84729972, 0xb8ee3b05,
+       0x806e816e, 0xbf0d9972,
+       0xbfa20002, 0x846e896e,
+       0xbfa00001, 0x846e8a6e,
+       0x806eff6e, 0x000001c0,
+       0x806e746e, 0x826f8075,
+       0xf4605c37, 0xf8000010,
+       0xf4605d37, 0xf8000020,
+       0xf4601e77, 0xf8000034,
+       0xbf8a0000, 0x856e9677,
+       0xb96e04a1, 0x856e9577,
+       0xb96e0421, 0x856e8e77,
+       0xb96e3021, 0x8b6dff6d,
+       0x01ffffff, 0x8bfe7e7e,
+       0x8bea6a6a, 0xb97af804,
         0xb8eef802, 0xbf0c8b6e,
         0xbfa20003, 0xbe804fc2,
         0xbf94fffe, 0xbfa10001,
         0xbe804ec4, 0xbf94fffc,
-       0xbfb10000, 0xbf9f0000,
+       0x857a897a, 0xb97a0244,
+       0xbe804a6c, 0xb8eef802,
+       0xbf0c8b6e, 0xbfa20003,
+       0xbe804fc2, 0xbf94fffe,
+       0xbfa10001, 0xbe804ec4,
+       0xbf94fffc, 0xbfb10000,
         0xbf9f0000, 0xbf9f0000,
         0xbf9f0000, 0xbf9f0000,
+       0xbf9f0000, 0x00000000,
 };

 static const uint32_t cwsr_trap_gfx13_hex[] =3D {
diff --git a/drivers/gpu/drm/amd/amdkfd/cwsr_trap_handler_gfx12.asm b/drive=
rs/gpu/drm/amd/amdkfd/cwsr_trap_handler_gfx12.asm
index 132e1a3e31633..f1c720a9e1293 100644
--- a/drivers/gpu/drm/amd/amdkfd/cwsr_trap_handler_gfx12.asm
+++ b/drivers/gpu/drm/amd/amdkfd/cwsr_trap_handler_gfx12.asm
@@ -124,6 +124,9 @@ var BARRIER_STATE_SIGNAL_SIZE                       =3D=
 7
 var BARRIER_STATE_MEMBER_OFFSET                 =3D 4
 var BARRIER_STATE_MEMBER_SIZE                   =3D 7
 var BARRIER_STATE_VALID_OFFSET                  =3D 0
+var BARRIER_STATE_ALLOC_OFFSET                 =3D 24
+var BARRIER_STATE_ALLOC_SIZE                   =3D 3
+var BARRIER_STATE_ALLOC_GRANULARITY            =3D 2

 #if RELAXED_SCHEDULING_IN_TRAP
 var TTMP11_SCHED_MODE_SHIFT                     =3D 26
@@ -1253,6 +1256,12 @@ L_RESTORE_NAMED_BARRIER_LOOP:
         s_wait_kmcnt    0
         s_add_u32       s_restore_mem_offset, s_restore_mem_offset, 0x4

+       // Check if the current barrier is part of the allocated burriers
+       s_bfe_u32       ttmp6, s_restore_tmp, (BARRIER_STATE_ALLOC_OFFSET |=
 (BARRIER_STATE_ALLOC_SIZE << 0x10))
+       s_lshl_b32      ttmp6, ttmp6, BARRIER_STATE_ALLOC_GRANULARITY
+       s_cmp_gt_u32    m0, ttmp6
+       s_cbranch_scc1  L_SKIP_GROUP_BARRIER_RESTORE
+
         // Restore named barrier member count.
         s_bfe_u32       exec_lo, s_restore_tmp, (BARRIER_STATE_MEMBER_OFFS=
ET | (BARRIER_STATE_MEMBER_SIZE << 16))
         s_lshl_b32      exec_lo, exec_lo, S_BARRIER_INIT_MEMBERCNT_SHIFT
@@ -1323,6 +1332,10 @@ L_SKIP_CLUSTER_BARRIER_RESTORE:
         // ttmp SR memory offset :
         // - gfx12:   size(VGPR)+size(SGPR)+0x40
         // - gfx12.5: size(VGPR)+size(SGPR)-0x40
+#if NUM_NAMED_BARRIERS
+       // ttmp6 (s_restore_size) is clobbered when restoring named barrier=
s.
+       get_wave_size2(s_restore_size)
+#endif
         get_vgpr_size_bytes(s_restore_ttmps_lo, s_restore_size)
         s_add_u32       s_restore_ttmps_lo, s_restore_ttmps_lo, (get_sgpr_=
size_bytes() + TTMP_SR_OFFSET_FROM_HWREG)
         s_add_u32       s_restore_ttmps_lo, s_restore_ttmps_lo, s_restore_=
base_addr_lo
--
2.53.0


--_000_CH1PR12MB959818E73A4B511DB20B81A29A552CH1PR12MB9598namp_
Content-Type: text/html; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable

<html>
<head>
<meta http-equiv=3D"Content-Type" content=3D"text/html; charset=3Dus-ascii"=
>
<style type=3D"text/css" style=3D"display:none;"> P {margin-top:0;margin-bo=
ttom:0;} </style>
</head>
<body dir=3D"ltr">
<div>
<div style=3D"font-family: Calibri; text-align: left; color: rgb(0, 0, 255)=
; margin-left: 5pt; font-size: 10pt;">
AMD General</div>
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 12pt; c=
olor: rgb(0, 0, 0);">
Hi Lance,</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 12pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 12pt; c=
olor: rgb(0, 0, 0);">
Thanks for the patch. LGTM, so approving.&nbsp;</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 12pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 12pt; c=
olor: rgb(0, 0, 0);">
One minor nit though: Instead of &quot;// Check if the current barrier is p=
art of the allocated
<b>burriers</b>&quot;, I think we should use<b> </b>&quot;// Check if the c=
urrent barrier is part of the allocated
<b>barriers</b>&quot;.</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 12pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 12pt; c=
olor: rgb(0, 0, 0);">
BR,</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 12pt; c=
olor: rgb(0, 0, 0);">
Vladimir</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 12pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 12pt; c=
olor: rgb(0, 0, 0);">
Reviewed-by: Vladimir Indic &lt;vladimir.indic@amd.com&gt;</div>
<div id=3D"appendonsend"></div>
<hr style=3D"display:inline-block;width:98%" tabindex=3D"-1">
<div id=3D"divRplyFwdMsg" dir=3D"ltr"><font face=3D"Calibri, sans-serif" st=
yle=3D"font-size:11pt" color=3D"#000000"><b>From:</b> Six, Lancelot &lt;Lan=
celot.Six@amd.com&gt;<br>
<b>Sent:</b> Tuesday, December 8, 2026 8:52 PM<br>
<b>To:</b> amd-gfx@lists.freedesktop.org &lt;amd-gfx@lists.freedesktop.org&=
gt;<br>
<b>Cc:</b> Six, Lancelot &lt;Lancelot.Six@amd.com&gt;; Ahmadi, Mohina &lt;M=
ohina.Ahmadi@amd.com&gt;; Indic, Vladimir &lt;Vladimir.Indic@amd.com&gt;; C=
ornwall, Jay &lt;Jay.Cornwall@amd.com&gt;<br>
<b>Subject:</b> [PATCH v2 2/2] drm/amdkfd: gfx12.1 trap handler skip unallo=
cated named barriers</font>
<div>&nbsp;</div>
</div>
<div class=3D"BodyFragment"><font size=3D"2"><span style=3D"font-size:11pt;=
">
<div class=3D"PlainText">Restoring unallocated named barriers is invalid, a=
nd has unwanted side<br>
effects.&nbsp; When saving the named barriers, s_get_barrier_state indicate=
s<br>
the allocated named barrier count in bits 26:24.&nbsp; Use this information=
<br>
to be sure to not restore any barrier outside of the allocated range.<br>
<br>
v2: - Add missing addequate Signed-off-by tags<br>
&nbsp;&nbsp;&nbsp; - Only rematerialize s_restore_size for gfx12.1 as gfx12=
 did not<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; clobber it.<br>
<br>
Signed-off-by: Lancelot SIX &lt;lancelot.six@amd.com&gt;<br>
Co-developed-by: Mohina Ahmadi &lt;Mohina.Ahmadi@amd.com&gt;<br>
Signed-off-by: Mohina Ahmadi &lt;Mohina.Ahmadi@amd.com&gt;<br>
Cc: Vladimir Indic &lt;vladimir.indic@amd.com&gt;<br>
Cc: Jay Cornwall &lt;jay.cornwall@amd.com&gt;<br>
---<br>
&nbsp;.../gpu/drm/amd/amdkfd/cwsr_trap_handler.h&nbsp;&nbsp;&nbsp; | 196 ++=
+++++++---------<br>
&nbsp;.../amd/amdkfd/cwsr_trap_handler_gfx12.asm&nbsp;&nbsp;&nbsp; |&nbsp; =
13 ++<br>
&nbsp;2 files changed, 115 insertions(+), 94 deletions(-)<br>
<br>
diff --git a/drivers/gpu/drm/amd/amdkfd/cwsr_trap_handler.h b/drivers/gpu/d=
rm/amd/amdkfd/cwsr_trap_handler.h<br>
index 9e4889f4ffbe9..0622a9563d399 100644<br>
--- a/drivers/gpu/drm/amd/amdkfd/cwsr_trap_handler.h<br>
+++ b/drivers/gpu/drm/amd/amdkfd/cwsr_trap_handler.h<br>
@@ -5098,7 +5098,7 @@ static const uint32_t cwsr_trap_gfx12_1_0_rev_0_hex[]=
 =3D {<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x018c0000, 0x00030000,<br=
>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x807d847d, 0x8070ff70,<br=
>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x00000400, 0xbf0a7b7d,<br=
>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbfa2ffe9, 0xbfa0018e,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbfa2ffe9, 0xbfa00195,<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbef4007e, 0x8b75ff7f,<br=
>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x01ffffff, 0xbef1007f,<br=
>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xb8f20742, 0x84729972,<br=
>
@@ -5243,68 +5243,72 @@ static const uint32_t cwsr_trap_gfx12_1_0_rev_0_hex=
[] =3D {<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xb96ef812, 0xf4601bbb,<br=
>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xf8000030, 0xbf8a0000,<br=
>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xb96ef813, 0x8b6eff7f,<br=
>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x04000000, 0xbfa10024,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x04000000, 0xbfa10029,<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xf4601bbb, 0xf8000038,<br=
>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbf8a0000, 0xbf0d806e,<br=
>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbfa1001f, 0x936eff6e,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbfa10024, 0x936eff6e,<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x00070010, 0x8b6e6e6e,<br=
>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbfa10003, 0xbe804ec1,<br=
>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x816ec16e, 0xbfa0fffb,<br=
>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbef800ff, 0x00000080,<br=
>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbefd0081, 0xf4601bbb,<br=
>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xf0000000, 0xbfc70000,<br=
>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x80788478, 0x937eff6e,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x00070004, 0x847e907e,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x8c7d7e7d, 0xbe80517d,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x917dff7d, 0x007f0000,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x936eff6e, 0x00070010,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x8b6e6e6e, 0xbfa10003,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbe804e7d, 0x816ec16e,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbfa0fffb, 0x807d817d,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbf08907d, 0xbfa1ffeb,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xf4601bbb, 0xf800003c,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbfc70000, 0xbf0d806e,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbfa1000d, 0xbf0d9a7f,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbfa10002, 0xbf068180,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbe804fc4, 0xbf94fffc,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbfa10007, 0x936eff6e,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x80788478, 0x9372ff6e,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x00030018, 0x84728272,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbf08727d, 0xbfa20011,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x937eff6e, 0x00070004,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x847e907e, 0x8c7d7e7d,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbe80517d, 0x917dff7d,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x007f0000, 0x936eff6e,<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x00070010, 0x8b6e6e6e,<br=
>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbfa10003, 0xbe804ec3,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbfa10003, 0xbe804e7d,<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x816ec16e, 0xbfa0fffb,<br=
>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xf4601bbb, 0xf8000040,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbfc70000, 0xb96ef81a,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbefd006f, 0xbefe0070,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbeff0071, 0xb979f822,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xb97b2011, 0x857b867b,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xb97b0191, 0x857b827b,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xb97bba11, 0xb973f801,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xb8ee3b05, 0x806e816e,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbf0d9972, 0xbfa20002,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x846e896e, 0xbfa00001,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x846e8a6e, 0x806eff6e,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x000001c0, 0x806e746e,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x826f8075, 0xf4605c37,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xf8000010, 0xf4605d37,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xf8000020, 0xf4601e77,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xf8000034, 0xbf8a0000,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x856e9677, 0xb96e04a1,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x856e9577, 0xb96e0421,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x856e8e77, 0xb96e3021,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x8b6dff6d, 0x01ffffff,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x8bfe7e7e, 0x8bea6a6a,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xb97af804, 0xb8eef802,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbf0c8b6e, 0xbfa20003,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbe804fc2, 0xbf94fffe,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbfa10001, 0xbe804ec4,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbf94fffc, 0x857a897a,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xb97a0244, 0xbe804a6c,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x807d817d, 0xbf08907d,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbfa1ffe6, 0xf4601bbb,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xf800003c, 0xbfc70000,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbf0d806e, 0xbfa1000d,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbf0d9a7f, 0xbfa10002,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbf068180, 0xbe804fc4,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbf94fffc, 0xbfa10007,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x936eff6e, 0x00070010,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x8b6e6e6e, 0xbfa10003,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbe804ec3, 0x816ec16e,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbfa0fffb, 0xf4601bbb,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xf8000040, 0xbfc70000,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xb96ef81a, 0xbefd006f,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbefe0070, 0xbeff0071,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xb979f822, 0xb97b2011,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x857b867b, 0xb97b0191,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x857b827b, 0xb97bba11,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xb973f801, 0xb8f20742,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x84729972, 0xb8ee3b05,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x806e816e, 0xbf0d9972,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbfa20002, 0x846e896e,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbfa00001, 0x846e8a6e,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x806eff6e, 0x000001c0,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x806e746e, 0x826f8075,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xf4605c37, 0xf8000010,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xf4605d37, 0xf8000020,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xf4601e77, 0xf8000034,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbf8a0000, 0x856e9677,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xb96e04a1, 0x856e9577,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xb96e0421, 0x856e8e77,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xb96e3021, 0x8b6dff6d,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x01ffffff, 0x8bfe7e7e,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x8bea6a6a, 0xb97af804,<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xb8eef802, 0xbf0c8b6e,<br=
>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbfa20003, 0xbe804fc2,<br=
>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbf94fffe, 0xbfa10001,<br=
>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbe804ec4, 0xbf94fffc,<br=
>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbfb10000, 0xbf9f0000,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x857a897a, 0xb97a0244,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbe804a6c, 0xb8eef802,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbf0c8b6e, 0xbfa20003,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbe804fc2, 0xbf94fffe,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbfa10001, 0xbe804ec4,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbf94fffc, 0xbfb10000,<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbf9f0000, 0xbf9f0000,<br=
>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbf9f0000, 0xbf9f0000,<br=
>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbf9f0000, 0x00000000,<br>
&nbsp;};<br>
&nbsp;<br>
&nbsp;static const uint32_t cwsr_trap_gfx12_1_0_rev_1_hex[] =3D {<br>
@@ -5796,7 +5800,7 @@ static const uint32_t cwsr_trap_gfx12_1_0_rev_1_hex[]=
 =3D {<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x018c0000, 0x00030000,<br=
>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x807d847d, 0x8070ff70,<br=
>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x00000400, 0xbf0a7b7d,<br=
>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbfa2ffe9, 0xbfa0018e,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbfa2ffe9, 0xbfa00195,<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbef4007e, 0x8b75ff7f,<br=
>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x01ffffff, 0xbef1007f,<br=
>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xb8f20742, 0x84729972,<br=
>
@@ -5941,68 +5945,72 @@ static const uint32_t cwsr_trap_gfx12_1_0_rev_1_hex=
[] =3D {<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xb96ef812, 0xf4601bbb,<br=
>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xf8000030, 0xbf8a0000,<br=
>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xb96ef813, 0x8b6eff7f,<br=
>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x04000000, 0xbfa10024,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x04000000, 0xbfa10029,<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xf4601bbb, 0xf8000038,<br=
>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbf8a0000, 0xbf0d806e,<br=
>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbfa1001f, 0x936eff6e,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbfa10024, 0x936eff6e,<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x00070010, 0x8b6e6e6e,<br=
>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbfa10003, 0xbe804ec1,<br=
>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x816ec16e, 0xbfa0fffb,<br=
>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbef800ff, 0x00000080,<br=
>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbefd0081, 0xf4601bbb,<br=
>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xf0000000, 0xbfc70000,<br=
>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x80788478, 0x937eff6e,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x00070004, 0x847e907e,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x8c7d7e7d, 0xbe80517d,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x917dff7d, 0x007f0000,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x936eff6e, 0x00070010,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x8b6e6e6e, 0xbfa10003,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbe804e7d, 0x816ec16e,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbfa0fffb, 0x807d817d,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbf08907d, 0xbfa1ffeb,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xf4601bbb, 0xf800003c,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbfc70000, 0xbf0d806e,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbfa1000d, 0xbf0d9a7f,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbfa10002, 0xbf068180,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbe804fc4, 0xbf94fffc,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbfa10007, 0x936eff6e,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x80788478, 0x9372ff6e,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x00030018, 0x84728272,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbf08727d, 0xbfa20011,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x937eff6e, 0x00070004,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x847e907e, 0x8c7d7e7d,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbe80517d, 0x917dff7d,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x007f0000, 0x936eff6e,<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x00070010, 0x8b6e6e6e,<br=
>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbfa10003, 0xbe804ec3,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbfa10003, 0xbe804e7d,<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x816ec16e, 0xbfa0fffb,<br=
>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xf4601bbb, 0xf8000040,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbfc70000, 0xb96ef81a,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbefd006f, 0xbefe0070,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbeff0071, 0xb979f822,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xb97b2011, 0x857b867b,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xb97b0191, 0x857b827b,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xb97bba11, 0xb973f801,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xb8ee3b05, 0x806e816e,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbf0d9972, 0xbfa20002,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x846e896e, 0xbfa00001,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x846e8a6e, 0x806eff6e,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x000001c0, 0x806e746e,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x826f8075, 0xf4605c37,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xf8000010, 0xf4605d37,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xf8000020, 0xf4601e77,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xf8000034, 0xbf8a0000,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x856e9677, 0xb96e04a1,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x856e9577, 0xb96e0421,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x856e8e77, 0xb96e3021,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x8b6dff6d, 0x01ffffff,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x8bfe7e7e, 0x8bea6a6a,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xb97af804, 0xb8eef802,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbf0c8b6e, 0xbfa20003,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbe804fc2, 0xbf94fffe,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbfa10001, 0xbe804ec4,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbf94fffc, 0x857a897a,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xb97a0244, 0xbe804a6c,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x807d817d, 0xbf08907d,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbfa1ffe6, 0xf4601bbb,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xf800003c, 0xbfc70000,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbf0d806e, 0xbfa1000d,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbf0d9a7f, 0xbfa10002,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbf068180, 0xbe804fc4,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbf94fffc, 0xbfa10007,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x936eff6e, 0x00070010,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x8b6e6e6e, 0xbfa10003,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbe804ec3, 0x816ec16e,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbfa0fffb, 0xf4601bbb,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xf8000040, 0xbfc70000,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xb96ef81a, 0xbefd006f,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbefe0070, 0xbeff0071,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xb979f822, 0xb97b2011,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x857b867b, 0xb97b0191,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x857b827b, 0xb97bba11,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xb973f801, 0xb8f20742,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x84729972, 0xb8ee3b05,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x806e816e, 0xbf0d9972,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbfa20002, 0x846e896e,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbfa00001, 0x846e8a6e,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x806eff6e, 0x000001c0,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x806e746e, 0x826f8075,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xf4605c37, 0xf8000010,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xf4605d37, 0xf8000020,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xf4601e77, 0xf8000034,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbf8a0000, 0x856e9677,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xb96e04a1, 0x856e9577,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xb96e0421, 0x856e8e77,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xb96e3021, 0x8b6dff6d,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x01ffffff, 0x8bfe7e7e,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x8bea6a6a, 0xb97af804,<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xb8eef802, 0xbf0c8b6e,<br=
>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbfa20003, 0xbe804fc2,<br=
>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbf94fffe, 0xbfa10001,<br=
>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbe804ec4, 0xbf94fffc,<br=
>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbfb10000, 0xbf9f0000,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x857a897a, 0xb97a0244,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbe804a6c, 0xb8eef802,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbf0c8b6e, 0xbfa20003,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbe804fc2, 0xbf94fffe,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbfa10001, 0xbe804ec4,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbf94fffc, 0xbfb10000,<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbf9f0000, 0xbf9f0000,<br=
>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbf9f0000, 0xbf9f0000,<br=
>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbf9f0000, 0x00000000,<br>
&nbsp;};<br>
&nbsp;<br>
&nbsp;static const uint32_t cwsr_trap_gfx13_hex[] =3D {<br>
diff --git a/drivers/gpu/drm/amd/amdkfd/cwsr_trap_handler_gfx12.asm b/drive=
rs/gpu/drm/amd/amdkfd/cwsr_trap_handler_gfx12.asm<br>
index 132e1a3e31633..f1c720a9e1293 100644<br>
--- a/drivers/gpu/drm/amd/amdkfd/cwsr_trap_handler_gfx12.asm<br>
+++ b/drivers/gpu/drm/amd/amdkfd/cwsr_trap_handler_gfx12.asm<br>
@@ -124,6 +124,9 @@ var BARRIER_STATE_SIGNAL_SIZE&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; =3D 7<br>
&nbsp;var BARRIER_STATE_MEMBER_OFFSET&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; =3D 4<br>
&nbsp;var BARRIER_STATE_MEMBER_SIZE&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbs=
p;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; =3D 7<=
br>
&nbsp;var BARRIER_STATE_VALID_OFFSET&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; =3D 0<br>
+var BARRIER_STATE_ALLOC_OFFSET&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; =3D 24<br>
+var BARRIER_STATE_ALLOC_SIZE&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbs=
p;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; =3D 3<br>
+var BARRIER_STATE_ALLOC_GRANULARITY&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp; =3D 2<br>
&nbsp;<br>
&nbsp;#if RELAXED_SCHEDULING_IN_TRAP<br>
&nbsp;var TTMP11_SCHED_MODE_SHIFT&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp; =3D 26<br>
@@ -1253,6 +1256,12 @@ L_RESTORE_NAMED_BARRIER_LOOP:<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; s_wait_kmcnt&nbsp;&nbsp;&n=
bsp; 0<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; s_add_u32&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp;&nbsp; s_restore_mem_offset, s_restore_mem_offset, 0x4<br>
&nbsp;<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; // Check if the current barrier is pa=
rt of the allocated burriers<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; s_bfe_u32&nbsp;&nbsp;&nbsp;&nbsp;&nbs=
p;&nbsp; ttmp6, s_restore_tmp, (BARRIER_STATE_ALLOC_OFFSET | (BARRIER_STATE=
_ALLOC_SIZE &lt;&lt; 0x10))<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; s_lshl_b32&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp; ttmp6, ttmp6, BARRIER_STATE_ALLOC_GRANULARITY<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; s_cmp_gt_u32&nbsp;&nbsp;&nbsp; m0, tt=
mp6<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; s_cbranch_scc1&nbsp; L_SKIP_GROUP_BAR=
RIER_RESTORE<br>
+<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; // Restore named barrier m=
ember count.<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; s_bfe_u32&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp;&nbsp; exec_lo, s_restore_tmp, (BARRIER_STATE_MEMBER_OFFSET | =
(BARRIER_STATE_MEMBER_SIZE &lt;&lt; 16))<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; s_lshl_b32&nbsp;&nbsp;&nbs=
p;&nbsp;&nbsp; exec_lo, exec_lo, S_BARRIER_INIT_MEMBERCNT_SHIFT<br>
@@ -1323,6 +1332,10 @@ L_SKIP_CLUSTER_BARRIER_RESTORE:<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; // ttmp SR memory offset :=
<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; // - gfx12:&nbsp;&nbsp; si=
ze(VGPR)+size(SGPR)+0x40<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; // - gfx12.5: size(VGPR)+s=
ize(SGPR)-0x40<br>
+#if NUM_NAMED_BARRIERS<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; // ttmp6 (s_restore_size) is clobbere=
d when restoring named barriers.<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; get_wave_size2(s_restore_size)<br>
+#endif<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; get_vgpr_size_bytes(s_rest=
ore_ttmps_lo, s_restore_size)<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; s_add_u32&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp;&nbsp; s_restore_ttmps_lo, s_restore_ttmps_lo, (get_sgpr_size_=
bytes() + TTMP_SR_OFFSET_FROM_HWREG)<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; s_add_u32&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp;&nbsp; s_restore_ttmps_lo, s_restore_ttmps_lo, s_restore_base_=
addr_lo<br>
-- <br>
2.53.0<br>
<br>
</div>
</span></font></div>
</body>
</html>

--_000_CH1PR12MB959818E73A4B511DB20B81A29A552CH1PR12MB9598namp_--
