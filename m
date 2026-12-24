Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59A32606A31A
	for <amd-gfx@archiver.kernel.org>; Thu, 24 Dec 2026 11:38:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=h2QXFtCc
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E7FA510E173;
	Thu, 24 Dec 2026 11:38:51 +0000 (UTC)
Received: from CY3PR05CU001.outbound.protection.outlook.com
 (mail-westcentralusazon11013037.outbound.protection.outlook.com
 [40.93.201.37])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6AD9710E173
 for <amd-gfx@lists.freedesktop.org>; Thu, 24 Dec 2026 11:38:46 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=T89LZG/fCLbUL5EUVpwG1kQ6eHxfBz2HaZX8yswXIapskJrz06A/De7WdIHlmeg86hrlsrYSE8KGfJCWzji15z/bxt5+MvGv7gf/knH0lkD2qokhpRDHdd5WFgW8ekgZiMH+3mcNKrKfo8ghGIQXDghFzz1UJFrX5QCFESiwev3XWpoVNiwtTnrccHuYRKDcfhX/qfImSZObpjhxpX2Q0AQoaEnQ7RBptkVCRnrpK+/H0mfk/pA77EIaYUB7ecSxHihPtzFw8F21ssvbtWZ43Dz9gCUPQAuwA5rv1jpotMND11mx1oeG7minf1DjbWmu8sDSUAq3I9VRulx/UBvAdw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=KjqCjj6/18Z+UJpHsEjl66zMLLpO5dhx6zxuz99BMio=;
 b=wdN9XEPusfS0EbuD2gOtX4cin1vs+9SaYbkzZ25lZUtl5QXTEZJICSie040XBe3wtZ0UBmRTff+vUlkfIzI07FbBfpvCgX+EeO7oFQIQw2Wxd3oo/xEY3+Lu4taWe/0LGwbyMsofbWrWPFcJLlFR69sDywknOLte7HbkUNzpktaUAUsZKCYevaZ7fr2OngbS3iQYgiijH83BKDus9PV286hLOepDyKa7ltXoSEokg+WDei87ghake5KcqYW79GnQfXP1NTH4OFvYY2NsXyvNR6v8m0eiJd4dXqy7HTGfYZ7YtQWuLsiq0R4SLkmRuE99r8aCaSIy7ZCZUEkOJDpMrw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=KjqCjj6/18Z+UJpHsEjl66zMLLpO5dhx6zxuz99BMio=;
 b=h2QXFtCc2FyLJjxCZVaeGA4h7JPDVwaO9OcGdMt9nDzU61CeHufmdg8KbU4IsKv6R5WTVSiIo7KIGRLquEs8dmc8V9Pucu52uQAVYa4Grgc6z9s4XRvJyBn5uLHVxvY1Xgb70nv46mkTRQenNXTdeQnmcnlJ5EOgVj79VX3eF7M=
Received: from BN7PPFFF39339DD.namprd12.prod.outlook.com
 (2603:10b6:40f:fc02::6eb) by DM4PR12MB7624.namprd12.prod.outlook.com
 (2603:10b6:8:107::11) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Thu, 24 Dec
 2026 11:38:43 +0000
Received: from BN7PPFFF39339DD.namprd12.prod.outlook.com
 ([fe80::d25f:fba9:d233:3bf7]) by BN7PPFFF39339DD.namprd12.prod.outlook.com
 ([fe80::d25f:fba9:d233:3bf7%7]) with mapi id 15.21.0731.011; Thu, 24 Dec 2026
 11:38:42 +0000
From: "Zhang, Hawking" <Hawking.Zhang@amd.com>
To: "Liu, Xiang(Dean)" <Xiang.Liu@amd.com>, "amd-gfx@lists.freedesktop.org"
 <amd-gfx@lists.freedesktop.org>
CC: "Zhou1, Tao" <Tao.Zhou1@amd.com>, "Yang, Stanley" <Stanley.Yang@amd.com>, 
 "Chai, Thomas" <YiPeng.Chai@amd.com>
Subject: RE: [PATCH] drm/amdgpu/ras: Fix MCE FRU text guard placement
Thread-Topic: [PATCH] drm/amdgpu/ras: Fix MCE FRU text guard placement
Thread-Index: AQHdk1YnBic2q1ofB0aAPSnwc9fuA7dsD+VA
Date: Thu, 24 Dec 2026 11:38:42 +0000
Message-ID: <BN7PPFFF39339DDC82AD3C4FF67DDCAA34AFC26A@BN7PPFFF39339DD.namprd12.prod.outlook.com>
References: <20261224032229.486605-1-xiang.liu@amd.com>
In-Reply-To: <20261224032229.486605-1-xiang.liu@amd.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Enabled=True;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_SiteId=3dd8961f-e488-4e60-8e11-a82d994e183d;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_SetDate=2026-12-24T11:38:24.0000000Z;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Name=AMD General
 v26; MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_ContentBits=3;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Method=Standard
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: BN7PPFFF39339DD:EE_|DM4PR12MB7624:EE_
x-ms-office365-filtering-correlation-id: 26ee9721-fe82-4759-9aca-08df61b27669
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|1800799024|366016|23010399003|261223233116899003|376014|22082099003|18002099003|38070700021|10067099003|261028144727099003|261022105027099003|261026121527099003|261026140227099003|261021121427099003|261021123027099003|261102123227099003|261009223027099003|56012099006|11063799006;
x-microsoft-antispam-message-info: qfzjVec+G2wpzmCNxr3Bp8j4/CnK0VhNjkB1Uv4sINn+TpYx96dZEi7COg+zJyxSoykEtWp0yZUxzFWEp+urQFKLHgx5pVuwlaZyIkP5alhC8IVfJWlMXTsQr0Ec0L083gDTVuHqNO+rzD1yt+k/0EjAVDtH5xR5HDKGi0eR1GlEb7RzM+M6a1gROAB3S6G6ucFbcbzKE0qeZmXciQLtDDlunimCkNSyCw8wCOUs7V4V6JJv4Kdz7F6ce0j/rWWXUQgwVnZAzItl9NMmSO3tHwhI3AE4fVp6SpdtfuxsPlLZh2LzFvyrf53b2KG0tx8acoXcPtfbTyEtPV6z4PAg+cYUFUyiOyecL+ZMF2NDA1cUu3CV0awvX9e2iNnS0KWR4ZKhhkIq7h7kCNXkfXFH2MEIOhKxQaO/fUQb4HaeEPjPfjxOu9yW5LXwXOE68GPCNYHf4XRgScl2HpK7rer0p6fYXbCBmbLQP3honRmKnecPDX7wwQRerjoc64buBKX5CD+35M3joaOG/3LebFxgytVzZQrR8RYT9BSooX7AoxOQI1y9uLs+mbJM4YgWYiXLDr1hpySXX9m6KeD4ruQRJ2D3FwbB4BrNVxgETqHTsAnZmNQFdg1b0S5RpcM7WJClwUNU2fVV3i502Vx0FbTSol1Fkt6geJue1Zb7DC4z55xauDawlx7AZG2PKkG2FsLdByw9LZaNsCkYueDtpNTINfWrJzYf5qxS73SGNVFlRQ8=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN7PPFFF39339DD.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(23010399003)(261223233116899003)(376014)(22082099003)(18002099003)(38070700021)(10067099003)(261028144727099003)(261022105027099003)(261026121527099003)(261026140227099003)(261021121427099003)(261021123027099003)(261102123227099003)(261009223027099003)(56012099006)(11063799006);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?sgiEMUvcQPcGPsitWpKYjGfQDyyTqLipCynS2b5L5p+YN1olahtEfGq733g0?=
 =?us-ascii?Q?RV6zLLJH5XzU1Hz9frl5EoQ2brzd7pTb1d6mVNyjOeUwe9DVttQab4HAmrRJ?=
 =?us-ascii?Q?SnyEgmPOObxPdwserCUwN5b3yBzwzYBvLFzd84+EHDWk4PguMq2IVEod62/i?=
 =?us-ascii?Q?hnZWYuvCXlxm5RjdA7xCsx4hJnkkDiLin0IxJpF3HyHwl0izxRRXdoxdEbhq?=
 =?us-ascii?Q?xWnD7JuIIP3hZmI88ZXRSqdMGKoD0ImHxFYKZLeXyqiptIe3x3nBOx4vp5Kc?=
 =?us-ascii?Q?2dLVln9HNc1s0+Tg45POcCJ5lfHU+2V9VHsnksQ3Nn/jhLqXR+ppY9EldjMy?=
 =?us-ascii?Q?KRAAW9xxKCOpO/8ymBfWdd5MkMdDUm/SZHtZCkP2YhKzv5dcIkpszYysDIO6?=
 =?us-ascii?Q?TmiHLoUvmHp9Z1a//qOeTFL445QA+vHRqcHQLFOD7xS38wTwTOqF7Rnr6MRS?=
 =?us-ascii?Q?5qijhwJV9t7seoNlfUxgFLorZb1djlqRlsjbEqp5+n//VO9BWoVdxUAzDTb6?=
 =?us-ascii?Q?S2p0AWz8eswtpHcam+6MAGjTP+GhU67kcPmS6EqIe6TluqM/eiTjkYABCwTB?=
 =?us-ascii?Q?BVQdxKoqxhrvg4ToJe93q+ynyDtLkKSDTmd/gdLOs7Rnx58H5xSM7+s+wFTN?=
 =?us-ascii?Q?UYkADueECbidqWYrkIhyLomLEmgUxITOGZvh0UwLzTU5EZ8u3Jlc8o4q1agQ?=
 =?us-ascii?Q?PGr4Fb0pYlsnvLqew0YbzlxLnTfxAqMMmlKAhFt1lm+oVGS+EEi1fBBR3akd?=
 =?us-ascii?Q?Q3fwkqhCXO1Ioom3PEFA7/DC3Sm8nh7as5mz4oxhmOSN9j+jUxGAy/Fn0tg/?=
 =?us-ascii?Q?TNWeMXQxyqb3/itsJh71AtzBn5D5stSc94YaEz1z8eNnGWGFoHKmqHC2Z6AV?=
 =?us-ascii?Q?JV7n/JXCOUH9D3f7AqKaZ5sNxmhfc6sGngl/LBD9p5DnMnc8IM/ADk5adryC?=
 =?us-ascii?Q?yXWe6a7D+CJPEozoIsOGKrUS4Zf6wBK9cmtV11Veok5v4luGmpCj7aUzbnRN?=
 =?us-ascii?Q?Uu0SyHgUOHb4LiTXZO63oEO7EblFCywVHdYNPx9+x9ay1IaNFmXOBTsITeWr?=
 =?us-ascii?Q?3l1ClL0zKOJa+Wv1XuDpgK5TyYyMV0FvkVC3ul2IP9csyrashtXkZWJPb0yh?=
 =?us-ascii?Q?g8jSMm25g0bkzi6pG+6R2D1cQPXJcRsjIyde2kgdio0+1dBtRznQHcLd4hPL?=
 =?us-ascii?Q?xDQbCn2S6h33B8Qnl6RBEhZLLZ8Mz3t5yX9MZEjbe+pz7qNtkXsnjDsuheJL?=
 =?us-ascii?Q?7i9A2+ruoiXKeZwlyofwhf5f7tavbbJT8/Pw4m8Os/0sS6j9QrTHBwK0gos3?=
 =?us-ascii?Q?82CfYAf4Rf8MZcW82+7MQdRCP5dbM7ZPgcG3Dbs+AcRvR3qob9frq8JpOD5S?=
 =?us-ascii?Q?wkgs9YTz4DYng4vh/orTliVrkBmsNiF8RRIJnKUCg0muTf9hUXq6fjIYxrX1?=
 =?us-ascii?Q?17dME1coryWNr/3X75bmDLLCpTvad/tB3qYIEOr9grVE4omUK3EYqsdnB9Mc?=
 =?us-ascii?Q?ihP4HkWTWEPMeS+FtLLdOB2yVCJrcWmbW6rOonRPywW7QvoKq9lJtSmKuQ6A?=
 =?us-ascii?Q?O51v9uhNtgrgOl43aj2mgZ2tNjbWsmaEj1zTQl8C589BNxj+XGh85uFAqD5m?=
 =?us-ascii?Q?lidvgpRA0+tCVY59eCDo+WmAMyBdtHbkEICHJec4sPEBTzWFiR8Whyjkq/oI?=
 =?us-ascii?Q?lt99NTKL659FWj/vwUFlhfgs5g7dxbprdU2dUu/n1fykAZoJ?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: BN7PPFFF39339DD.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 26ee9721-fe82-4759-9aca-08df61b27669
X-MS-Exchange-CrossTenant-originalarrivaltime: 24 Dec 2026 11:38:42.8297 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 39ovaeQX7OhbkLvJbWaqoxLLsNvO8NZE6dyIo1yJ89JwB/KG4Ia/q8bMJUsuTNUk6Yn57B9fBLhVyyjVBQG1MQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB7624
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

AMD General

Reviewed-by: Hawking Zhang <Hawking.Zhang@amd.com>

Regards,
Hawking
-----Original Message-----
From: Liu, Xiang(Dean) <Xiang.Liu@amd.com>
Sent: Thursday, December 24, 2026 11:22 AM
To: amd-gfx@lists.freedesktop.org
Cc: Zhang, Hawking <Hawking.Zhang@amd.com>; Zhou1, Tao <Tao.Zhou1@amd.com>;=
 Yang, Stanley <Stanley.Yang@amd.com>; Chai, Thomas <YiPeng.Chai@amd.com>; =
Liu, Xiang(Dean) <Xiang.Liu@amd.com>
Subject: [PATCH] drm/amdgpu/ras: Fix MCE FRU text guard placement

It's a typo from coding.

Signed-off-by: Xiang Liu <xiang.liu@amd.com>
---
 drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mce.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mce.c b/drivers/gpu=
/drm/amd/ras/ras_mgr/amdgpu_ras_mce.c
index 6667b1c1b05f..d72eb8c54227 100644
--- a/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mce.c
+++ b/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mce.c
@@ -218,8 +218,8 @@ static void __fill_mce_to_aca_bank(struct amdgpu_device=
 *adev,
                                       &err->vendor.amd.synd2, 8);
                                aca_bank->mce_fru_text_valid =3D true;
                        }
-#endif
                }
+#endif
        }
 }

--
2.34.1

